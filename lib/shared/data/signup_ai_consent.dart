/// Launch requires the all-chat AI agreement to create an account or use chat.
/// The flag-off build retains the optional Practice AI flow.
const bool kRequireSignupAiConsent = true;

/// The all-chat agreement covers eligible messages in Normal and Practice.
/// Only this version is accepted in the launch build. To withdraw, delete the
/// account; there is no non-AI chat mode.
const int kSignupAiNoticeVersion = 3;

/// Where a signed-in person without the current agreement is sent.
const String kRequiredAiPermissionLocation = '/onboarding/ai-permission';
