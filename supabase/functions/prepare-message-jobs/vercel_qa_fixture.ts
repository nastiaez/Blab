export const VERCEL_QA_REQUIRED = "vercel_qa_fixture_required";
export const VERCEL_PRACTICE_INACTIVE = "vercel_practice_inactive";
export const VERCEL_QA_TEXT = "The blue kite is next to the green chair.";
const MAX_QA_WINDOW_MS = 20 * 60 * 1000;
const UUID = /^[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12}$/;

type Source = { messageId: string; text: string; mentions?: unknown };

// The key can be installed with no dispatch, then tested with a single
// server-owned fictional message before opening the versioned consent route.
// This is an operator switch, not a sensitive-content filter.
export function vercelPracticeGate(
  mode: string | undefined,
  fixture: string | undefined,
  sources: ReadonlyArray<Source>,
  now: number,
): string | null {
  if (mode === "live") return null;
  if (mode !== "qa") return VERCEL_PRACTICE_INACTIVE;
  return vercelQaFixtureAllowed(fixture, sources, now)
    ? null
    : VERCEL_QA_REQUIRED;
}

// In QA, require the exact preapproved source and a short expiry.
export function vercelQaFixtureAllowed(
  raw: string | undefined,
  sources: ReadonlyArray<Source>,
  now: number,
): boolean {
  if (!raw || !sources.length) return false;
  try {
    const { messageId, expiresAtMs } = JSON.parse(raw);
    return typeof messageId === "string" && UUID.test(messageId) &&
      typeof expiresAtMs === "number" && Number.isSafeInteger(expiresAtMs) &&
      expiresAtMs > now && expiresAtMs - now <= MAX_QA_WINDOW_MS &&
      sources.every((s) =>
        s.messageId === messageId && s.text === VERCEL_QA_TEXT &&
        (s.mentions === undefined ||
          (Array.isArray(s.mentions) && s.mentions.length === 0))
      );
  } catch {
    return false;
  }
}
