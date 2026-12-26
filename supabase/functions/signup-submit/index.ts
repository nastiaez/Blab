// Signed-out, submit-only. Never log the body, return identities or expose the RPCs to clients.
const headers = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Cache-Control": "no-store",
};
const reply = (result: string) => Response.json({ result }, { headers });
Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response(null, { headers });
  if (req.method !== "POST") {
    return new Response(null, { status: 405, headers });
  }
  try {
    const reader = req.body?.getReader();
    if (!reader) return reply("retry");
    const decoder = new TextDecoder();
    let body = "", size = 0;
    for (;;) {
      const { done, value } = await reader.read();
      if (done) break;
      size += value.length;
      if (size > 8192) {
        await reader.cancel();
        return reply("retry");
      }
      body += decoder.decode(value, { stream: true });
    }
    const input = JSON.parse(body + decoder.decode());
    const email = typeof input.email === "string" ? input.email.trim() : "";
    if (email.length > 254 || !/^\S+@\S+\.\S+$/.test(email)) {
      return reply("invalid_email");
    }
    if (
      typeof input.password !== "string" || input.password.length < 6 ||
      input.password.length > 1024
    ) return reply("invalid_password");
    const base = Deno.env.get("SUPABASE_URL")!,
      service = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
    const post = async (path: string, key: string, data: unknown) =>
      await fetch(base + path, {
        method: "POST",
        headers: {
          apikey: key,
          Authorization: "Bearer " + key,
          "Content-Type": "application/json",
        },
        body: JSON.stringify(data),
        signal: AbortSignal.timeout(12000),
      });
    const rpc = async (name: string, args: unknown) => {
      const r = await post("/rest/v1/rpc/" + name, service, args);
      if (!r.ok) throw Error("unavailable");
      return await r.json();
    };
    if (await rpc("admit_signup_submit", { p_email: email }) !== true) {
      return reply("limited");
    }
    const signup = await post(
      "/auth/v1/signup",
      Deno.env.get("SUPABASE_ANON_KEY")!,
      {
        email,
        password: input.password,
        data: {
          name: "",
          onboarding_name_blank: true,
          signup_confirmation_flow: "email_code_v1",
          interface_language: ["en", "de", "uk", "es"].includes(input.language)
            ? input.language
            : "en",
        },
      },
    );
    const result = await signup.json();
    if (!signup.ok) {
      if (signup.status === 429) return reply("limited");
      if (["user_already_exists", "email_exists"].includes(result.error_code)) {
        return reply("existing");
      }
      if (result.error_code === "weak_password") {
        return reply("invalid_password");
      }
      if (result.error_code === "email_address_invalid") {
        return reply("invalid_email");
      }
      return reply("retry");
    }
    if (result.access_token || typeof result.id !== "string") {
      return reply("retry");
    }
    const outcome = await rpc("finish_signup_submit", {
      p_email: email,
      p_signup_id: result.id,
    });
    return reply(
      outcome === "existing" || outcome === "pending" ? outcome : "retry",
    );
  } catch {
    return reply("retry");
  }
});
