/// Release switch for the required sign-up AI permission.
///
/// The permission gate itself is implemented and covered by tests. Keep this
/// off until all of the following are true:
///
/// * the privacy review confirms that using Blab may depend on this
///   permission, and settles the legal basis and how it is withdrawn;
/// * the published Privacy Policy and Terms describe the same rule as the app;
/// * the server accepts [kSignupAiNoticeVersion] (see
///   `supabase/migrations/20261229000001_signup_ai_notice_v2.sql`, which is
///   prepared but must not be applied before this switch is turned on);
/// * the accepted permission is bound to the account that is actually created,
///   never to a stale guest tick.
const bool kRequireSignupAiConsent = false;

/// Version of the permission wording that this build presents and records.
///
/// Version 1 is the older in-app Practice AI notice, which promised that AI
/// could be switched off in Settings. This wording does not, so accepting it
/// is recorded as its own version instead of being filed under version 1.
const int kSignupAiNoticeVersion = 2;

/// Where a signed-in person without the required permission is sent.
const String kRequiredAiPermissionLocation = '/onboarding/ai-permission';
