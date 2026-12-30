/// Release switch for the required sign-up AI permission.
///
/// Source integration does not authorize distribution. Before shipping a build
/// with this enabled, confirm the legal basis and withdrawal path, publish
/// matching notices, deploy the coordinated backend migration, and verify
/// end-to-end that acceptance is bound to the authenticated account.
const bool kRequireSignupAiConsent = true;

/// Version of the permission wording that this build presents and records.
///
/// Version 1 is the older in-app Practice AI notice, which promised that AI
/// could be switched off in Settings. This wording does not, so accepting it
/// is recorded as its own version instead of being filed under version 1.
const int kSignupAiNoticeVersion = 2;

/// Where a signed-in person without the required permission is sent.
const String kRequiredAiPermissionLocation = '/onboarding/ai-permission';
