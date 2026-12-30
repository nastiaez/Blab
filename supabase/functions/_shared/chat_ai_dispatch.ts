import type { DispatchGuard, QaRpc } from "./qa_budget.ts";

export const PRACTICE_AI_DENIED = "chat_ai_consent_required";

export function practiceDispatchGuard(
  rpc: QaRpc,
  message: string,
  source: string,
  leases: ReadonlyArray<{ id: string; lease: string; noticeVersion?: number }>,
  nonce: unknown,
  bounded: boolean,
): DispatchGuard {
  return {
    bounded,
    kind: "base",
    authorize: async () => {
      let reply;
      try {
        reply = await rpc("dispatch_practice_chat_ai", {
          p_message: message,
          p_source: source,
          p_leases: leases,
          p_nonce: nonce,
        });
      } catch {
        throw new Error(PRACTICE_AI_DENIED);
      }
      if (reply.error || reply.data !== true) {
        throw new Error(PRACTICE_AI_DENIED);
      }
    },
  };
}
