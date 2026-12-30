import {
  anchoredCorrections,
  correctedSource,
  explicitCorrections,
} from "./correction_provenance.ts";
import {
  protectMentions,
  restoreMentionResult,
  restoreMentionText,
} from "./mention_identity.ts";
import { compactPlan, expandCompactResponse } from "./compact_request.ts";
import { hasParticipantFormDifference } from "./participant_forms.ts";
import {
  isProtectedLiteralMessage,
  LANG_NAMES,
  parseProviderResult,
  type ProviderCredential,
  type TranslationResult,
  unsupportedSourceScript,
} from "./contract.ts";
import {
  ALL_CHAT_AI_NOTICE_VERSION,
  SINGLE_CALL_POLICY,
  TRANSLATION_DECLINED,
  WORD_HELP_POLICY,
} from "./rulebook.ts";
import { fetchChatCompletion, type FetchLike } from "./provider.ts";

export type PreparedViewer = {
  key: string;
  messageId: string;
  text: string;
  sourceHash: string;
  targetLang: string;
  interfaceLang: string;
  mentions?: unknown;
  noticeVersion?: number;
  context?: unknown;
  formContext?: unknown;
};

export function boundedContext(raw: unknown): unknown[] {
  if (!Array.isArray(raw)) return [];
  const chosen: unknown[] = [];
  let bytes = 0;
  for (
    const entry of raw.slice(-SINGLE_CALL_POLICY.contextMessages).reverse()
  ) {
    if (!entry || typeof entry !== "object") continue;
    const v = entry as Record<string, unknown>;
    if (
      typeof v.text !== "string" ||
      !["viewer", "partner"].includes(String(v.speaker))
    ) continue;
    const safe = {
      speaker: v.speaker,
      text: v.text,
      isReply: v.isReply === true,
    };
    const cost = new TextEncoder().encode(JSON.stringify(safe)).length;
    if (bytes + cost > SINGLE_CALL_POLICY.contextUtf8Bytes) continue;
    bytes += cost;
    chosen.unshift(safe);
  }
  return chosen;
}

export function singleCallRequest(viewers: PreparedViewer[]) {
  if (
    !viewers.length || viewers.length > 4 ||
    new Set(viewers.map((v) => v.key)).size !== viewers.length ||
    viewers.some((v) =>
      v.messageId !== viewers[0].messageId || v.text !== viewers[0].text ||
      v.sourceHash !== viewers[0].sourceHash || !(v.targetLang in LANG_NAMES) ||
      !(v.interfaceLang in LANG_NAMES)
    )
  ) {
    throw new Error("invalid_message_batch");
  }
  return compactPlan(viewers).request;
}

