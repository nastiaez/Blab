import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "jsr:@supabase/supabase-js@2";
import { workerBatchLimit } from "./contract.ts";
import { drainTranslationPool } from "./dispatch_pool.ts";
import { type LeasedJob, runMessageBatch } from "./single_call_worker.ts";

// Supabase provides this runtime global; the standalone Deno checker does not.
declare const EdgeRuntime: { waitUntil(task: Promise<unknown>): void };

const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const SUPABASE_SERVICE_ROLE_KEY =
  Deno.env.get("BLAB_SUPABASE_SERVICE_ROLE_KEY")?.trim() ||
  Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;

function json(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "Content-Type": "application/json" },
  });
}

Deno.serve(async (request) => {
  if (request.method !== "POST") {
    return json({ error: "method_not_allowed" }, 405);
  }
  if (
    request.headers.get("Authorization") !==
      `Bearer ${SUPABASE_SERVICE_ROLE_KEY}`
  ) {
    return json({ error: "unauthorized" }, 401);
  }
  let input: unknown = {};
  try {
    input = await request.json();
  } catch {
    return json({ error: "invalid_json" }, 400);
  }
  const messageId = input && typeof input === "object" && "messageId" in input
    ? input.messageId
    : undefined;
  if (
    messageId !== undefined && (typeof messageId !== "string" ||
      !/^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$/i.test(messageId))
  ) {
    return json({ error: "invalid_message_id" }, 400);
  }
  const dispatchPool = input !== null && typeof input === "object" &&
    "dispatchPool" in input && input.dispatchPool === true;
  const limit = workerBatchLimit(input);
  const admin = createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  const processJobs = async () => {
    let claimed = 0;
    const deadline = Date.now() + 90_000;
    const generationDeadline = performance.now() + 80_000;
    const boundedAdmin = {
      rpc: async (name: string, args: Record<string, unknown>) => {
        const remaining = deadline - Date.now();
        if (remaining <= 0) {
          return {
            data: null,
            error: new Error("invocation_budget_exhausted"),
          };
        }
        return await admin.rpc(name, args).abortSignal(
          AbortSignal.timeout(Math.min(5_000, remaining)),
        );
      },
    };
    if (dispatchPool && !messageId) {
      return await drainTranslationPool({
        claim: async (limit) => {
          const { data, error } = await boundedAdmin.rpc(
            "claim_translation_dispatch_wave",
            { p_limit: limit },
          );
          if (error || !Array.isArray(data)) {
            throw new Error("pool_claim_failed");
          }
          return data as LeasedJob[];
        },
        run: async (jobs) => {
          // Retain legacy source-version separation across edits without
          // giving one message multiple simultaneous provider slots.
          const versions = new Map<string, LeasedJob[]>();
          for (const job of jobs) {
            const group = versions.get(job.source_version) ?? [];
            group.push(job);
            versions.set(job.source_version, group);
          }
          for (const version of versions.values()) {
            await runMessageBatch(
              boundedAdmin,
              version,
              undefined,
              generationDeadline,
            );
          }
        },
        canClaim: () => Date.now() < deadline - 15_000,
        onError: () => console.error("blab_translation_pool_batch_failed"),
      });
    }
    while (claimed < limit && Date.now() < deadline - 15_000) {
      const { data, error } = await boundedAdmin.rpc(
        messageId
          ? "claim_translation_for_message"
          : "claim_message_preparation_jobs_for_worker",
        messageId ? { p_message_id: messageId } : { p_limit: limit - claimed },
      );
      if (error) throw new Error("claim_failed");
      const jobs = (Array.isArray(data) ? data : []) as LeasedJob[];
      if (!jobs.length) break;
      claimed += jobs.length;
      const batches = new Map<string, LeasedJob[]>();
      for (const job of jobs) {
        const key = `${job.message_id}:${job.source_version}`;
        batches.set(key, [...(batches.get(key) ?? []), job]);
      }
      await Promise.all(
        [...batches.values()].map((batch) =>
          runMessageBatch(boundedAdmin, batch, undefined, generationDeadline)
        ),
      );
    }
    return json({ status: "processed", claimed });
  };
  EdgeRuntime.waitUntil(
    processJobs().catch(() => {
      console.error("blab_worker_failed", { reason: "worker_interrupted" });
    }),
  );
  return json({ status: "accepted" }, 202);
});
