import {
  PRACTICE_AI_DENIED,
  practiceDispatchGuard,
} from "../_shared/chat_ai_dispatch.ts";
import {
  VERCEL_PRACTICE_INACTIVE,
  VERCEL_QA_REQUIRED,
  vercelPracticeGate,
} from "./vercel_qa_fixture.ts";
import { withLeaseGuard } from "./lease_guard.ts";
import { isMentionIntegrityFailure } from "../translate-message/mention_identity.ts";
import { commitGroupViewers, commitViewers } from "./commit_viewers.ts";
import {
  generateMessageOnce,
  type PreparedViewer,
} from "../translate-message/single_call.ts";
import { providerCredentials } from "../translate-message/contract.ts";
import {
  ALL_CHAT_AI_NOTICE_VERSION,
  SINGLE_CALL_POLICY,
  TRANSLATION_DECLINED,
} from "../translate-message/rulebook.ts";
import { planJobOutcome } from "./contract.ts";
import {
  generateGroupOutputs,
  groupVariantKey,
  isGroupViewer,
} from "./group_outputs.ts";
import type { TranslationResult } from "../translate-message/contract.ts";
export type LeasedJob = {
  id: string;
  message_id: string;
  source_version: string;
  lease_token: string;
  attempts: number;
};
type Admin = {
  rpc: (
    name: string,
    args: Record<string, unknown>,
  ) => PromiseLike<{ data: unknown; error: unknown }>;
};

const V3_ROUTE_REQUIRED = "all_chat_ai_verified_route_required";

