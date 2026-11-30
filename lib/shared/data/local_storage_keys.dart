const String kPrivacyTypingIndicatorsKey = 'privacy_typing_indicators';
const String kPrivacyReadReceiptsKey = 'privacy_read_receipts';
const String kChatDraftKeyPrefix = 'chat_draft:';
const String kPendingSendsKeyPrefix = 'pending_sends:';
const String kCachedChatsKeyPrefix = 'cached_chats:';
const String kCachedProfileKeyPrefix = 'cached_profile:';
const String kCachedSignalsKeyPrefix = 'cached_signals:';
const String kCachedOnboardingRolloutKey = 'cached_onboarding_rollout';
const String kCachedChatModeKeyPrefix = 'cached_chat_mode:';
const String kCachedMessagesKeyPrefix = 'cached_messages:';
const String kCachedLanguageTimelineKeyPrefix = 'cached_language_timeline:';
const String kCachedPreparedTranslationsKeyPrefix =
    'cached_prepared_translations:';
const String kCachedAttachmentKeyPrefix = 'cached_attachment:';
const String kCachedAttachmentPreviewKeyPrefix = 'cached_attachment_preview:';
const String kCachedAttachmentIndexKeyPrefix = 'cached_attachment_index:';
const String kGuestInterfaceLanguageKey = 'interface_language:guest';
const String kGuestInterfaceLanguageExplicitKey =
    'interface_language:guest_explicit';
const String kPendingInterfaceLanguageSyncKey =
    'interface_language:pending_sync';
const String kPendingInterfaceLanguageSyncUserIdKey =
    'interface_language:pending_sync_user_id';
const String kAccountInterfaceLanguageKeyPrefix = 'interface_language:account:';
const String kAccountOnboardingLanguagesKeyPrefix =
    'onboarding:language-default:account:';
const String kNotificationPermissionRequestedKey =
    'notifications_permission_requested';
const String kNotificationReminderDismissedKey =
    'notifications_reminder_dismissed';
const String kNotificationPreviewsKey = 'notifications_previews_enabled';
const String kModeTipSeenKeyPrefix = 'mode_tip_seen:';
const String kPendingInviteTokenKey = 'pending_invite_token';

String modeTipSeenStorageKey({required String userId, required String mode}) =>
    '$kModeTipSeenKeyPrefix$userId:$mode';

String privacyTypingIndicatorsStorageKey(String? userId) => userId == null
    ? kPrivacyTypingIndicatorsKey
    : '$kPrivacyTypingIndicatorsKey:account:$userId';

String privacyReadReceiptsStorageKey(String? userId) => userId == null
    ? kPrivacyReadReceiptsKey
    : '$kPrivacyReadReceiptsKey:account:$userId';

String interfaceLanguageStorageKey(String? userId) => userId == null
    ? kGuestInterfaceLanguageKey
    : '$kAccountInterfaceLanguageKeyPrefix$userId';

String chatDraftStorageKey({required String userId, required String chatId}) =>
    '$kChatDraftKeyPrefix$userId:$chatId';

String pendingSendsStorageKey({
  required String userId,
  required String chatId,
}) => '$kPendingSendsKeyPrefix$userId:$chatId';

String cachedChatsStorageKey(String userId) => '$kCachedChatsKeyPrefix$userId';

String cachedChatModeStorageKey({
  required String userId,
  required String chatId,
}) => '$kCachedChatModeKeyPrefix$userId:$chatId';

String cachedMessagesStorageKey({
  required String userId,
  required String chatId,
}) => '$kCachedMessagesKeyPrefix$userId:$chatId';

String cachedLanguageTimelineStorageKey({
  required String userId,
  required String chatId,
}) => '$kCachedLanguageTimelineKeyPrefix$userId:$chatId';

String cachedPreparedTranslationsStorageKey({
  required String userId,
  required String chatId,
}) => '$kCachedPreparedTranslationsKeyPrefix$userId:$chatId';

String cachedAttachmentStorageKey({
  required String userId,
  required String attachmentId,
}) => '$kCachedAttachmentKeyPrefix$userId:$attachmentId';

String cachedAttachmentPreviewStorageKey({
  required String userId,
  required String attachmentId,
}) => '$kCachedAttachmentPreviewKeyPrefix$userId:$attachmentId';

String cachedAttachmentIndexStorageKey(String userId) =>
    '$kCachedAttachmentIndexKeyPrefix$userId';
