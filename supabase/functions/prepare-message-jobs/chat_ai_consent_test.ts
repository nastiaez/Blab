import { assert, assertEquals } from "jsr:@std/assert";
import { PRACTICE_AI_DENIED } from "../_shared/chat_ai_dispatch.ts";
import { type LeasedJob, runMessageBatch } from "./single_call_worker.ts";

Deno.test("durable Practice worker sends only fresh authorized source", async (t) => {
  const oldFetch = globalThis.fetch;
  const env = [
    "BLAB_TRANSLATION_PROVIDER",
    "BLAB_VERCEL_AI_GATEWAY_API_KEY",
    "BLAB_ENV",
  ];
  const oldEnv = new Map(env.map((key) => [key, Deno.env.get(key)]));
  Deno.env.set("BLAB_TRANSLATION_PROVIDER", "vercel");
  Deno.env.set("BLAB_VERCEL_AI_GATEWAY_API_KEY", "fixture-only");
  Deno.env.set("BLAB_ENV", "local");
  const source = "Fresh synthetic author text";
  const hash = Array.from(
    new Uint8Array(
      await crypto.subtle.digest("SHA-256", new TextEncoder().encode(source)),
    ),
    (b) => b.toString(16).padStart(2, "0"),
  ).join("");
  const job: LeasedJob = {
    id: "leased-fixture-job",
    message_id: "synthetic-message",
    source_version: hash,
    lease_token: "synthetic-lease",
    attempts: 2,
  };
  try {
    for (const group of [false, true]) {
      for (
        const denial of [
          "unconsented",
          "revoked",
          "invalid_policy",
          "failed_policy",
          "source_changed",
          "allowed",
        ]
      ) {
        await t.step(
          `${group ? "group" : "direct"}, ${denial}`,
          async () => {
            let calls = 0;
            let approvals = 0;
            const finishes: Array<Record<string, unknown>> = [];
            globalThis.fetch = async (input, init) => {
              assertEquals(
                String(input),
                "https://eu.ai-gateway.vercel.sh/v1/chat/completions",
              );
              calls++;
              assertEquals(approvals, 1);
              assertEquals(init?.redirect, "error");
              const wire = JSON.parse(String(init?.body));
              assertEquals(
                wire.providerOptions.gateway.zeroDataRetention,
                true,
              );
              assertEquals(
                wire.providerOptions.gateway.disallowPromptTraining,
                true,
              );
              assertEquals(JSON.parse(wire.messages[1].content), {
                message: source,
              });
              for (
                const secret of [
                  "OTHER-AUTHOR-REPLY",
                  "OLDER-AUTHORED-TEXT",
                  "PRIVATE-PEER-NAME",
                ]
              ) {
                assert(!JSON.stringify(wire).includes(secret));
              }
              return Response.json({
                choices: [{
                  message: {
                    provider_metadata: {
                      gateway: {
                        enabledZeroDataRetention: true,
                        routing: {
                          finalProvider: "openai",
                          modelAttempts: [{
                            providerAttempts: [{
                              provider: "openai",
                              credentialType: "system",
                              inferenceEndpoint: {
                                scope: "zone",
                                geoRegion: "eu",
                              },
                            }],
                          }],
                        },
                      },
                    },
                    content: JSON.stringify({
                      sentences: [
                        {
                          id: "en_informal_c0",
                          mode: "none",
                          sourceLang: "en",
                          text: source,
                        },
                        {
                          id: "de_informal_c0",
                          mode: "translation",
                          sourceLang: "en",
                          text: "Synthetischer Text",
                        },
                      ],
                      help: [],
                    }),
                  },
                }],
              });
            };
            await runMessageBatch({
              rpc: async (name, args) => {
                if (name === "prepare_translation_viewers") {
                  return {
                    data: [{
                      id: job.id,
                      prepared: {
                        status: denial === "unconsented"
                          ? "consent_required"
                          : "ready",
                        messageId: job.message_id,
                        sourceHash: hash,
                        text: denial === "source_changed"
                          ? "Another synthetic text"
                          : source,
                        targetLang: "de",
                        interfaceLang: "en",
                        context: [
                          {
                            speaker: "partner",
                            text: "OTHER-AUTHOR-REPLY",
                            isReply: true,
                          },
                          { speaker: "viewer", text: "OLDER-AUTHORED-TEXT" },
                        ],
                        formContext: {
                          group,
                          messageAuthor: "viewer",
                          viewerName: "Sender",
                          partnerName: "PRIVATE-PEER-NAME",
                        },
                      },
                    }],
                    error: null,
                  };
                }
                if (name === "qa_translation_scope") {
                  return { data: false, error: null };
                }
                if (name === "group_translation_artifact") {
                  return { data: null, error: null };
                }
                if (name === "renew_message_preparation_leases") {
                  return { data: true, error: null };
                }
                if (name === "dispatch_practice_chat_ai") {
                  approvals++;
                  assertEquals(args, {
                    p_message: job.message_id,
                    p_source: hash,
                    p_leases: [{ id: job.id, lease: job.lease_token }],
                    p_nonce: null,
                  });
                  if (denial === "failed_policy") {
                    throw new Error("offline_fixture");
                  }
                  return {
                    data: denial === "invalid_policy"
                      ? "true"
                      : denial === "allowed",
                    error: null,
                  };
                }
                if (name === "leased_translation_action") {
                  finishes.push(args.p_payload as Record<string, unknown>);
                  return { data: true, error: null };
                }
                if (name === "complete_translation_message_batch") {
                  return { data: true, error: null };
                }
                if (name === "complete_group_translation_viewers") {
                  return {
                    data: [{ jobId: job.id, error: null }],
                    error: null,
                  };
                }
                throw new Error("unexpected_fixture_rpc");
              },
            }, [job]);
            assertEquals(calls, denial === "allowed" ? 1 : 0);
            assertEquals(
              approvals,
              ["unconsented", "source_changed"].includes(denial) ? 0 : 1,
            );
            if (denial === "source_changed") {
              assertEquals(finishes[0]?.reason, "invalid_preparation");
            } else if (denial !== "allowed") {
              assertEquals(finishes[0]?.reason, PRACTICE_AI_DENIED);
              assertEquals(finishes[0]?.outcome, "stale");
            }
          },
        );
      }
    }
  } finally {
    globalThis.fetch = oldFetch;
    for (const [key, val] of oldEnv) {
      if (val === undefined) Deno.env.delete(key);
      else Deno.env.set(key, val);
    }
  }
});
