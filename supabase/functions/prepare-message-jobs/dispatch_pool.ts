import type { LeasedJob } from "./single_call_worker.ts";

// Claims are globally bounded in Postgres. This loop only limits an individual
// invocation and keeps its available slots busy as different messages finish.
export async function drainTranslationPool(
  { claim, run, canClaim, onError, slots = 8, maxMessages = 48 }: {
    claim: (limit: number) => Promise<LeasedJob[]>;
    run: (batch: LeasedJob[]) => Promise<unknown>;
    canClaim: () => boolean;
    onError: () => void;
    slots?: number;
    maxMessages?: number;
  },
): Promise<number> {
  const active = new Map<string, Promise<void>>();
  let started = 0;
  try {
    while (canClaim() && started < maxMessages) {
      const available = Math.min(slots - active.size, maxMessages - started);
      if (available > 0) {
        const jobs = await claim(available);
        const batches = new Map<string, LeasedJob[]>();
        for (const job of jobs) {
          const batch = batches.get(job.message_id) ?? [];
          batch.push(job);
          batches.set(job.message_id, batch);
        }
        if (
          batches.size > available ||
          [...batches.keys()].some((id) => active.has(id))
        ) {
          throw new Error("translation_dispatch_claim_contract");
        }
        for (const [id, batch] of batches) {
          started++;
          const task = Promise.resolve().then(() => run(batch))
            .catch(onError).then(() => {
              active.delete(id);
            });
          active.set(id, task);
        }
        if (batches.size > 0 && active.size < slots) continue;
      }
      if (!active.size) break;
      await Promise.race(active.values());
    }
  } finally {
    await Promise.all(active.values());
  }
  return started;
}
