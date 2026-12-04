import { assert, assertEquals } from "jsr:@std/assert";
import { PRACTICE_AI_DENIED } from "../_shared/chat_ai_dispatch.ts";
import { type LeasedJob, runMessageBatch } from "./single_call_worker.ts";

import {
  VERCEL_PRACTICE_INACTIVE,
  VERCEL_QA_REQUIRED,
  VERCEL_QA_TEXT,
  vercelPracticeGate,
  vercelQaFixtureAllowed,
} from "./vercel_qa_fixture.ts";

Deno.test("durable Practice worker sends only fresh authorized source", async (t) => {
  const oldFetch = globalThis.fetch;
  const env = [
    "BLAB_TRANSLATION_PROVIDER",
    "BLAB_VERCEL_AI_GATEWAY_API_KEY",
    "BLAB_ENV",
    "BLAB_VERCEL_PRACTICE_MODE",
    "BLAB_VERCEL_QA_FIXTURE",
  ];
  const oldEnv = new Map(env.map((key) => [key, Deno.env.get(key)]));
  Deno.env.set("BLAB_TRANSLATION_PROVIDER", "vercel");
  Deno.env.set("BLAB_VERCEL_AI_GATEWAY_API_KEY", "fixture-only");
  Deno.env.set("BLAB_ENV", "local");
  const source = VERCEL_QA_TEXT;
  const hash = Array.from(
    new Uint8Array(
      await crypto.subtle.digest("SHA-256", new TextEncoder().encode(source)),
    ),
    (b) => b.toString(16).padStart(2, "0"),
  ).join("");
  const job: LeasedJob = {
    id: "leased-fixture-job",
    message_id: "7ed691a7-a338-41cc-9a7a-f27df5702554",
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
          "fixture_missing",
          "fixture_expired",
          "fixture_other_id",
          "fixture_other_text",
          "fixture_with_mentions",
          "mode_missing",
          "mode_off",
          "mode_invalid",
          "live_allowed",
          "live_revoked",
          "allowed",
        ]
      ) {
        await t.step(
          `${group ? "group" : "direct"}, ${denial}`,
          async () => {
            if (denial === "mode_missing") {
              Deno.env.delete("BLAB_VERCEL_PRACTICE_MODE");
            } else {
              Deno.env.set(
                "BLAB_VERCEL_PRACTICE_MODE",
                denial.startsWith("live_")
                  ? "live"
                  : denial === "mode_off"
                  ? "off"
                  : denial === "mode_invalid"
                  ? "typo"
                  : "qa",
              );
            }
            if (denial === "fixture_missing" || denial.startsWith("live_")) {
              Deno.env.delete("BLAB_VERCEL_QA_FIXTURE");
            } else {
              Deno.env.set(
                "BLAB_VERCEL_QA_FIXTURE",
                JSON.stringify({
                  messageId: denial === "fixture_other_id"
                    ? "1ed691a7-a338-41cc-9a7a-f27df5702554"
                    : job.message_id,
                  expiresAtMs: Date.now() +
                    (denial === "fixture_expired" ? -1 : 60_000),
                }),
              );
            }
            const accepted = denial === "allowed" || denial === "live_allowed";
            const exactText =
              denial === "fixture_other_text" || denial.startsWith("live_")
                ? "Another synthetic text"
                : source;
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
                message: exactText,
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
            const canonicalHash = Array.from(
              new Uint8Array(
                await crypto.subtle.digest(
                  "SHA-256",
                  new TextEncoder().encode(exactText),
                ),
              ),
              (b) => b.toString(16).padStart(2, "0"),
            ).join("");
            const leased = { ...job, source_version: canonicalHash };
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
                        sourceHash: canonicalHash,
                        text: denial === "source_changed"
                          ? "Another synthetic text"
                          : exactText,
                        mentions: denial === "fixture_with_mentions"
                          ? [{}]
                          : [],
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
                    p_source: canonicalHash,
                    p_leases: [{ id: job.id, lease: job.lease_token }],
                    p_nonce: null,
                  });
                  if (denial === "failed_policy") {
                    throw new Error("offline_fixture");
                  }
                  return {
                    data: denial === "invalid_policy" ? "true" : accepted,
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
            }, [leased]);
            assertEquals(calls, accepted ? 1 : 0);
            assertEquals(
              approvals,
              ["unconsented", "source_changed"].includes(denial) ||
                denial.startsWith("fixture_") || denial.startsWith("mode_")
                ? 0
                : 1,
            );
            if (denial === "source_changed") {
              assertEquals(finishes[0]?.reason, "invalid_preparation");
            } else if (denial.startsWith("fixture_")) {
              assertEquals(finishes[0]?.reason, VERCEL_QA_REQUIRED);
              assertEquals(finishes[0]?.outcome, "stale");
            } else if (denial.startsWith("mode_")) {
              assertEquals(finishes[0]?.reason, VERCEL_PRACTICE_INACTIVE);
              assertEquals(finishes[0]?.outcome, "stale");
            } else if (!accepted) {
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

Deno.test("Vercel QA fixture rejects malformed, overly broad, and mixed batches", () => {
  const now = 100000000;
  const source = {
    messageId: "7ed691a7-a338-41cc-9a7a-f27df5702554",
    text: VERCEL_QA_TEXT,
  };
  const valid = { messageId: source.messageId, expiresAtMs: now + 60_000 };
  assert(vercelQaFixtureAllowed(JSON.stringify(valid), [source], now));
  assertEquals(
    vercelPracticeGate(undefined, JSON.stringify(valid), [source], now),
    VERCEL_PRACTICE_INACTIVE,
  );
  for (
    const raw of [
      undefined,
      "",
      "bad-json",
      "null",
      "{}",
      JSON.stringify({ ...valid, messageId: "*" }),
      JSON.stringify({ ...valid, expiresAtMs: now + 20 * 60_000 + 1 }),
    ]
  ) {
    assert(!vercelQaFixtureAllowed(raw, [source], now));
  }
  assert(!vercelQaFixtureAllowed(JSON.stringify(valid), [], now));
  assert(
    !vercelQaFixtureAllowed(JSON.stringify(valid), [source, {
      ...source,
      text: "not preapproved",
    }], now),
  );
});
