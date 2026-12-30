import { assert, assertEquals } from "jsr:@std/assert";
import { type LeasedJob, runMessageBatch } from "./single_call_worker.ts";

Deno.test("v3 Normal work reaches only the verified Vercel/OpenAI route", async (t) => {
  const keys = [
    "BLAB_TRANSLATION_PROVIDER",
    "BLAB_VERCEL_AI_GATEWAY_API_KEY",
    "BLAB_VERCEL_PRACTICE_MODE",
    "OPENAI_API_KEY",
    "OPEN_ROUTER_KEY",
  ];
  const before = new Map(keys.map((k) => [k, Deno.env.get(k)]));
  const beforeFetch = globalThis.fetch;
  try {
    for (
      const scenario of [
        "live",
        "literal",
        "direct",
        "openrouter",
        "default",
        "no_key",
        "not_live",
        "no_receipt",
      ]
    ) {
      await t.step(scenario, async () => {
        Deno.env.set("OPENAI_API_KEY", "mock-only");
        Deno.env.set("OPEN_ROUTER_KEY", "mock-only");
        Deno.env.set(
          "BLAB_TRANSLATION_PROVIDER",
          scenario === "default"
            ? ""
            : scenario === "direct"
            ? "openai"
            : scenario === "openrouter"
            ? "openrouter"
            : "vercel",
        );
        Deno.env.set(
          "BLAB_VERCEL_AI_GATEWAY_API_KEY",
          scenario === "no_key" ? "" : "mock-only",
        );
        Deno.env.set(
          "BLAB_VERCEL_PRACTICE_MODE",
          scenario === "not_live" ? "off" : "live",
        );
        const text = scenario === "literal" ? "https://example.test/" : "Hello";
        const digest = new Uint8Array(
          await crypto.subtle.digest("SHA-256", new TextEncoder().encode(text)),
        );
        const hash = Array.from(
          digest,
          (byte) => byte.toString(16).padStart(2, "0"),
        ).join("");
        const job: LeasedJob = {
          id: "local-job",
          message_id: "local-message",
          source_version: hash,
          lease_token: "local-lease",
          attempts: 1,
        };
        let fetches = 0;
        let authorized = false;
        let completions = 0;
        let reason: unknown;
        globalThis.fetch = async (input, init) => {
          fetches++;
          assert(authorized);
          assertEquals(
            String(input),
            "https://eu.ai-gateway.vercel.sh/v1/chat/completions",
          );
          assertEquals(init?.redirect, "error");
          const body = JSON.parse(String(init?.body));
          assertEquals(Object.keys(body).sort(), [
            "max_completion_tokens",
            "messages",
            "model",
            "providerOptions",
            "response_format",
          ]);
          assertEquals(body.model, "openai/gpt-6-luna");
          assertEquals(body.providerOptions.gateway, {
            only: ["openai"],
            zeroDataRetention: true,
            disallowPromptTraining: true,
            inferenceRegion: { scope: "zone", geoRegion: "eu" },
          });
          assertEquals(JSON.parse(body.messages[1].content), { message: text });
          assert(!JSON.stringify(body).includes("private-profile-name"));
          assert(!JSON.stringify(body).includes(job.message_id));
          assert(
            body.messages[0].content.includes(
              '"language":"English","tone":"respectful","context":"c0"',
            ),
          );
          return Response.json({
            choices: [{
              message: {
                provider_metadata: scenario === "no_receipt" ? {} : {
                  gateway: {
                    enabledZeroDataRetention: true,
                    routing: {
                      finalProvider: "openai",
                      modelAttempts: [{
                        providerAttempts: [{
                          provider: "openai",
                          credentialType: "system",
                          inferenceEndpoint: { scope: "zone", geoRegion: "eu" },
                        }],
                      }],
                    },
                  },
                },
                content: JSON.stringify({
                  sentences: [{
                    id: "en_respectful_c0",
                    mode: "none",
                    sourceLang: "en",
                    text,
                  }],
                  help: [],
                }),
              },
            }],
          });
        };
        await runMessageBatch({
          rpc: async (name, args) => {
            switch (name) {
              case "prepare_translation_viewers":
                assertEquals(args.p_leases, [{
                  id: job.id,
                  lease: job.lease_token,
                  noticeVersion: 3,
                }]);
                return {
                  error: null,
                  data: [{
                    id: job.id,
                    prepared: {
                      status: "ready",
                      noticeVersion: 3,
                      messageId: job.message_id,
                      sourceHash: hash,
                      text,
                      targetLang: "en",
                      interfaceLang: "en",
                      context: [{
                        speaker: "partner",
                        text: "other author's text",
                        isReply: true,
                      }],
                      formContext: {
                        messageAuthor: "partner",
                        viewerName: "private-profile-name",
                        tone: "respectful",
                      },
                    },
                  }],
                };
              case "qa_translation_scope":
                return { error: null, data: false };
              case "renew_message_preparation_leases":
                return { error: null, data: true };
              case "dispatch_practice_chat_ai":
                assertEquals(args.p_leases, [{
                  id: job.id,
                  lease: job.lease_token,
                  noticeVersion: 3,
                }]);
                authorized = true;
                return { error: null, data: true };
              case "complete_translation_message_batch":
                completions++;
                return { error: null, data: true };
              case "leased_translation_action":
                reason = (args.p_payload as Record<string, unknown>).reason;
                return { error: null, data: true };
              default:
                throw new Error("unexpected_rpc_" + name);
            }
          },
        }, [job]);
        const shouldSend = ["live", "literal", "no_receipt"].includes(scenario);
        assertEquals(fetches, shouldSend ? 1 : 0);
        assertEquals(authorized, shouldSend);
        assertEquals(
          completions,
          scenario === "live" || scenario === "literal" ? 1 : 0,
        );
        if (scenario === "no_receipt") {
          assertEquals(reason, "provider_privacy_unverified");
        }
        if (["direct", "openrouter", "default", "no_key"].includes(scenario)) {
          assertEquals(reason, "all_chat_ai_verified_route_required");
        }
      });
    }
  } finally {
    globalThis.fetch = beforeFetch;
    for (const [k, v] of before) {
      if (v === undefined) Deno.env.delete(k);
      else Deno.env.set(k, v);
    }
  }
});
