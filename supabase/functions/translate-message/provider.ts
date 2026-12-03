import { assertQaBody } from "../_shared/qa_budget.ts";
import {
  OPENROUTER_PROVIDER,
  type ProviderCredential,
  VERCEL_PRACTICE_MODEL,
} from "./contract.ts";

export class ProviderFetchError extends Error {
  constructor(
    public readonly reason:
      | "provider_timeout"
      | "provider_unreachable"
      | "provider_backoff"
      | "provider_privacy_unverified",
  ) {
    super(reason);
    this.name = "ProviderFetchError";
  }
}

export type FetchLike = (
  input: string | URL | Request,
  init?: RequestInit,
) => Promise<Response>;

const DEFAULT_PROVIDER_TIMEOUT_MS = 20_000;

export type ProviderMetric = {
  provider: string;
  model: string;
  status: number;
  durationMs: number;
  promptTokens: number | null;
  completionTokens: number | null;
  cachedPromptTokens: number | null;
};

export function measuredUsage(payload: unknown): Pick<
  ProviderMetric,
  "promptTokens" | "completionTokens" | "cachedPromptTokens"
> {
  const value = payload as {
    usage?: {
      prompt_tokens?: unknown;
      completion_tokens?: unknown;
      prompt_tokens_details?: { cached_tokens?: unknown };
    };
  } | null;
  const integer = (v: unknown) =>
    typeof v === "number" && Number.isSafeInteger(v) && v >= 0 ? v : null;
  const promptTokens = integer(value?.usage?.prompt_tokens);
  const cached = integer(value?.usage?.prompt_tokens_details?.cached_tokens);
  return {
    promptTokens,
    completionTokens: integer(value?.usage?.completion_tokens),
    cachedPromptTokens:
      cached !== null && promptTokens !== null && cached <= promptTokens
        ? cached
        : null,
  };
}

const VERCEL_PRACTICE_ENDPOINT =
  "https://eu.ai-gateway.vercel.sh/v1/chat/completions";

function chatCompletionEndpoint(credential: ProviderCredential): string {
  if (credential.provider === "vercel") return VERCEL_PRACTICE_ENDPOINT;
  return credential.provider === "openrouter"
    ? "https://openrouter.ai/api/v1/chat/completions"
    : "https://api.openai.com/v1/chat/completions";
}

export function normalizeProviderBody(
  credential: ProviderCredential,
  body: Record<string, unknown>,
): Record<string, unknown> {
  if (credential.provider === "vercel") {
    if (credential.model !== VERCEL_PRACTICE_MODEL) {
      throw new Error("unsupported_vercel_practice_model");
    }
    // Only the compact text protocol is allowed: no tools, user metadata,
    // provider overrides, model fallbacks, explicit caching or BYOK.
    return {
      messages: body.messages,
      max_completion_tokens: body.max_completion_tokens ?? body.max_tokens,
      response_format: body.response_format,
      providerOptions: {
        gateway: {
          only: ["openai"],
          zeroDataRetention: true,
          disallowPromptTraining: true,
          inferenceRegion: { scope: "zone", geoRegion: "eu" },
        },
      },
    };
  }
  const normalized = { ...body };
  if (credential.provider === "openai" && credential.model === "gpt-6-luna") {
    delete normalized.temperature;
    if (
      normalized.max_completion_tokens == null && normalized.max_tokens != null
    ) normalized.max_completion_tokens = normalized.max_tokens;
    delete normalized.max_tokens;
  }
  return normalized;
}