export async function generateMessageOnce(
  viewers: PreparedViewer[],
  credential: ProviderCredential,
  fetchImpl?: FetchLike,
  allowPartial = false,
  onViewerFailure?: (viewer: PreparedViewer, error: unknown) => void,
): Promise<Record<string, TranslationResult>> {
  singleCallRequest(viewers); // Validate batch before reading the first element.
  const originalSource = viewers[0].text;
  const protectedData = protectMentions(originalSource, viewers[0].mentions);
  if (protectedData.mentions.length) {
    viewers = viewers.map((v) => ({ ...v, text: protectedData.text }));
  }
  const request =
    compactPlan(viewers, protectedData.mentions.length > 0).request;
  const source = viewers[0].text;
  const unsupported = unsupportedSourceScript(originalSource);
  const originalOnly = unsupported || isProtectedLiteralMessage(originalSource);
  const allChat = viewers[0].noticeVersion === ALL_CHAT_AI_NOTICE_VERSION;
  if (allChat && credential.provider !== "vercel") {
    throw new Error("all_chat_ai_verified_route_required");
  }
  const response = !originalOnly || allChat
    ? await fetchChatCompletion(credential, request, {
      fetchImpl,
      timeoutMs: credential.timeoutMs ?? SINGLE_CALL_POLICY.timeoutMs,
    })
    : undefined;
  if (response && !response.ok) {
    throw new Error("provider_http_" + response.status);
  }
  if (originalOnly) {
    await response?.body?.cancel();
    return Object.fromEntries(
      viewers.map(
        (v) => [
          v.key,
          restoreMentionResult({
            mode: unsupported ? "translation" : "none",
            sourceLang: unsupported ? "other" : v.targetLang,
            translation: source,
            interfaceText: source,
            explanation: null,
            confidence: null,
            tokens: [],
            formAlternatives: null,
          }, protectedData),
        ],
      ),
    ) as Record<string, TranslationResult>;
  }
  if (!response) throw new Error("invalid_message_batch");
  const payload = await response.json();
  const choice = payload.choices?.[0];
  if (
    choice?.finish_reason === "content_filter" ||
    (typeof choice?.message?.refusal === "string" &&
      choice.message.refusal.trim())
  ) throw new Error(TRANSLATION_DECLINED);
  const wire = JSON.parse(
    String(choice?.message?.content ?? "null")
      .trim().replace(/^```(?:json)?\s*/i, "").replace(/\s*```$/, ""),
  );
  if (
    Array.isArray(wire?.sentences) && wire.sentences.length === 0 &&
    Array.isArray(wire?.help) && wire.help.length === 0
  ) throw new Error(TRANSLATION_DECLINED);
  const plan = compactPlan(viewers);
  const results: Record<string, TranslationResult> = {};
  for (const v of viewers) {
    try {
      const raw = expandCompactResponse(
        wire,
        [v],
        plan,
        SINGLE_CALL_POLICY.acceptance,
      );
      const rawResult = raw[v.key];
      if (Array.isArray(rawResult.tokens)) {
        rawResult.tokens = rawResult.tokens.filter((t: any) =>
          t && typeof t.text === "string"
        );
      }
      const forms = rawResult.formAlternatives;
      if (
        forms && typeof forms.before === "string" &&
        typeof forms.feminine === "string" &&
        typeof forms.masculine === "string" &&
        typeof forms.after === "string" && !hasParticipantFormDifference(
          v.targetLang,
          forms.before + forms.feminine + forms.after,
          forms.before + forms.masculine + forms.after,
        )
      ) {
        rawResult.formAlternatives = null;
      } else if (forms && Array.isArray(rawResult.tokens)) {
        const tokens = rawResult.tokens as Array<{ text: string }>;
        let offset = 0;
        const before: unknown[] = [], after: unknown[] = [];
        for (const token of tokens) {
          const end = offset + token.text.length;
          if (end <= forms.before.length) before.push(token);
          if (offset >= rawResult.translation.length - forms.after.length) {
            after.push(token);
          }
          offset = end;
        }
        for (const form of ["feminine", "masculine"]) {
          const ft = forms[`${form}Tokens`];
          if (
            Array.isArray(ft) && ft.map((t: { text: string }) =>
                t.text
              ).join("") === forms[form] &&
            (before as Array<{ text: string }>).map((t) => t.text).join("") ===
              forms.before &&
            (after as Array<{ text: string }>).map((t) => t.text).join("") ===
              forms.after
          ) {
            forms[`${form}Tokens`] = [...before, ...ft, ...after];
          }
        }
      }
      // The storage contract uses a feminine canonical sentence. If the model
      // supplied the masculine base plus both complete forms, normalize using
      // only its own validated alternative, without another generation.
      if (
        forms && rawResult.formAlternatives &&
        rawResult.translation ===
          forms.before + forms.masculine + forms.after &&
        Array.isArray(forms.feminineTokens) &&
        forms.feminineTokens.map((t: { text: string }) => t.text).join("") ===
          forms.before + forms.feminine + forms.after
      ) {
        rawResult.translation = forms.before + forms.feminine + forms.after;
        rawResult.tokens = forms.feminineTokens;
      }
      const r = parseProviderResult(
        JSON.stringify(raw[v.key]),
        source,
        v.targetLang,
        v.interfaceLang,
        undefined,
        false,
        SINGLE_CALL_POLICY.acceptance,
      );
      if (!r || !r.translation.trim()) {
        throw new Error("invalid_translation_result");
      }
      if (r.formAlternatives) {
        const f = r.formAlternatives;
        const ft = f.feminineTokens, mt = f.masculineTokens;
        if (ft && mt) {
          let start = 0, end = 0;
          while (
            start < Math.min(ft.length, mt.length) &&
            ft[start].text === mt[start].text
          ) start++;
          while (
            end < Math.min(ft.length, mt.length) - start &&
            ft[ft.length - 1 - end].text === mt[mt.length - 1 - end].text
          ) end++;
          if (start < ft.length - end && start < mt.length - end) {
            f.before = ft.slice(0, start).map((t) => t.text).join("");
            f.after = end ? ft.slice(-end).map((t) => t.text).join("") : "";
            f.feminine = ft.slice(start, ft.length - end).map((t) => t.text)
              .join(
                "",
              );
            f.masculine = mt.slice(start, mt.length - end).map((t) => t.text)
              .join("");
          }
        }
        r.formAlternatives.subjectRole = r.formAlternatives.subjectIsViewer
          ? ((v.formContext as { messageAuthor?: string })?.messageAuthor ===
              "viewer"
            ? "author"
            : "recipient")
          : ((v.formContext as { messageAuthor?: string })?.messageAuthor ===
              "viewer"
            ? "recipient"
            : "author");
      }
      // Preserve versioned legacy glosses, but do not mark reading-script spans
      // or provenance-only records as containing word meanings.
      const versioned = <T>(tokens: T[]) =>
        tokens.map((token) => ({
          ...token,
          ...((token as { gloss?: unknown }).gloss
            ? { wordHelpVersion: WORD_HELP_POLICY.version }
            : {}),
        }));
      r.tokens = versioned(r.tokens);
      if (r.formAlternatives) {
        r.formAlternatives.feminineTokens = versioned(
          r.formAlternatives.feminineTokens,
        );
        r.formAlternatives.masculineTokens = versioned(
          r.formAlternatives.masculineTokens,
        );
      }
      const restored = restoreMentionResult(r, protectedData);
      const sourceOriginal = originalSource;
      const unprotect = (text: string) =>
        restoreMentionText(text, protectedData, false).text;
      const input = Array.isArray(rawResult.corrections)
        ? rawResult.corrections.map((c: any) => ({
          ...c,
          targetAnchor:
            c?.targetAnchor && typeof c.targetAnchor.text === "string"
              ? { ...c.targetAnchor, text: unprotect(c.targetAnchor.text) }
              : null,
          original: typeof c?.original === "string"
            ? unprotect(c.original)
            : c?.original,
          replacement: typeof c?.replacement === "string"
            ? unprotect(c.replacement)
            : c?.replacement,
        }))
        : [];
      const corrections = anchoredCorrections(
        restored.translation,
        explicitCorrections(sourceOriginal, input),
        input,
        sourceOriginal,
      );
      const correctionText = correctedSource(sourceOriginal, corrections);
      const envelope = {
        version: "a-v2",
        source: sourceOriginal,
        correctionText,
        targetText: restored.translation,
        corrections,
      };
      // Existing token JSON carries generation-scoped provenance without schema/history migration.
      if (restored.tokens.length) {
        Object.assign(restored.tokens[0] as object, {
          blabAuthoredCorrection: envelope,
        });
      } else {
        restored.tokens.push({
          blabAuthoredCorrection: envelope,
        });
      }
      restored.generationEnvelope = { version: "a-v2", source: sourceOriginal };
      results[v.key] = restored;
    } catch (error) {
      if (!allowPartial) throw error;
      onViewerFailure?.(v, error);
      // Invalid optional/per-viewer output cannot discard other usable sentences.
    }
  }
  return results;
}
