import { assertEquals, assertRejects } from "jsr:@std/assert";
import { providerCredentials, VERCEL_PRACTICE_MODEL } from "./contract.ts";
import { fetchChatCompletion } from "./provider.ts";

const env = {
  provider: "vercel",
  vercelGatewayKey: "fixture-vercel-key",
  openAiKey: "fixture-direct-key",
  openRouterKey: "fixture-router-key",
};

Deno.test("Vercel Practice requires its own gateway key and cannot fall back", () => {
  const [credential, fallback] = providerCredentials(env);
  assertEquals(credential.provider, "vercel");
  assertEquals(credential.model, VERCEL_PRACTICE_MODEL);
  assertEquals(credential.apiKey, env.vercelGatewayKey);
  assertEquals(fallback, undefined);
  assertEquals(providerCredentials({ ...env, vercelGatewayKey: " " }), []);
  assertEquals(
    providerCredentials({ ...env, provider: "openai" })[0].provider,
    "openai",
  );
});

function gatewayReceipt(
  {
    zdr = true,
    region = "eu",
    provider = "openai",
    credentialType = "system",
  } = {},
) {
  return {
    enabledZeroDataRetention: zdr,
    routing: {
      finalProvider: provider,
      modelAttempts: [{
        providerAttempts: [{
          provider,
          credentialType,
          inferenceEndpoint: { scope: "zone", geoRegion: region },
        }],
      }],
    },
  };
}

Deno.test("Vercel Practice sends only the pinned compact body after bounded consent", async () => {
  const [credential] = providerCredentials(env);
  const calls: string[] = [];
  credential.dispatchGuard = {
    bounded: true,
    kind: "base",
    authorize: () => {
      calls.push("consent");
      return Promise.resolve();
    },
  };
  const messages = [{ role: "user", content: "synthetic example" }];
  const response_format = { type: "json_schema" };
  await fetchChatCompletion(credential, {
    messages,
    max_tokens: 2500,
    response_format,
    models: ["fallback"],
    tools: [{ type: "web_search" }],
    user: "not-needed",
    providerOptions: { gateway: { zeroDataRetention: false } },
  }, {
    fetchImpl: (url, init) => {
      calls.push("fetch");
      assertEquals(
        String(url),
        "https://eu.ai-gateway.vercel.sh/v1/chat/completions",
      );
      assertEquals(init?.redirect, "error");
      assertEquals(
        new Headers(init?.headers).get("Authorization"),
        "Bearer fixture-vercel-key",
      );
      assertEquals(JSON.parse(String(init?.body)), {
        messages,
        max_completion_tokens: 2500,
        response_format,
        model: VERCEL_PRACTICE_MODEL,
        providerOptions: {
          gateway: {
            only: ["openai"],
            zeroDataRetention: true,
            disallowPromptTraining: true,
            inferenceRegion: { scope: "zone", geoRegion: "eu" },
          },
        },
      });
      return Promise.resolve(Response.json({
        choices: [{
          message: { provider_metadata: { gateway: gatewayReceipt() } },
        }],
      }));
    },
    onMetric: () => {},
  });
  assertEquals(calls, ["consent", "fetch"]);
});

Deno.test("Vercel Practice refuses an unverified success, and no retry leaves the gateway", async () => {
  const [credential] = providerCredentials(env);
  for (
    const gateway of [
      undefined,
      gatewayReceipt({ zdr: false }),
      gatewayReceipt({ region: "us" }),
      gatewayReceipt({ provider: "unexpected" }),
      gatewayReceipt({ credentialType: "byok" }),
    ]
  ) {
    let calls = 0;
    await assertRejects(
      () =>
        fetchChatCompletion(credential, { messages: [] }, {
          fetchImpl: () => {
            calls++;
            return Promise.resolve(Response.json({
              choices: [{ message: { provider_metadata: { gateway } } }],
            }));
          },
        }),
      Error,
      "provider_privacy_unverified",
    );
    assertEquals(calls, 1);
  }
});