type Generator = (
  viewers: PreparedViewer[],
  onFailure: (viewer: PreparedViewer, error: unknown) => void,
) => Promise<Record<string, TranslationResult>>;
export async function runMessageBatch(
  admin: Admin,
  jobs: LeasedJob[],
  generateOverride?: Generator,
  deadlineMs = performance.now() + 80_000,
) {
  let qa = false;
  let qaNonce: unknown = null;
  const pending: Array<{ job: LeasedJob; viewer: PreparedViewer }> = [];
  const backoff = { untilMs: 0 };
  const integrityFailures = new Map<string, string>();
  const failedVariants = new Map<string, string>();
  try {
    const prepared = await admin.rpc("prepare_translation_viewers", {
      p_leases: jobs.map((job) => ({
        id: job.id,
        lease: job.lease_token,
        noticeVersion: ALL_CHAT_AI_NOTICE_VERSION,
      })),
    });
    if (prepared.error || !Array.isArray(prepared.data)) {
      throw new Error("prepare_failed");
    }
    const preparedById = new Map(
      prepared.data.map((
        r: { id: string; prepared: unknown },
      ) => [r.id, r.prepared]),
    );
    for (const job of jobs) {
      const p = preparedById.get(job.id) as Record<string, unknown>;
      if (p?.status === "cached" || p?.status === "no_aid_needed") continue;
      if (p?.status !== "ready") {
        await admin.rpc("leased_translation_action", {
          p_job_id: job.id,
          p_lease_token: job.lease_token,
          p_action: "finish",
          p_payload: p?.status === "consent_required"
            ? { outcome: "stale", reason: PRACTICE_AI_DENIED }
            : { outcome: "stale", reason: "preparation_stale" },
        });
        continue;
      }
      if (
        [p.messageId, p.text, p.sourceHash, p.targetLang, p.interfaceLang].some(
          (v) => typeof v !== "string",
        )
      ) throw new Error("invalid_preparation");
      if (
        p.messageId !== job.message_id || p.sourceHash !== job.source_version
      ) {
        throw new Error("invalid_preparation");
      }
      pending.push({
        job,
        viewer: {
          key: `v${pending.length}`,
          messageId: p.messageId as string,
          text: p.text as string,
          mentions: p.mentions,
          noticeVersion: p.noticeVersion === ALL_CHAT_AI_NOTICE_VERSION
            ? ALL_CHAT_AI_NOTICE_VERSION
            : undefined,
          sourceHash: p.sourceHash as string,
          targetLang: p.targetLang as string,
          interfaceLang: p.interfaceLang as string,
          // Prepare strips context too; enforce again in the worker during skew.
          context: [],
          formContext: p.formContext,
        },
      });
    }
    if (!pending.length) return;
    const scope = await admin.rpc("qa_translation_scope", {
      p_message: jobs[0].message_id,
    });
    if (scope.error || typeof scope.data !== "boolean") {
      throw new Error("qa_policy_unavailable");
    }
    qa = scope.data;
    if (qa) {
      for (let i = pending.length - 1; i >= 0; i--) {
        const allowed = await admin.rpc("qa_worker_allowed", {
          p_job: pending[i].job.id,
        });
        if (allowed.error) throw new Error("qa_policy_unavailable");
        if (allowed.data !== true) {
          const denied = pending.splice(i, 1)[0].job;
          await admin.rpc("leased_translation_action", {
            p_job_id: denied.id,
            p_lease_token: denied.lease_token,
            p_action: "finish",
            p_payload: {
              outcome: "failed",
              reason: "qa_viewer_denied",
              delaySeconds: 0,
            },
          });
        }
      }
      if (!pending.length) return;
      if (pending.length !== 1) throw new Error("qa_batch_denied");
      const job = pending[0].job;
      const reservation = await admin.rpc("qa_reserve_worker_slot", {
        p_job: job.id,
        p_lease: job.lease_token,
      });
      if (reservation.error || typeof reservation.data !== "string") {
        throw new Error("qa_reservation_denied");
      }
      qaNonce = reservation.data;
    }
    const viewers = pending.map((p) => p.viewer);
    const allChat = viewers[0].noticeVersion === ALL_CHAT_AI_NOTICE_VERSION;
    if (viewers.some((v) => v.noticeVersion !== viewers[0].noticeVersion)) {
      throw new Error("invalid_preparation");
    }
    const deferred = new Set<string>();
    const generate = async (vs: PreparedViewer[]) => {
      const onFailure = (v: PreparedViewer, error: unknown) => {
        if (isMentionIntegrityFailure(error)) {
          integrityFailures.set(v.key, (error as Error).message);
        }
      };
      const run = async (signal?: AbortSignal) => {
        if (generateOverride) return await generateOverride(vs, onFailure);
        const credential = providerCredentials({
          provider: Deno.env.get("BLAB_TRANSLATION_PROVIDER"),
          openRouterKey: Deno.env.get("OPEN_ROUTER_KEY"),
          openAiKey: Deno.env.get("OPENAI_API_KEY"),
          vercelGatewayKey: Deno.env.get("BLAB_VERCEL_AI_GATEWAY_API_KEY"),
          openRouterModel: Deno.env.get("OPENROUTER_MODEL"),
          openAiModel: Deno.env.get("OPENAI_MODEL"),
          environment: Deno.env.get("BLAB_ENV"),
          openRouterProviderPolicy: Deno.env.get("OPENROUTER_PROVIDER_POLICY"),
        })[0];
        if (allChat && credential?.provider !== "vercel") {
          throw new Error(V3_ROUTE_REQUIRED);
        }
        if (!credential) throw new Error("missing_provider_key");
        const source = vs[0];
        // Bind exactly the bytes from the validated primary source, before mentions
        // are replaced by opaque provider placeholders. No caller-supplied digest.
        const digest = Array.from(
          new Uint8Array(
            await crypto.subtle.digest(
              "SHA-256",
              new TextEncoder().encode(source.text),
            ),
          ),
          (b) => b.toString(16).padStart(2, "0"),
        ).join("");
        if (digest !== source.sourceHash) {
          throw new Error("invalid_preparation");
        }
        if (credential.provider === "vercel") {
          const denied = vercelPracticeGate(
            Deno.env.get("BLAB_VERCEL_PRACTICE_MODE"),
            Deno.env.get("BLAB_VERCEL_QA_FIXTURE"),
            vs,
            Date.now(),
          );
          if (denied) throw new Error(denied);
        }
        const keys = new Set(vs.map((v) => v.key));
        credential.dispatchGuard = practiceDispatchGuard(
          admin.rpc.bind(admin),
          source.messageId,
          digest,
          pending.filter(({ viewer }) => keys.has(viewer.key)).map((
            { job },
          ) => ({
            id: job.id,
            lease: job.lease_token,
            ...(allChat ? { noticeVersion: ALL_CHAT_AI_NOTICE_VERSION } : {}),
          })),
          qaNonce,
          qa,
        );
        credential.backoff = backoff;
        if (signal) {
          credential.signal = signal;
          credential.deadlineMs = deadlineMs;
          credential.timeoutMs = 65_000;
        }
        return await generateMessageOnce(
          vs,
          credential,
          undefined,
          true,
          onFailure,
        );
      };
      // All provider work must retain its leases inside the invocation budget.
      // Group batching and artifact publication remain owned by group_outputs.
      const generated = await withLeaseGuard({
        deadlineMs,
        renew: async () => {
          const reply = await admin.rpc("renew_message_preparation_leases", {
            p_leases: pending.map(({ job }) => ({
              id: job.id,
              lease: job.lease_token,
            })),
          });
          return !reply.error && reply.data === true;
        },
      }, run);
      for (const v of vs) {
        const reason = integrityFailures.get(v.key);
        if (reason && isGroupViewer(v)) {
          failedVariants.set(await groupVariantKey(v), reason);
        }
      }
      return generated;
    };
    const artifact = async (
      v: PreparedViewer,
      key: string,
      result?: TranslationResult,
    ) => {
      const reply = await admin.rpc("group_translation_artifact", {
        p_message_id: v.messageId,
        p_variant_key: key,
        p_source_hash: v.sourceHash,
        p_result: result ?? null,
      });
      if (reply.error) throw new Error("artifact_unavailable");
      return reply.data as TranslationResult | null;
    };
    const results = viewers.every(isGroupViewer)
      ? await generateGroupOutputs(viewers, {
        generate,
        cached: (v, key) => artifact(v, key),
        save: async (v, key, result) => {
          await artifact(v, key, result);
        },
        renew: async () => {
          const reply = await admin.rpc("renew_message_preparation_leases", {
            p_leases: pending.map(({ job }) => ({
              id: job.id,
              lease: job.lease_token,
            })),
          });
          if (reply.error || reply.data !== true) {
            throw new Error("lease_expired");
          }
        },
        defer: async (vs) => {
          for (const v of vs) deferred.add(v.key);
          const reply = await admin.rpc("defer_message_preparation_leases", {
            p_leases: pending.filter((p) => deferred.has(p.viewer.key)).map((
              { job },
            ) => ({ id: job.id, lease: job.lease_token })),
          });
          if (reply.error) throw new Error("defer_failed");
        },
      })
      : await generate(viewers);
    // Propagate representative failure to every viewer of that exact group contract.
    for (const { job, viewer } of pending) {
      const reason = integrityFailures.get(viewer.key) ??
        (isGroupViewer(viewer)
          ? failedVariants.get(await groupVariantKey(viewer))
          : undefined);
      if (!reason) continue;
      integrityFailures.set(viewer.key, reason);
      const finished = await admin.rpc("leased_translation_action", {
        p_job_id: job.id,
        p_lease_token: job.lease_token,
        p_action: "finish",
        p_payload: { outcome: "failed", reason, delaySeconds: 0 },
      });
      if (finished.error || finished.data !== true) {
        throw new Error("integrity_finish_failed");
      }
    }
    const completions =
      await (viewers.every(isGroupViewer) ? commitGroupViewers : commitViewers)(
        admin.rpc.bind(admin),
        pending.filter((p) =>
          !deferred.has(p.viewer.key) && !integrityFailures.has(p.viewer.key)
        ).map((
          { job, viewer },
        ) => ({
          jobId: job.id,
          lease: job.lease_token,
          result: results[viewer.key]
            ? {
              ...results[viewer.key],
              contractVersion: SINGLE_CALL_POLICY.contractVersion,
            }
            : null,
        })),
      );
    for (const completion of completions) {
      if (!completion.error) continue;
      const job = pending.find((p) => p.job.id === completion.jobId)!.job;
      const outcome = planJobOutcome({
        status: 503,
        retryAfterSeconds: 0,
        attempts: job.attempts,
      });
      await admin.rpc("leased_translation_action", {
        p_job_id: job.id,
        p_lease_token: job.lease_token,
        p_action: "finish",
        p_payload: {
          outcome: qa ? "failed" : outcome.kind,
          reason: completion.error,
          delaySeconds: outcome.kind === "retry" ? outcome.delaySeconds : 0,
        },
      });
    }
    console.log("translation_message_batch_settled", {
      messageId: jobs[0].message_id,
      viewers: pending.length,
      ready: completions.filter((c) => !c.error).length,
      failed: completions.filter((c) => c.error).length +
        integrityFailures.size,
    });
  } catch (e) {
    const reason = e instanceof Error && /^[a-zA-Z0-9_]+$/.test(e.message)
      ? e.message
      : "batch_failed";
    // Only the durable worker schedules bounded retries, never a second request
    // while a successful attempt is in flight. Fencing protects late workers.
    for (const job of jobs) {
      const viewer = pending.find((p) => p.job.id === job.id)?.viewer;
      const failure = viewer
        ? integrityFailures.get(viewer.key) ??
          (isGroupViewer(viewer)
            ? failedVariants.get(await groupVariantKey(viewer))
            : undefined)
        : undefined;
      const jobReason = failure ?? reason;
      const outcome = planJobOutcome({
        status: jobReason === PRACTICE_AI_DENIED ||
            jobReason === VERCEL_QA_REQUIRED ||
            jobReason === VERCEL_PRACTICE_INACTIVE ||
            jobReason === V3_ROUTE_REQUIRED ||
            (viewer?.noticeVersion === ALL_CHAT_AI_NOTICE_VERSION &&
              jobReason === "provider_privacy_unverified")
          ? 409
          : jobReason === TRANSLATION_DECLINED ||
              isMentionIntegrityFailure(jobReason)
          ? 422
          : /^provider_http_\d{3}$/.test(reason)
          ? Number(reason.slice(-3))
          : 503,
        retryAfterSeconds: Math.max(0, (backoff.untilMs - Date.now()) / 1000),
        attempts: job.attempts,
      });
      await admin.rpc("leased_translation_action", {
        p_job_id: job.id,
        p_lease_token: job.lease_token,
        p_action: "finish",
        p_payload: {
          outcome: qa ? "failed" : outcome.kind,
          reason: jobReason,
          delaySeconds: outcome.kind === "retry" ? outcome.delaySeconds : 0,
        },
      });
    }
    console.error("translation_message_batch_failed", {
      messageId: jobs[0].message_id,
      reason,
    });
  }
}