export async function fetchChatCompletion(
  credential: ProviderCredential,
  body: Record<string, unknown>,
  options: {
    timeoutMs?: number;
    fetchImpl?: FetchLike;
    onMetric?: (metric: ProviderMetric) => void;
  } = {},
): Promise<Response> {
  const serializedBody = {
    ...normalizeProviderBody(credential, body),
    model: credential.model,
    ...(credential.provider === "openrouter" &&
        credential.useOpenRouterProviderPolicy
      ? { provider: OPENROUTER_PROVIDER }
      : {}),
  };
  if (credential.dispatchGuard?.bounded) {
    assertQaBody(
      serializedBody,
      credential.provider === "vercel" ? "gpt-6-luna" : credential.model,
      credential.dispatchGuard.kind,
    );
  }
  // Every real delivery must have an explicit, fresh authorization. Detached
  // parsers/unit tests may inject a transport; they never add a live route.
  if (!options.fetchImpl && !credential.dispatchGuard) {
    throw new Error("chat_ai_consent_required");
  }
  await credential.dispatchGuard?.authorize();
  const started = performance.now();
  if (
    credential.signal?.aborted ||
    (credential.deadlineMs != null && credential.deadlineMs <= started)
  ) {
    throw new ProviderFetchError("provider_timeout");
  }
  if (credential.backoff && credential.backoff.untilMs > Date.now()) {
    throw new ProviderFetchError("provider_backoff");
  }
  const controller = new AbortController();
  const timeout = setTimeout(
    () => controller.abort("provider_timeout"),
    Math.max(
      1,
      Math.min(
        options.timeoutMs ?? DEFAULT_PROVIDER_TIMEOUT_MS,
        credential.deadlineMs == null
          ? Infinity
          : credential.deadlineMs - performance.now(),
      ),
    ),
  );
  const fetchImpl = options.fetchImpl ?? fetch;
  try {
    const response = await fetchImpl(chatCompletionEndpoint(credential), {
      method: "POST",
      redirect: "error",
      headers: {
        "Content-Type": "application/json",
        "Authorization": `Bearer ${credential.apiKey}`,
      },
      signal: credential.signal
        ? AbortSignal.any([controller.signal, credential.signal])
        : controller.signal,
      body: JSON.stringify(serializedBody),
    });
    if (
      (response.status === 429 || response.status === 402) && credential.backoff
    ) {
      const header = response.headers.get("Retry-After");
      const seconds = header === null ? 0 : Number(header);
      const retryAt = Number.isFinite(seconds)
        ? Date.now() + Math.max(0, seconds) * 1000
        : Date.parse(header ?? "") || 0;
      credential.backoff.untilMs = Math.max(
        credential.backoff.untilMs,
        retryAt,
        Date.now() + (response.status === 402 ? 60_000 : 2_000),
      );
    }
    let payload: unknown = null;
    if (response.headers.get("Content-Type")?.includes("application/json")) {
      try {
        payload = await response.clone().json();
      } catch {
        if (controller.signal.aborted) {
          throw new ProviderFetchError("provider_timeout");
        }
      }
    }
    if (response.ok && credential.provider === "vercel") {
      const metadata = (payload as {
        choices?: Array<{
          message?: {
            provider_metadata?: {
              gateway?: {
                enabledZeroDataRetention?: boolean;
                routing?: {
                  finalProvider?: string;
                  modelAttempts?: Array<{
                    providerAttempts?: Array<{
                      provider?: string;
                      credentialType?: string;
                      inferenceEndpoint?: {
                        scope?: string;
                        geoRegion?: string;
                      };
                    }>;
                  }>;
                };
              };
            };
          };
        }>;
      } | null)?.choices?.[0]?.message?.provider_metadata?.gateway;
      const attempts = metadata?.routing?.modelAttempts?.flatMap(
        (attempt) => attempt.providerAttempts ?? [],
      ) ?? [];
      const lastAttempt = attempts.at(-1);
      if (
        metadata?.enabledZeroDataRetention !== true ||
        metadata.routing?.finalProvider !== "openai" ||
        lastAttempt?.provider !== "openai" ||
        attempts.some((attempt) =>
          attempt.provider !== "openai" || attempt.credentialType !== "system"
        ) ||
        lastAttempt.inferenceEndpoint?.scope !== "zone" ||
        lastAttempt.inferenceEndpoint.geoRegion !== "eu"
      ) throw new ProviderFetchError("provider_privacy_unverified");
    }
    const metric: ProviderMetric = {
      provider: credential.provider,
      model: credential.model,
      status: response.status,
      durationMs: Math.round(performance.now() - started),
      ...measuredUsage(payload),
    };
    // Usage-only telemetry; never log prompts, messages or credentials.
    try {
      if (options.onMetric) options.onMetric(metric);
      else console.log("blab_provider_metric", metric);
    } catch {
      // Observability must not change an otherwise valid translation.
    }
    return response;
  } catch (error) {
    if (controller.signal.aborted) {
      throw new ProviderFetchError("provider_timeout");
    }
    if (error instanceof ProviderFetchError) throw error;
    throw new ProviderFetchError("provider_unreachable");
  } finally {
    clearTimeout(timeout);
  }
}

export function completionBudget(
  text: string,
  kind: "readable" | "audit" | "metadata",
): number {
  const length = [...text].length;
  if (kind === "audit") return Math.min(4000, Math.max(768, 256 + length * 4));
  if (kind === "metadata") {
    return Math.min(12000, Math.max(1536, 512 + length * 24));
  }
  return Math.min(12000, Math.max(1536, 768 + length * 8));
}
