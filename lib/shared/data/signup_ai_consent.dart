/// Release switch for the required sign-up AI permission.
///
/// The permission gate itself is implemented and covered by tests. Keep this
/// off until all of the following are true:
///
/// * the privacy review confirms that creating an account may depend on this
///   permission, and settles the legal basis and how permission is withdrawn;
/// * the published Privacy Policy and Terms describe the same rule as the app;
/// * the accepted permission is bound to the account that is actually created
///   (see the onboarding AI consent binding work), never to a stale guest tick.
const bool kRequireSignupAiConsent = false;
