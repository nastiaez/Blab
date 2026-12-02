import { assertEquals } from "jsr:@std/assert";
import { drainTranslationPool } from "./dispatch_pool.ts";
import type { LeasedJob } from "./single_call_worker.ts";

function job(message: string, viewer = "one"): LeasedJob {
  return {
    id: message + ":" + viewer,
    message_id: message,
    source_version: "current",
    lease_token: "lease:" + viewer,
    attempts: 1,
    created_at: "2026-12-02T00:00:00Z",
  } as LeasedJob;
}

Deno.test("a freed slot refills without waiting for the slowest message", async () => {
  const slow = Promise.withResolvers<void>();
  const backlog = [[job("slow")], [job("fast")], [
    job("next"),
    job("next", "two"),
  ]];
  const started: string[][] = [];
  const n = await drainTranslationPool({
    slots: 2,
    claim: (limit) => Promise.resolve(backlog.splice(0, limit).flat()),
    run: async (batch) => {
      started.push(batch.map((j) => j.id));
      if (batch[0].message_id === "slow") await slow.promise;
      if (batch[0].message_id === "next") slow.resolve();
    },
    canClaim: () => true,
    onError: () => {
      throw new Error("unexpected");
    },
  });
  assertEquals(n, 3);
  assertEquals(started, [["slow:one"], ["fast:one"], ["next:one", "next:two"]]);
});

Deno.test("100 synthetic messages drain exactly once with bounded concurrency", async () => {
  const backlog = Array.from({ length: 100 }, (_, i) => [job(String(i))]);
  const seen = new Set<string>();
  let busy = 0;
  let peak = 0;
  let errors = 0;
  const drain = () =>
    drainTranslationPool({
      slots: 8,
      maxMessages: 48,
      claim: (limit) => Promise.resolve(backlog.splice(0, limit).flat()),
      run: async (batch) => {
        const id = batch[0].message_id;
        if (seen.has(id)) throw new Error("duplicate");
        seen.add(id);
        peak = Math.max(peak, ++busy);
        await new Promise((resolve) => setTimeout(resolve, Number(id) % 4));
        busy--;
        if (id === "17") throw new Error("one simulated failure");
      },
      canClaim: () => true,
      onError: () => {
        errors++;
      },
    });
  assertEquals(await drain(), 48);
  assertEquals(await drain(), 48);
  assertEquals(await drain(), 4);
  assertEquals({ count: seen.size, peak, busy, errors }, {
    count: 100,
    peak: 8,
    busy: 0,
    errors: 1,
  });
});
