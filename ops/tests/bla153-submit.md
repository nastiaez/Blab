# Signup submit: local acceptance and rollout

Use a disposable local Supabase Auth/PostgREST/Mailpit instance with API port
59421 and Mailpit port 59424. Both email and SMS confirmation must be **required**
and the SMS provider must be **disabled**; use the existing Blab confirmation
template. No hosted Auth setting needs to change. Apply only the signup-submit
migration, reload PostgREST, and start the signup-submit handler on loopback
port 59553 with the disposable project's URL, anon and service keys. Never use
hosted credentials for this fixture.

Create a synthetic auth user with a confirmed @example.test email and a single
matching Google identity in this disposable database. Export TEST_GOOGLE_FIXTURE_ID,
TEST_ANON_KEY and TEST_SERVICE_KEY to the local test and run
`python3 ops/tests/bla153_submit_test.py`. Mailpit receives all outbound messages.
This fixture proves signup routing; it does not sign in at Google.

The new app requires the scoped SQL and Edge Function to be deployed together
before mobile distribution. Existing installed versions are unchanged. Keep
global verification, email template, provider configuration, keys and rate limits
unchanged. Never enable request-body logging. Monitor aggregate outcome counts
and admission denials, not email addresses or passwords. The global minute cap is
a guardrail for a small rollout, not a per-user quota. Revisit it before expanding
the audience. Roll back the client first; do not remove its backend dependency
while that client is still installed. No rollout, store upload or phone identity
changes are part of building this candidate.
