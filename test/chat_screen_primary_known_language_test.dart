import 'helpers/material_test_fonts.dart';
import 'support/chat_ai_consent_fixture.dart';
import 'package:flutter/rendering.dart';
import 'package:blab/shared/models/message_mention.dart';
import 'package:blab/features/chat/mention_controller.dart';
import 'package:blab/features/groups/group_info_screen.dart';
import 'package:blab/features/invite/test_access_gate.dart';
import 'package:blab/features/auth/auth_screen.dart';
import 'package:blab/features/onboarding/onboarding_bootstrap_screen.dart';
import 'package:blab/features/invite/invite_continuation.dart';
import 'package:blab/shared/data/app_channel.dart';
import 'package:blab/shared/data/signup_ai_consent.dart';
import 'package:blab/features/chat/state/message_reactions_state.dart';
import 'package:blab/shared/models/message_reaction.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:blab/app/router.dart';
import 'package:blab/shared/widgets/offline_banner.dart';
import 'package:blab/features/chats/chats_screen.dart';
import 'package:blab/features/onboarding/state/onboarding_destination_state.dart';
import 'package:blab/features/onboarding/state/onboarding_destination.dart';
// Final whole-branch review, finding #1 (CRITICAL): the migration computes
// the server's `interfaceLang` slot as the reader's *primary known
// language* (falling back to `profiles.interface_language` only when unset)
// — not `profiles.interface_language` itself. The client used to thread
// `profiles.interface_language` into the translation pipeline's cache keys
// and DB queries regardless, so a reader whose primary known language
// differs from their interface language (the feature's own motivating
// case — see docs/superpowers/specs/2026-08-11-modes-known-languages-design.md
// § Problem) would never get a cache hit and would trip the client's own
// `interface_language_changed` staleness check.
//
// This test is the regression guard the final review specifically asked
// for: every other fixture in this branch left `primaryKnownLanguage` at
// its default (equal to `interfaceLanguage`), which is exactly why this bug
// shipped through 12 task reviews undetected.
import 'dart:async';
import 'dart:convert';

import 'package:blab/features/chat/chat_screen.dart';
import 'package:blab/features/chat/state/chat_state.dart';
import 'package:blab/features/chat/state/message_translations_state.dart';
import 'package:blab/features/chat/state/typing_state.dart';
import 'package:blab/features/chat/state/unread_chat_state.dart';
import 'package:blab/features/chat/widgets/message_interaction_target.dart';
import 'package:blab/features/chat/widgets/message_text.dart';
import 'package:blab/features/chat/widgets/mention_text.dart';
import 'package:blab/app/theme.dart';
import 'package:blab/l10n/l10n.dart';
import 'package:blab/shared/models/message.dart';
import 'package:blab/shared/models/message_token.dart';
import 'package:blab/shared/widgets/blab_unread_badge.dart';
import 'package:blab/shared/models/chat.dart';
import 'package:blab/shared/data/languages.dart';
import 'package:blab/shared/services/chat_service.dart';
import 'package:blab/shared/services/message_translator.dart';
import 'package:blab/shared/services/profile_service.dart';
import 'package:blab/shared/services/push_notification_gateway.dart';
import 'package:blab/shared/services/push_token_repository.dart';
import 'package:blab/shared/services/supabase_auth_service.dart';
import 'package:blab/shared/state/auth_state.dart';
import 'package:blab/shared/state/chat_ai_consent.dart';
import 'package:blab/features/profile/privacy_screen.dart';
import 'package:blab/shared/state/chat_list_state.dart';
import 'package:blab/shared/state/connectivity_state.dart';
import 'package:blab/shared/state/privacy_settings.dart';
import 'package:blab/shared/state/profile_state.dart';
import 'package:blab/shared/state/push_notifications_state.dart';
import 'package:blab/shared/widgets/blab_icon.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show User;
import 'package:visibility_detector/visibility_detector.dart';

/// Reader: interface language English, but primary known language Ukrainian
/// (exactly Nastia's case in the design spec's Problem section — interface
/// English, chats natively in Ukrainian). Chat mode is normal, so the
/// translation target is the reader's *primary known language* (FR-23) —
/// here that must be 'uk', not the account's interface language 'en'.
class _PrimaryKnownLanguageChatService implements ChatService {
  _PrimaryKnownLanguageChatService({
    this.partnerName = 'Bob',
    this.pending = false,
    this.needsPracticeLanguageSelection = false,
    this.learningLanguageCode = 'de',
    this.messageIsOutgoing = false,
    bool languagesMatchedAtSend = false,
    this.chatMode = 'normal',
    this.translationCutoffAt,
    this.groupAiStartedAt,
    this.messageType = MessageType.text,
    this.messageSenderName,
    String? messageSenderId,
    String? previousMessageSenderId,
    this.preparedPackages = const [],
    this.languageTimeline = const [],
    this.messageText = 'Hallo',
    List<MessageMention> messageMentions = const [],
    this.previousMessageIsOutgoing = true,
    this.previousMessageText = 'Earlier',
    DateTime? messageSentAt,
    DateTime? previousMessageSentAt,
  }) : message = Message(
         id: 'msg-1',
         chatId: 'chat-1',
         isOutgoing: messageIsOutgoing,
         languagesMatchedAtSend: languagesMatchedAtSend,
         type: messageType,
         senderName: messageSenderName,
         senderId: messageSenderId,
         originalText: messageText,
         mentions: messageMentions,
         translation: '',
         sentAt: messageSentAt ?? DateTime.utc(2026, 8, 3, 12),
         status: MessageStatus.delivered,
       ),
       previousMessage = previousMessageSentAt == null
           ? null
           : Message(
               id: 'msg-0',
               senderName: messageSenderName,
               senderId: previousMessageSenderId ?? messageSenderId,
               chatId: 'chat-1',
               isOutgoing: previousMessageIsOutgoing,
               originalText: previousMessageText,
               translation: '',
               sentAt: previousMessageSentAt,
               status: MessageStatus.delivered,
             );

  final bool pending;
  @override
  Future<bool> isMessageTranslationPending({
    required String messageId,
    required String targetLang,
    required String interfaceLang,
  }) async => pending;

  final bool needsPracticeLanguageSelection;
  final String partnerName;
  final String learningLanguageCode;
  final bool messageIsOutgoing;
  String chatMode;
  final DateTime? translationCutoffAt;
  final DateTime? groupAiStartedAt;
  final MessageType messageType;
  final String? messageSenderName;
  final List<Map<String, dynamic>> preparedPackages;
  final List<Map<String, dynamic>> languageTimeline;
  final String messageText;
  final bool previousMessageIsOutgoing;
  final String previousMessageText;
  int languageTimelineFetchCount = 0;

  final Message message;
  final Message? previousMessage;

  @override
  Future<List<Map<String, dynamic>>> fetchChatList() async => [
    {
      'needs_practice_language_selection': needsPracticeLanguageSelection,
      'chat_id': 'chat-1',
      'partner_id': 'bob',
      'partner_name': partnerName,
      'my_learning': learningLanguageCode,
      'partner_learning': 'en',
      'my_mode': chatMode,
      'translation_cutoff_at': translationCutoffAt?.toIso8601String(),
      if (groupAiStartedAt != null) 'chat_kind': 'group',
      'ai_started_at': groupAiStartedAt?.toIso8601String(),
      'last_body': message.originalText,
      'last_at': message.sentAt.toIso8601String(),
      'last_message_id': message.id,
      'unread_count': 0,
    },
  ];

  @override
  Stream<List<Map<String, dynamic>>> watchMyMemberships() =>
      const Stream.empty();

  @override
  Stream<void> watchChatListMessageChanges() => const Stream.empty();

  @override
  Stream<void> watchChatListTranslationChanges() => const Stream.empty();

  @override
  Future<MessagePage> fetchMessagePage(
    String chatId, {
    int limit = 50,
    MessageCursor? before,
  }) async {
    return MessagePage(
      messages: previousMessage == null
          ? [message]
          : [previousMessage!, message],
      hasMore: false,
    );
  }

  @override
  Stream<MessageChange> watchMessageChanges(String chatId) =>
      const Stream.empty();

  @override
  Future<CachedMessageTranslation?> fetchCachedTranslation({
    required String messageId,
    required String targetLang,
    required String interfaceLang,
  }) async {
    // The regression under test: the client used to send `targetLang: 'de'`
    // (the chat's *learning* language — wrong for normal mode, see finding
    // #5) and/or `interfaceLang: 'en'` (profiles.interface_language — wrong
    // per finding #1) here. Only the correct pairing — both 'uk', the
    // reader's primary known language — returns a hit, so a regression
    // shows up as a permanently-missing translation rather than a subtly
    // wrong one.
    if (messageId != message.id ||
        targetLang != 'uk' ||
        interfaceLang != 'uk') {
      return null;
    }
    return (
      text: 'Привіт',
      interfaceText: 'Привіт',
      interfaceLang: 'uk',
      sourceLang: 'de',
      mode: 'translation',
      explanation: null,
      confidence: null,
      tokens: <Map<String, dynamic>>[],
    );
  }

  @override
  Future<Map<String, CachedMessageTranslation>>
  fetchCachedTranslationsForMessages({
    required List<String> messageIds,
    required String targetLang,
    required String interfaceLang,
  }) async {
    final result = <String, CachedMessageTranslation>{};
    for (final id in messageIds) {
      final translation = await fetchCachedTranslation(
        messageId: id,
        targetLang: targetLang,
        interfaceLang: interfaceLang,
      );
      if (translation != null) result[id] = translation;
    }
    return result;
  }

  @override
  Stream<MessageTranslationChange> watchMessageTranslationChanges({
    required String targetLang,
    required String interfaceLang,
  }) => const Stream.empty();

  @override
  Future<List<Map<String, dynamic>>> fetchPreparedPackages({
    required String chatId,
    required List<String> messageIds,
  }) async => preparedPackages;

  @override
  Future<List<Map<String, dynamic>>> fetchLanguageTimeline(
    String chatId,
  ) async {
    languageTimelineFetchCount++;
    return languageTimeline;
  }

  @override
  Future<void> setChatMode({
    required String chatId,
    required ChatMode mode,
  }) async {
    chatMode = mode.name;
  }

  @override
  Future<String> initializeChatLanguage(String chatId) async =>
      learningLanguageCode;

  @override
  Future<void> setLearningLanguage({
    required String chatId,
    required String langCode,
  }) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _ModerationReportService extends _PrimaryKnownLanguageChatService {
  _ModerationReportService({required this.group, required String? senderId})
    : super(
        groupAiStartedAt: group ? DateTime.utc(2026, 8, 1) : null,
        messageSenderId: senderId,
        messageSenderName: 'Carol',
        messageSentAt: DateTime.utc(2026, 8, 3),
        messageText: 'Report test message',
      );

  final bool group;
  final reports = <(String?, String?, String?, String)>[];

  @override
  Future<List<Map<String, dynamic>>> fetchChatList() async {
    final chats = await super.fetchChatList();
    if (group) chats.single['partner_id'] = null;
    return chats;
  }

  @override
  Future<String> reportContent({
    required String reason,
    String? reportedUserId,
    String? chatId,
    String? messageId,
    String? details,
  }) async {
    reports.add((reportedUserId, chatId, messageId, reason));
    return 'report-1';
  }
}

class _GroupUnreadService extends _PrimaryKnownLanguageChatService {
  _GroupUnreadService()
    : super(
        chatMode: 'practice',
        partnerName: 'QA group',
        groupAiStartedAt: DateTime.utc(2026, 8, 1),
        messageSenderName: 'Bob',
        messageSenderId: 'bob',
        messageText: 'Hallo Bob',
      );

  static const directMessagePreview = 'See you at the café!';
  final readIds = <String>[];

  @override
  Future<List<Map<String, dynamic>>> fetchChatList() async {
    final rows = await super.fetchChatList();
    final group = rows.single;
    return [
      {...group, 'unread_count': readIds.contains(message.id) ? 0 : 1},
      {
        'chat_id': 'other-chat',
        'partner_id': 'charlie',
        'partner_name': 'Charlie',
        'last_body': directMessagePreview,
        'last_at': message.sentAt
            .subtract(const Duration(minutes: 1))
            .toIso8601String(),
        'last_message_id': 'other-message',
        'unread_count': 1,
      },
    ];
  }

  @override
  Future<void> markRead({
    required String chatId,
    required List<String> messageIds,
    bool receiptVisible = true,
  }) async {
    if (chatId == 'chat-1' && receiptVisible) readIds.addAll(messageIds);
  }
}

class _InteractionHistoryService extends _PrimaryKnownLanguageChatService {
  _InteractionHistoryService({this.paged = false}) : super(chatMode: 'normal') {
    history = List.generate(
      45,
      (i) => Message(
        id: 'h-$i',
        chatId: 'chat-1',
        isOutgoing: i.isOdd,
        originalText:
            'Original message $i. ${List.filled(i % 3 + 1, 'This is a readable message with several words. ').join()}',
        translation: '',
        sentAt: DateTime.utc(2026, 8, 3, 12, i),
        status: MessageStatus.delivered,
      ),
    );
    history[44] = history[44].copyWith(replyTo: history[4]);
  }
  final bool paged;
  int historyPageRequests = 0;
  late List<Message> history;
  @override
  Future<MessagePage> fetchMessagePage(
    String chatId, {
    int limit = 50,
    MessageCursor? before,
  }) async {
    historyPageRequests++;
    final rows = !paged
        ? history
        : before == null
        ? history.sublist(30)
        : history.sublist(0, 30);
    return MessagePage(
      messages: rows,
      hasMore: paged && before == null,
      nextCursor: MessageCursor(
        createdAt: rows.first.sentAt,
        id: rows.first.id,
      ),
    );
  }

  @override
  Future<CachedMessageTranslation?> fetchCachedTranslation({
    required String messageId,
    required String targetLang,
    required String interfaceLang,
  }) async {
    final i = int.tryParse(messageId.replaceFirst('h-', ''));
    if (i == null) return null;
    final original = history[i].originalText;
    return (
      text: targetLang == 'en'
          ? original
          : 'Nachricht $i. ${List.filled(i % 3 + 2, 'Dies ist eine deutlich längere übersetzte Nachricht. ').join()}',
      interfaceText: original,
      interfaceLang: 'en',
      sourceLang: 'en',
      mode: 'translation',
      explanation: null,
      confidence: null,
      tokens: <Map<String, dynamic>>[],
    );
  }
}

class _UnsupportedPushGateway implements PushNotificationGateway {
  @override
  bool get isSupported => false;

  @override
  Future<PushAuthorizationStatus> authorizationStatus() async =>
      PushAuthorizationStatus.unavailable;

  @override
  Future<PushAuthorizationStatus> requestPermission() async =>
      PushAuthorizationStatus.unavailable;

  @override
  Future<String?> getToken() async => null;

  @override
  Stream<String> get onTokenRefresh => const Stream.empty();

  @override
  Future<void> deleteToken() async {}

  @override
  Future<PushOpenEvent?> initialOpenEvent() async => null;

  @override
  Stream<PushOpenEvent> get onOpenEvent => const Stream.empty();

  @override
  Future<void> openSystemSettings() async {}
}

class _NoopPushTokenRepository implements PushTokenRepository {
  @override
  Future<void> register({
    required String token,
    required bool previewsEnabled,
  }) async {}

  @override
  Future<void> unregister(String token) async {}
}

class _NoopTyping implements TypingTransport {
  @override
  String get localUserId => 'alice';

  @override
  Stream<TypingEvent> get events => const Stream.empty();

  @override
  Future<void> send(bool isTyping) async {}

  @override
  Future<void> close() async {}
}

Widget _host(
  ProviderContainer container, {
  bool disableAnimations = false,
  bool accessibleNavigation = false,
  Locale? locale,
  ThemeData? theme,
  double textScale = 1,
}) {
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: locale,
      theme: theme,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(textScale),
            disableAnimations: disableAnimations,
            accessibleNavigation: accessibleNavigation,
          ),
          child: const ChatScreen(chatId: 'chat-1'),
        ),
      ),
    ),
  );
}

Future<void> _settle(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 500));
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _pumpUntilFound(
  WidgetTester tester,
  Finder finder, {
  int maxPumps = 30,
}) async {
  for (var i = 0; i < maxPumps; i++) {
    if (finder.evaluate().isNotEmpty) return;
    await tester.pump(const Duration(milliseconds: 10));
  }
  fail('Timed out waiting for ${finder.describeMatch(Plurality.one)}');
}

ProviderContainer _containerForHeader(
  ChatService service, {
  List<Map<String, dynamic>> languageTimeline = const [],
  List<String> unreadMessageIds = const [],
  bool loadLanguageTimelineFromService = false,
  String primaryKnownLanguage = 'uk',
  List<String> knownLanguages = const ['uk'],
  bool isOnline = false,
  List<Map<String, dynamic>>? mentionMembers,
  Future<MessageTranslation> Function(String messageId)? translate,
  TargetedTranslateMessageFn? retryTranslate,
  Future<Map<String, dynamic>> Function()? accessCheck,
  EmailAuthAction? emailAuth,
  SupabaseAuthService? authService,
  Future<OnboardingDestination> Function()? resolveDestination,
  ChatAiConsentService? chatAiService,
}) {
  return ProviderContainer(
    overrides: [
      if (mentionMembers != null)
        groupMembersProvider(
          'chat-1',
        ).overrideWith((_) => Stream.value(mentionMembers)),
      if (emailAuth != null)
        emailAuthActionProvider.overrideWithValue(emailAuth),
      if (authService != null)
        supabaseAuthServiceProvider.overrideWithValue(authService),
      chatServiceProvider.overrideWithValue(service),
      onboardingDestinationProvider.overrideWith(
        (_) async => resolveDestination == null
            ? OnboardingDestination.chats
            : resolveDestination(),
      ),
      authSessionProvider.overrideWith((ref) => Stream.value(null)),
      currentUserIdProvider.overrideWithValue('alice'),
      chatAiConsentServiceProvider.overrideWithValue(
        chatAiService ??
            _MemoryAiConsent(
              const ChatAiConsent(practice: true, translation: true),
            ),
      ),
      isOnlineProvider.overrideWithValue(isOnline),
      onlineProvider.overrideWith((_) => Stream.value(isOnline)),
      if (accessCheck != null)
        testAccessCheckProvider.overrideWithValue(accessCheck),
      typingIndicatorsEnabledProvider.overrideWithValue(false),
      pushNotificationGatewayProvider.overrideWithValue(
        _UnsupportedPushGateway(),
      ),
      pushTokenRepositoryProvider.overrideWithValue(_NoopPushTokenRepository()),
      translateMessageFnProvider.overrideWithValue((
        messageId, {
        targetLang,
      }) async {
        if (translate != null) return translate(messageId);
        throw MessageTranslationFailed('unexpected_live_translation');
      }),
      if (retryTranslate != null)
        retryMessageFnProvider.overrideWithValue(retryTranslate),
      typingTransportProvider('chat-1').overrideWithValue(_NoopTyping()),
      if (!loadLanguageTimelineFromService)
        chatLanguageTimelineProvider.overrideWith(
          (ref, chatId) async => languageTimeline,
        ),
      chatUnreadMessageIdsProvider.overrideWith(
        (ref, chatId) async => unreadMessageIds,
      ),
      currentProfileProvider.overrideWith(
        (_) async => UserProfile(
          displayName: 'Alice',
          interfaceLanguage: 'en',
          knownLanguages: knownLanguages,
          primaryKnownLanguage: primaryKnownLanguage,
        ),
      ),
    ],
  );
}

class _MemoryAiConsent implements ChatAiConsentService {
  _MemoryAiConsent(this.value);
  ChatAiConsent value;
  final writes = <bool>[];
  bool failNextWrite = false;

  @override
  Future<ChatAiConsent> read(String userId) async => value;

  @override
  Future<ChatAiConsent> setPractice(String userId, bool allowed) async {
    writes.add(allowed);
    if (failNextWrite) {
      failNextWrite = false;
      throw StateError('synthetic consent failure');
    }
    return value = ChatAiConsent(
      practice: allowed,
      translation: value.translation,
    );
  }
}

/// The real chat header, sheet, route and settings on a completely synthetic
/// account, with no network or data-bearing app install required.
Future<void> runPracticeAiConsentJourney(
  WidgetTester tester, {
  Future<void> Function(String)? capture,
}) async {
  SharedPreferences.setMockInitialValues({});
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  final api = _MemoryAiConsent(const ChatAiConsent());
  var requests = 0;
  final provider = _containerForHeader(
    _PrimaryKnownLanguageChatService(
      partnerName: 'Alice Local',
      chatMode: 'practice',
      messageText: 'QA19996_Bob_direct_short',
      messageIsOutgoing: true,
      messageSentAt: DateTime.now().copyWith(hour: 14, minute: 30),
    ),
    chatAiService: api,
    primaryKnownLanguage: 'en',
    knownLanguages: const ['en'],
    translate: (id) async {
      requests++;
      throw MessageTranslationFailed('translation_not_allowed');
    },
  );
  await tester.pumpWidget(
    _host(provider, theme: blabTheme, locale: const Locale('en')),
  );
  await _settle(tester);
  final popup = find.byKey(const Key('practice-ai-consent-sheet'));
  final practice = find.byKey(const Key('mode-toggle-segment-flash - 16'));
  final no = find.byKey(const Key('practice-ai-consent-not-now'));
  final yes = find.byKey(const Key('practice-ai-consent-allow'));
  final details = find.byKey(const Key('practice-ai-consent-details'));
  expect(find.text('Normal'), findsOneWidget);
  expect(popup, findsNothing);
  expect(requests, 0);
  await tester.tap(practice);
  await _settle(tester);
  if (kRequireSignupAiConsent) {
    expect(popup, findsNothing);
    expect(find.byKey(const Key('practice-ai-details-page')), findsNothing);
    expect(provider.read(effectiveChatModeProvider('chat-1')), ChatMode.normal);
    expect(api.writes, isEmpty);
    expect(requests, 0);
    final nav = Navigator.of(tester.element(find.byType(ChatScreen)));
    unawaited(
      nav.push<void>(MaterialPageRoute(builder: (_) => const PrivacyScreen())),
    );
    await _settle(tester);
    expect(find.byType(PrivacyScreen), findsOneWidget);
    expect(
      find.byKey(const Key('practice-ai-privacy-settings-card')),
      findsNothing,
    );
    expect(find.text('Withdraw AI agreement'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    provider.dispose();
    return;
  }
  expect(popup, findsOneWidget);
  expect(find.text('Normal'), findsOneWidget);
  expect(find.text('Allow AI for Practice Mode?'), findsOneWidget);
  expect(find.text('Not now'), findsOneWidget);
  expect(tester.getSize(no).height, greaterThanOrEqualTo(48));
  expect(tester.getSize(details).height, greaterThanOrEqualTo(44));
  await capture?.call('01-practice-popup');
  await tester.tap(details);
  await _settle(tester);
  expect(find.byKey(const Key('practice-ai-details-page')), findsOneWidget);
  expect(api.writes, isEmpty);
  await capture?.call('02-privacy-details');
  Navigator.of(
    tester.element(find.byKey(const Key('practice-ai-details-page'))),
  ).pop();
  await _settle(tester);
  expect(popup, findsOneWidget);
  await tester.tap(no);
  await _settle(tester);
  expect(popup, findsNothing);
  expect(find.text('Normal'), findsOneWidget);
  expect(find.text('QA19996_Bob_direct_short'), findsOneWidget);
  expect(provider.read(chatModeProvider('chat-1')), ChatMode.normal);
  expect(api.writes, isEmpty);
  expect(requests, 0);
  await capture?.call('03-not-now-normal');
  await tester.tap(practice);
  await _settle(tester);
  expect(popup, findsOneWidget);
  expect(api.writes, isEmpty);
  await capture?.call('04-practice-popup-again');
  api.failNextWrite = true;
  await tester.tap(yes);
  await _settle(tester);
  expect(popup, findsOneWidget);
  expect(provider.read(effectiveChatModeProvider('chat-1')), ChatMode.normal);
  expect(api.writes, [true]);
  expect(requests, 0);
  await tester.tap(yes);
  await _settle(tester);
  expect(popup, findsNothing);
  expect(find.text('Practice'), findsOneWidget);
  expect(api.writes, [true, true]);
  expect(provider.read(effectiveChatModeProvider('chat-1')), ChatMode.practice);
  expect(requests, greaterThan(0));
  expect(find.text('QA19996_Bob_direct_short'), findsOneWidget);
  expect(find.textContaining('Retry'), findsNothing);
  await capture?.call('05-allowed-practice');
  final nav = Navigator.of(tester.element(find.byType(ChatScreen)));
  unawaited(
    nav.push<void>(MaterialPageRoute(builder: (_) => const PrivacyScreen())),
  );
  await _settle(tester);
  final saved = find.descendant(
    of: find.byKey(const Key('practice-ai-privacy-settings-card')),
    matching: find.byType(Switch),
  );
  expect(tester.widget<Switch>(saved).value, isTrue);
  await tester.ensureVisible(saved);
  await tester.tap(saved);
  await _settle(tester);
  expect(tester.widget<Switch>(saved).value, isFalse);
  expect(api.writes, [true, true, false]);
  await capture?.call('06-settings-revoked');
  nav.pop();
  await _settle(tester);
  expect(find.text('Normal'), findsOneWidget);
  await tester.tap(practice);
  await _settle(tester);
  expect(popup, findsOneWidget);
  await tester.tap(no);
  await _settle(tester);
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pumpAndSettle();
  provider.dispose();
}

// Runs the real chat widgets with synthetic failure/success responses. SQL tests
// separately prove durable admission; no private chat or paid model call is used.
Future<void> runRetryOwnershipJourney(
  WidgetTester tester, {
  Future<void> Function(String)? capture,
}) async {
  SharedPreferences.setMockInitialValues({});
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  var blockedRequests = 0;
  var explicitRequests = 0;
  ProviderContainer create() => _containerForHeader(
    _PrimaryKnownLanguageChatService(
      chatMode: 'practice',
      messageText: "You're watching broke girls without me",
      messageIsOutgoing: true,
    ),
    isOnline: true,
    primaryKnownLanguage: 'en',
    knownLanguages: ['en'],
    translate: (_) async {
      blockedRequests++;
      throw MessageTranslationFailed('preparation_failed');
    },
    retryTranslate: (id, {targetLang}) async {
      expect(targetLang, 'de');
      explicitRequests++;
      return const MessageTranslation(
        translation: 'Du schaust ohne mich 2 Broke Girls.',
        interfaceText: "You're watching broke girls without me",
        interfaceLang: 'en',
        sourceLang: 'en',
        tokens: [],
      );
    },
  );
  var container = create();
  await tester.pumpWidget(_host(container));
  await _settle(tester);
  expect(
    find.byKey(const ValueKey('translation-message-retry')),
    findsOneWidget,
  );
  expect(blockedRequests, 1);
  if (capture != null) await capture('01-terminal-failure');
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
  container.dispose();
  container = create();
  await tester.pumpWidget(_host(container));
  await _settle(tester);
  expect(
    find.byKey(const ValueKey('translation-message-retry')),
    findsOneWidget,
  );
  expect(
    blockedRequests,
    2,
    reason: 'new session gets one terminal response, not quiet retries',
  );
  await container
      .read(messageTranslationsProvider('chat-1').notifier)
      .retryTransientFailures(targetLang: 'de', interfaceLang: 'en');
  await _settle(tester);
  expect(blockedRequests, 2);
  expect(explicitRequests, 0);
  if (capture != null) await capture('02-reopened-no-retry');
  await tester.tap(find.byKey(const ValueKey('translation-message-retry')));
  await _settle(tester);
  expect(explicitRequests, 1);
  await tester.pump(const Duration(seconds: 3));
  await _settle(tester);
  expect(find.byKey(const ValueKey('translation-message-retry')), findsNothing);
  expect(find.text('schaust'), findsOneWidget);
  expect(
    container
        .read(messageTranslationsProvider('chat-1'))['msg-1|de|en']
        ?.value
        ?.translation,
    'Du schaust ohne mich 2 Broke Girls.',
  );
  if (capture != null) await capture('03-explicit-retry-success');
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
  container.dispose();
}

Future<void> runStationaryTranslationJourney(
  WidgetTester tester, {
  Future<void> Function(String)? capture,
  bool connecting = false,
}) async {
  SharedPreferences.setMockInitialValues({});
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  for (final outgoing in [false, true]) {
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(
        pending: true,
        chatMode: 'practice',
        learningLanguageCode: 'de',
        messageText: 'See you soon!',
        messageIsOutgoing: outgoing,
      ),
      primaryKnownLanguage: 'en',
      knownLanguages: ['en'],
      isOnline: true,
    );
    await tester.pumpWidget(
      ConnectionStatusScope(connecting: connecting, child: _host(container)),
    );
    await _settle(tester);
    if (capture != null) {
      await capture(outgoing ? '03-sent-shimmer' : '01-received-shimmer');
    }
    await tester.pump(const Duration(seconds: 2));
    container
        .read(messageTranslationsProvider('chat-1').notifier)
        .hydrateFromDb(
          const {
            'msg-1': MessageTranslation(
              translation: 'Wir sehen uns bald!',
              interfaceText: 'See you soon!',
              interfaceLang: 'en',
              sourceLang: 'en',
              tokens: [],
              mode: LearningAidMode.translation,
            ),
          },
          'de',
          'en',
          replaceExisting: true,
        );
    await tester.pump();
    final ready = find.byKey(const ValueKey('translation-settled'));
    expect(ready, findsOneWidget);
    final first = tester.getRect(ready);
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 16));
      expect(tester.getRect(ready), first);
    }
    if (capture != null) {
      await capture(outgoing ? '04-sent-ready' : '02-received-ready');
    }
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
  }
}

Future<void> runDeepDiveKeyboardJourney(
  WidgetTester tester, {
  Future<void> Function(String)? capture,
  Future<void> Function(Offset, bool)? nativeGesture,
}) async {
  SharedPreferences.setMockInitialValues({});
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  final container = _containerForHeader(
    _PrimaryKnownLanguageChatService(chatMode: 'practice'),
  );
  try {
    await tester.pumpWidget(
      _host(container, theme: blabTheme, locale: const Locale('en')),
    );
    await _settle(tester);

    const draft = 'Unsent draft';
    final composer = find.byType(EditableText).last;
    final input = tester.widget<EditableText>(composer);
    if (capture == null) {
      await tester.enterText(composer, draft);
    } else {
      await tester.tap(composer);
      input.controller.text = draft;
    }
    await _settle(tester);
    if (nativeGesture != null) {
      for (var i = 0; i < 30 && tester.view.viewInsets.bottom == 0; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      expect(tester.view.viewInsets.bottom, greaterThan(0));
      await _settle(tester);
    }
    if (nativeGesture == null) {
      await tester.longPress(find.byType(MessageInteractionTarget).first);
    } else {
      final message = find.text('Hallo');
      await nativeGesture(tester.getCenter(message), true);
    }
    await _settle(tester);
    expect(find.text('Deep Dive'), findsOneWidget);
    expect(input.focusNode.hasFocus, isTrue);
    if (capture != null) {
      expect(tester.view.viewInsets.bottom, greaterThan(0));
      await capture('01-keyboard-and-message-menu');
    }
    final deepDiveAction = find.text('Deep Dive');
    if (nativeGesture == null) {
      await tester.tap(deepDiveAction);
    } else {
      await nativeGesture(tester.getCenter(deepDiveAction), false);
    }
    await _settle(tester);
    expect(find.text('Deep Dive'), findsOneWidget);
    expect(input.focusNode.hasFocus, isFalse);
    if (capture != null) {
      expect(tester.view.viewInsets.bottom, 0);
      await capture('02-deep-dive-keyboard-closed');
    }

    await tester.binding.handlePopRoute();
    await _settle(tester);
    expect(input.focusNode.hasFocus, isFalse);
    expect(tester.widget<EditableText>(composer).controller.text, draft);
    if (capture != null) {
      await capture('03-back-draft-retained');
    }
  } finally {
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
    await tester.pump();
  }
}

Future<void> runGroupUnreadJourney(
  WidgetTester tester, {
  Future<void> Function(String)? capture,
}) async {
  SharedPreferences.setMockInitialValues({});
  final detector = VisibilityDetectorController.instance;
  final interval = detector.updateInterval;
  detector.updateInterval = Duration.zero;
  final service = _GroupUnreadService();
  final pending = Completer<MessageTranslation>();
  final container = _containerForHeader(
    service,
    isOnline: true,
    translate: (_) => pending.future,
  );
  final router = GoRouter(
    initialLocation: '/chats',
    routes: [
      GoRoute(path: '/chats', builder: (_, _) => const ChatsScreen()),
      GoRoute(
        path: '/chat/:id',
        builder: (_, state) => ChatScreen(chatId: state.pathParameters['id']!),
      ),
    ],
  );
  final group = find.text('QA group');
  final directMessage = find.text('Charlie');
  Finder inRow(String chatId, Finder matching) => find.descendant(
    of: find.byKey(ValueKey('delete-chat-$chatId')),
    matching: matching,
  );
  void expectChatList({required bool groupUnread}) {
    expect(
      inRow('chat-1', find.text(service.message.originalText)),
      findsOneWidget,
    );
    expect(
      inRow('other-chat', find.text(_GroupUnreadService.directMessagePreview)),
      findsOneWidget,
    );
    expect(
      tester.getTopLeft(group).dy,
      lessThan(tester.getTopLeft(directMessage).dy),
    );
    expect(
      inRow('chat-1', find.byType(BlabUnreadBadge)),
      groupUnread ? findsOneWidget : findsNothing,
    );
    expect(inRow('other-chat', find.byType(BlabUnreadBadge)), findsOneWidget);
  }

  try {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(
          routerConfig: router,
          theme: blabTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: true),
            child: child!,
          ),
        ),
      ),
    );
    await _settle(tester);
    expectChatList(groupUnread: true);
    await capture?.call('01-both-unread');
    await tester.tap(group);
    await _settle(tester);
    expect(find.byType(ChatScreen), findsOneWidget);
    expect(container.read(chatModeProvider('chat-1')), ChatMode.practice);
    expect(container.read(learningLanguageProvider('chat-1')).code, 'de');
    final entry = container
        .read(messageTranslationsProvider('chat-1').notifier)
        .entryFor('msg-1', 'de', 'uk');
    expect(entry, isA<AsyncLoading<MessageTranslation>>());
    expect(service.readIds, isEmpty);
    final bubble = find.byKey(const ValueKey('bubble-content-msg-1'));
    final originalBounds = tester.getRect(bubble);
    expect(originalBounds.isEmpty, isFalse);
    pending.complete(
      const MessageTranslation(
        translation: 'Hallo Bob',
        interfaceText: 'Hallo Bob',
        interfaceLang: 'uk',
        sourceLang: 'de',
        mode: LearningAidMode.none,
        tokens: [],
      ),
    );
    await _settle(tester);
    expect(tester.getRect(bubble), originalBounds);
    expect(service.readIds, ['msg-1']);
    await capture?.call('02-group-visible');
    router.pop();
    await _settle(tester);
    expectChatList(groupUnread: false);
    await capture?.call('03-only-unopened-dm-unread');
  } finally {
    await tester.pumpWidget(const SizedBox.shrink());
    router.dispose();
    container.dispose();
    detector.updateInterval = interval;
    await tester.pump();
  }
}

class _DispatchPoolDemoService extends _PrimaryKnownLanguageChatService {
  _DispatchPoolDemoService()
    : super(
        chatMode: 'normal',
        partnerName: 'Weekend plans',
        groupAiStartedAt: DateTime.utc(2026, 8, 1),
        messageSenderName: 'Bob',
        messageSenderId: 'bob',
        messageText: '@Alice, treffen wir uns um acht?',
        messageMentions: const [
          MessageMention(userId: 'alice', label: 'Alice', start: 0),
        ],
        pending: true,
      );

  static const translated = '@Alice, shall we meet at eight?';
  final ready = StreamController<MessageTranslationChange>.broadcast();
  @override
  Future<CachedMessageTranslation?> fetchCachedTranslation({
    required String messageId,
    required String targetLang,
    required String interfaceLang,
  }) async => null;

  @override
  Stream<MessageTranslationChange> watchMessageTranslationChanges({
    required String targetLang,
    required String interfaceLang,
  }) => ready.stream;

  @override
  Future<void> markRead({
    required String chatId,
    required List<String> messageIds,
    bool receiptVisible = true,
  }) async {}

  void completeTranslation() {
    ready.add(
      const MessageTranslationChange(
        messageId: 'msg-1',
        targetLang: 'en',
        interfaceLang: 'en',
        translation: (
          text: translated,
          interfaceText: translated,
          interfaceLang: 'en',
          sourceLang: 'de',
          mode: 'translation',
          explanation: null,
          confidence: null,
          tokens: [
            {
              'blabMentionSpans': {
                translated: [
                  {'userId': 'alice', 'label': 'Alice', 'start': 0},
                ],
              },
            },
          ],
        ),
      ),
    );
  }
}

/// The production chat widgets, with a synthetic group and result event.
Future<void> runDispatchPoolDemoJourney(
  WidgetTester tester, {
  Future<void> Function(String phase)? show,
}) async {
  SharedPreferences.setMockInitialValues({});
  final detector = VisibilityDetectorController.instance;
  final priorInterval = detector.updateInterval;
  detector.updateInterval = Duration.zero;
  final service = _DispatchPoolDemoService();
  final container = _containerForHeader(
    service,
    primaryKnownLanguage: 'en',
    knownLanguages: ['en'],
    isOnline: true,
    mentionMembers: const [
      {'user_id': 'bob', 'display_name': 'Bob'},
      {'user_id': 'maya', 'display_name': 'Maya'},
    ],
  );
  final bubble = find.byKey(const ValueKey('bubble-content-msg-1'));
  Finder content(String text) => find.descendant(
    of: bubble,
    matching: find.byWidgetPredicate(
      (w) =>
          w is MentionText && w.text == text ||
          w is Text && w.data == text ||
          w is MessageText && w.text == text,
    ),
  );
  try {
    await tester.pumpWidget(_host(container, theme: blabTheme));
    await _settle(tester);
    expect(content(service.message.originalText), findsWidgets);
    expect(content(_DispatchPoolDemoService.translated), findsNothing);
    await show?.call('01-original');
    service.completeTranslation();
    await _settle(tester);
    expect(content(_DispatchPoolDemoService.translated), findsWidgets);
    final entry = container
        .read(messageTranslationsProvider('chat-1').notifier)
        .entryFor('msg-1', 'en', 'en');
    expect(
      entry
          ?.value
          ?.mentionSpans[_DispatchPoolDemoService.translated]
          ?.single
          .userId,
      'alice',
    );
    await show?.call('02-translation-with-tag');
    final composer = find.byType(TextField).last;
    await tester.enterText(composer, '@Ma');
    await _settle(tester);
    expect(find.text('Maya'), findsOneWidget);
    await show?.call('03-mention-picker');
    await tester.tap(find.text('Maya'));
    await _settle(tester);
    final controller = tester.widget<TextField>(composer).controller!;
    expect(controller.text, '@Maya ');
    expect((controller as MentionController).mentions.single.userId, 'maya');
    await show?.call('04-mention-in-draft');
    expect(tester.takeException(), isNull);
  } finally {
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
    await service.ready.close();
    detector.updateInterval = priorInterval;
    await tester.pump();
  }
}

void main() {
  setUpAll(loadMaterialTestFonts);

  for (final (label, group, sender, pick) in [
    ('group author', true, 'carol', true),
    ('DM author', false, 'bob', true),
    ('cancel', true, 'carol', false),
    ('missing author', true, null, false),
  ]) {
    testWidgets('message report: $label', (tester) async {
      SharedPreferences.setMockInitialValues({});
      VisibilityDetectorController.instance.updateInterval = Duration.zero;
      final service = _ModerationReportService(group: group, senderId: sender);
      final container = _containerForHeader(
        service,
        mentionMembers: [
          {'user_id': 'bob', 'display_name': 'Bob'},
          {'user_id': 'carol', 'display_name': 'Carol'},
        ],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(_host(container, locale: const Locale('en')));
      await _settle(tester);
      final target = find.byType(MessageInteractionTarget);
      expect(target, findsOneWidget);
      await tester.longPress(target);
      await _settle(tester);
      await tester.tap(find.byKey(const ValueKey('message-action-report')));
      await _settle(tester);
      final reason = find.text('Harassment or bullying');
      if (sender == null) {
        expect(reason, findsNothing);
      } else {
        expect(reason, findsOneWidget);
        if (pick) {
          await tester.tap(reason);
        } else {
          await tester.tapAt(const Offset(10, 10));
        }
        await _settle(tester);
        expect(reason, findsNothing);
      }
      expect(
        service.reports,
        pick ? [(sender, 'chat-1', 'msg-1', 'harassment')] : isEmpty,
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 20));
    });
  }

  testWidgets(
    'dispatch demo keeps the original readable and tag intact',
    runDispatchPoolDemoJourney,
  );

  testWidgets(
    'BLA-89 a stationary group bubble is read after its translation settles',
    runGroupUnreadJourney,
  );

  testWidgets(
    'Deep Dive dismisses the keyboard and retains the draft',
    runDeepDiveKeyboardJourney,
  );

  for (final locale in ['en', 'de', 'es', 'uk']) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('group layout narrow $locale scale$scale', (tester) async {
        SharedPreferences.setMockInitialValues({});
        VisibilityDetectorController.instance.updateInterval = Duration.zero;
        tester.view.physicalSize = const Size(320, 867);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final container = _containerForHeader(
          _PrimaryKnownLanguageChatService(
            partnerName: 'A group with a very long conversation title',
            groupAiStartedAt: DateTime.utc(2026, 8, 4),
            messageSenderName: 'Alexandra Verylongfamilyname',
            messageText:
                'This longer original message should wrap and remain readable without horizontal clipping.',
          ),
        );
        addTearDown(container.dispose);
        await tester.pumpWidget(
          _host(
            container,
            theme: blabTheme,
            locale: Locale(locale),
            textScale: scale,
          ),
        );
        await _settle(tester);
        expect(
          find.byKey(const ValueKey('group-conversation-header')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('composer-message-text-field')),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  }
  testWidgets(
    'approved group UI groups sender identity and preserves message priority',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      VisibilityDetectorController.instance.updateInterval = Duration.zero;
      tester.view.physicalSize = const Size(390, 867);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final container = _containerForHeader(
        _PrimaryKnownLanguageChatService(
          partnerName: 'Live group translation',
          groupAiStartedAt: DateTime.utc(2026, 8, 4),
          messageSenderName: 'Alice Local',
          messageSenderId: 'alice-local',
          messageText: 'Wir sehen uns um zehn.',
          previousMessageText: 'Ich bringe die Tickets mit.',
          previousMessageIsOutgoing: false,
          previousMessageSentAt: DateTime.utc(2026, 8, 3, 11, 59),
        ),
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(_host(container, theme: blabTheme));
      await _settle(tester);
      expect(find.text('Alice Local'), findsOneWidget);
      expect(find.text('AL'), findsOneWidget);
      final label = tester.widget<Text>(find.text('Alice Local'));
      expect(label.style?.fontSize, 12);
      expect(label.style?.fontWeight, FontWeight.w500);
      expect(label.style?.color, const Color(0xFF9B6550));
      expect(find.text('Practicing German'), findsNothing);
      final headerRect = tester.getRect(
        find.byKey(const ValueKey('group-conversation-header')),
      );
      final modeRect = tester.getRect(
        find.byKey(const ValueKey('mode-toggle')),
      );
      final titleRect = tester.getRect(find.text('Live group translation'));
      expect(headerRect.height, 109);
      expect(modeRect.top, greaterThan(titleRect.bottom));
      expect(modeRect.right, lessThanOrEqualTo(headerRect.right));
      expect(
        find.byKey(const ValueKey('group-conversation-header')),
        findsOneWidget,
      );
      expect(
        tester
            .getSize(find.byKey(const ValueKey('composer-message-container')))
            .height,
        48,
      );
      final rows = tester
          .widgetList<ChatMessageRow>(find.byType(ChatMessageRow))
          .toList();
      expect(rows.where((r) => r.isFirstInGroup), hasLength(1));
      expect(rows.where((r) => r.isLastInGroup), hasLength(1));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
  testWidgets('BLA-16 offline and ended session preserve chat and draft', (
    tester,
  ) async {
    await runOfflineAccessJourney(tester);
  });
  testWidgets('BLA-21 double-tap toggles own heart in both modes/directions', (
    tester,
  ) async {
    await runDoubleTapHeartJourney(tester);
  });
  testWidgets(
    'join activity is a localized note, never a bubble or AI request',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      VisibilityDetectorController.instance.updateInterval = Duration.zero;
      var calls = 0;
      final container = _containerForHeader(
        _PrimaryKnownLanguageChatService(
          groupAiStartedAt: DateTime.utc(2026, 8, 1),
          messageType: MessageType.groupJoined,
          messageSenderName: 'Nora',
          messageText: '',
        ),
        translate: (_) async {
          calls++;
          throw MessageTranslationFailed('system_activity_requested_ai');
        },
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(_host(container));
      await _settle(tester);
      expect(find.text('Nora joined the group.'), findsOneWidget);
      expect(find.byType(MessageBubble), findsNothing);
      expect(calls, 0);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
  testWidgets('rejoined group keeps old cached translations original-only', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
    var calls = 0;
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(
        groupAiStartedAt: DateTime.utc(2026, 8, 4),
        messageSentAt: DateTime.utc(2026, 8, 3, 12),
        messageText: 'Hallo',
      ),
      translate: (_) async {
        calls++;
        throw MessageTranslationFailed('historical_work_forbidden');
      },
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(_host(container));
    await _settle(tester);
    container
        .read(messageTranslationsProvider('chat-1').notifier)
        .hydrateFromDb(
          const {
            'msg-1': MessageTranslation(
              translation: 'OLD PRIVATE TRANSLATION',
              interfaceText: 'OLD PRIVATE TRANSLATION',
              interfaceLang: 'uk',
              sourceLang: 'de',
              tokens: [],
            ),
          },
          'uk',
          'uk',
        );
    await _settle(tester);
    expect(find.textContaining('OLD PRIVATE TRANSLATION'), findsNothing);
    expect(find.textContaining('Hallo'), findsWidgets);
    expect(calls, 0);
    await tester.pumpWidget(const SizedBox.shrink());
  });
  testWidgets('failed translation reopen and explicit retry journey', (
    tester,
  ) async {
    await runRetryOwnershipJourney(tester);
  });
  setUp(() => SharedPreferences.setMockInitialValues({}));
  for (final outgoing in [false, true]) {
    testWidgets(
      'fast ${outgoing ? "sent" : "received"} translation keeps original visible and skips slow morph',
      (tester) async {
        final container = _containerForHeader(
          _PrimaryKnownLanguageChatService(
            pending: true,
            chatMode: 'practice',
            learningLanguageCode: 'de',
            messageText: 'Fast original',
            messageIsOutgoing: outgoing,
          ),
          primaryKnownLanguage: 'en',
          knownLanguages: ['en'],
        );
        await tester.pumpWidget(_host(container));
        await _pumpUntilFound(
          tester,
          find.byKey(const ValueKey('translation-fast-hold')),
        );
        expect(find.text('Fast original'), findsOneWidget);
        final hold = tester.widget<Opacity>(
          find.byKey(const ValueKey('translation-fast-hold')),
        );
        expect(hold.opacity, 1);
        container
            .read(messageTranslationsProvider('chat-1').notifier)
            .hydrateFromDb(
              const {
                'msg-1': MessageTranslation(
                  translation: 'Schnelles Ergebnis',
                  interfaceText: 'Fast original',
                  interfaceLang: 'en',
                  sourceLang: 'en',
                  tokens: [],
                  mode: LearningAidMode.translation,
                ),
              },
              'de',
              'en',
              replaceExisting: true,
            );
        await tester.pump();
        expect(find.byKey(const ValueKey('translation-clear')), findsNothing);
        expect(
          find.byKey(const ValueKey('translation-reshape-empty')),
          findsNothing,
        );
        expect(
          find.byKey(const ValueKey('translation-settled')),
          findsOneWidget,
        );
        await tester.pumpWidget(const SizedBox.shrink());
        container.dispose();
        await tester.pump();
        container.dispose();
        await tester.pump(const Duration(seconds: 20));
      },
    );
  }
  testWidgets('entry reveals the unread message, not just its divider', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final now = DateTime.now();
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(
        pending: true,
        chatMode: 'normal',
        messageText: 'The new message must be visible',
        messageSentAt: now,
        previousMessageSentAt: now.subtract(const Duration(minutes: 1)),
        previousMessageIsOutgoing: false,
        previousMessageText: List.filled(80, 'Earlier conversation.').join(' '),
      ),
      unreadMessageIds: ['msg-1'],
      primaryKnownLanguage: 'en',
      knownLanguages: ['en'],
    );
    await tester.pumpWidget(_host(container));
    await _settle(tester);
    final viewport = tester.getRect(find.byType(ListView).first);
    final message = tester.getRect(
      find.byKey(const ValueKey('message-row-reply-msg-1')),
    );
    expect(message.top, greaterThanOrEqualTo(viewport.top));
    expect(message.bottom, lessThanOrEqualTo(viewport.bottom + 1));
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
    await tester.pump(const Duration(seconds: 20));
  });
  testWidgets(
    'direct chat entry has a Material Chats parent; Back closes menu before popping',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final container = _containerForHeader(
        _PrimaryKnownLanguageChatService(
          messageText: 'Hello',
          learningLanguageCode: 'en',
        ),
        knownLanguages: ['en'],
        primaryKnownLanguage: 'en',
      );
      final router = GoRouter(
        routes: blabRouter.configuration.routes,
        initialLocation: '/chat/chat-1',
      );
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp.router(
            theme: blabTheme,
            routerConfig: router,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
          ),
        ),
      );
      await _settle(tester);
      expect(find.byType(ChatScreen), findsOneWidget);
      expect(router.canPop(), isTrue);
      await tester.tap(
        find.byWidgetPredicate(
          (w) => w is BlabIcon && w.name == 'more-vert - 20',
        ),
      );
      await _settle(tester);
      expect(find.byType(MenuItemButton), findsNWidgets(2));
      await tester.binding.handlePopRoute();
      await _settle(tester);
      expect(find.byType(MenuItemButton), findsNothing);
      expect(find.byType(ChatScreen), findsOneWidget);
      await tester.binding.handlePopRoute();
      await _settle(tester);
      expect(find.byType(ChatScreen), findsNothing);
      expect(find.byType(ChatsScreen), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
      await tester.pump();
      router.dispose();
      container.dispose();
      await tester.pump();
    },
  );

  testWidgets('active older translation cannot hide ready later text', (
    tester,
  ) async {
    final older = Completer<MessageTranslation>();
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(
        previousMessageIsOutgoing: false,
        previousMessageSentAt: DateTime.utc(2026, 8, 3, 11, 59),
      ),
      translate: (_) => older.future,
    );
    unawaited(
      container
          .read(messageTranslationsProvider('chat-1').notifier)
          .ensure(
            messageId: 'msg-0',
            text: 'Earlier',
            targetLang: 'uk',
            interfaceLang: 'uk',
          ),
    );
    await tester.pumpWidget(_host(container));
    await _settle(tester);
    expect(find.text('Привіт'), findsOneWidget);
    older.complete(
      const MessageTranslation(
        translation: 'Раніше',
        interfaceText: 'Раніше',
        interfaceLang: 'uk',
        sourceLang: 'en',
        tokens: [],
      ),
    );
    await _settle(tester);
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
    await tester.pump();
  });

  testWidgets(
    'uncached older incoming message cannot hide a ready later message',
    (tester) async {
      final container = _containerForHeader(
        _PrimaryKnownLanguageChatService(
          previousMessageIsOutgoing: false,
          previousMessageSentAt: DateTime.utc(2026, 8, 3, 11, 59),
          previousMessageText: 'Older uncached message',
        ),
      );
      await tester.pumpWidget(_host(container));
      await _settle(tester);
      expect(find.text('Привіт'), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
      await tester.pump();
      container.dispose();
      await tester.pump();
    },
  );

  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  testWidgets(
    'outside tap dismisses mode tip and focuses composer in one tap',
    (tester) async {
      final container = _containerForHeader(
        _PrimaryKnownLanguageChatService(chatMode: 'practice'),
      );
      await tester.pumpWidget(_host(container));
      await _settle(tester);
      await tester.tap(find.byKey(const ValueKey('mode-toggle')));
      await _settle(tester);
      expect(find.text('Normal mode'), findsOneWidget);
      final tipCard = find.byWidgetPredicate(
        (widget) => widget is Container && widget.constraints?.maxWidth == 280,
      );
      final cardBounds = tester.getRect(tipCard);
      expect(
        tester.getRect(find.text('Normal mode')).left - cardBounds.left,
        12,
      );
      final pointer = find.byKey(const ValueKey('mode-tip-pointer'));
      expect(pointer, findsOneWidget);
      expect(
        tester.getCenter(pointer).dx,
        closeTo(
          tester.getCenter(find.byKey(const ValueKey('mode-toggle'))).dx,
          1,
        ),
      );
      expect(tester.getRect(pointer).top, lessThan(cardBounds.top));
      final composer = find.byType(TextField);
      final field = tester.widget<TextField>(composer);
      expect(field.focusNode!.hasFocus, isFalse);
      await tester.tapAt(tester.getCenter(composer));
      await tester.pump();
      expect(find.text('Normal mode'), findsNothing);
      expect(field.focusNode!.hasFocus, isTrue);
      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
      await tester.pump();
      container.dispose();
      await tester.pump();
    },
  );

  testWidgets('unset group chat still opens the language picker', (
    tester,
  ) async {
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(
        needsPracticeLanguageSelection: true,
        groupAiStartedAt: DateTime.utc(2026, 8, 3),
      ),
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(_host(container));
    await _settle(tester);
    expect(find.text('I want to learn...'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('first open does not show the practice language picker', (
    tester,
  ) async {
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(needsPracticeLanguageSelection: true),
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(_host(container));
    await _settle(tester);
    expect(find.text('I want to learn...'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  test('confirmed first selection survives a stale list refresh', () async {
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(needsPracticeLanguageSelection: true),
    );
    addTearDown(container.dispose);
    await container.read(chatListProvider.future);
    await container
        .read(learningLanguageProvider('chat-1').notifier)
        .set(kBlabLanguages.firstWhere((language) => language.code == 'en'));
    expect(
      container
          .read(chatListProvider)
          .value!
          .single
          .needsPracticeLanguageSelection,
      isFalse,
    );
    expect(
      container.read(chatListProvider).value!.single.learningLanguage.code,
      'en',
    );
  });

  testWidgets(
    'normal mode targets the primary known language, not the interface '
    'language, for cache lookups',
    (tester) async {
      final container = ProviderContainer(
        overrides: [
          chatServiceProvider.overrideWithValue(
            _PrimaryKnownLanguageChatService(),
          ),
          authSessionProvider.overrideWith((ref) => Stream.value(null)),
          currentUserIdProvider.overrideWithValue('alice'),
          chatAiConsentServiceProvider.overrideWithValue(
            const AllowedChatAiFixture(),
          ),
          isOnlineProvider.overrideWithValue(false),
          typingIndicatorsEnabledProvider.overrideWithValue(false),
          pushNotificationGatewayProvider.overrideWithValue(
            _UnsupportedPushGateway(),
          ),
          pushTokenRepositoryProvider.overrideWithValue(
            _NoopPushTokenRepository(),
          ),
          translateMessageFnProvider.overrideWithValue((
            messageId, {
            targetLang,
          }) async {
            throw MessageTranslationFailed('unexpected_live_translation');
          }),
          typingTransportProvider('chat-1').overrideWithValue(_NoopTyping()),
          // The crux of the test: primary known language ('uk') differs
          // from the account's interface language ('en').
          currentProfileProvider.overrideWith(
            (_) async => const UserProfile(
              displayName: 'Alice',
              interfaceLanguage: 'en',
              knownLanguages: ['uk'],
              primaryKnownLanguage: 'uk',
            ),
          ),
        ],
      );
      await tester.pumpWidget(_host(container));
      await _settle(tester);

      // Normal mode + unknown source ('de' isn't on the ['uk'] known list)
      // → translation only, targeting primary known language 'uk'. This
      // only renders if the client asked the fake service for exactly
      // (targetLang: 'uk', interfaceLang: 'uk') — the pre-fix code would
      // have asked for (targetLang: 'de', interfaceLang: 'en') instead and
      // gotten a permanent cache miss.
      expect(find.text('Привіт'), findsOneWidget);
      expect(find.text('Hallo'), findsNothing);
    },
  );

  for (final outgoing in [false, true]) {
    testWidgets(
      'Normal pending message is immediate full contrast: $outgoing',
      (tester) async {
        final container = _containerForHeader(
          _PrimaryKnownLanguageChatService(
            pending: true,
            chatMode: 'normal',
            messageIsOutgoing: outgoing,
            messageText: 'Hello there',
          ),
          primaryKnownLanguage: 'en',
          knownLanguages: const ['en'],
        );
        await tester.pumpWidget(_host(container));
        await _settle(tester);
        final text = tester.widget<Text>(find.text('Hello there'));
        expect(text.style?.color, BlabColors.bubbleInk);
        expect(find.byKey(const ValueKey('translation-wave')), findsNothing);
        expect(
          find.byKey(const ValueKey('translation-glyph-reveal')),
          findsNothing,
        );
        await tester.pump(const Duration(seconds: 2));
        expect(find.text('Hello there'), findsOneWidget);
        expect(find.byKey(const ValueKey('translation-wave')), findsNothing);
        await tester.pumpWidget(const SizedBox.shrink());
        container.dispose();
        await tester.pump();
      },
    );
  }

  testWidgets('accessibility navigation does not disable outgoing wave', (
    tester,
  ) async {
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(
        pending: true,
        chatMode: 'practice',
        messageIsOutgoing: true,
        messageText: 'Hello there',
      ),
      primaryKnownLanguage: 'en',
      knownLanguages: const ['en'],
    );
    await tester.pumpWidget(_host(container, accessibleNavigation: true));
    await _settle(tester);
    expect(find.byKey(const ValueKey('translation-wave')), findsOneWidget);
    expect(find.text('Translating…'), findsNothing);
    await tester.pumpWidget(_host(container, disableAnimations: true));
    await _settle(tester);
    expect(find.byKey(const ValueKey('translation-wave')), findsNothing);
    expect(find.text('Translating…'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
    await tester.pump();
  });

  testWidgets(
    'one pending incoming message uses the shared lifecycle without a status row',
    (tester) async {
      final container = _containerForHeader(
        _PrimaryKnownLanguageChatService(
          pending: true,
          chatMode: 'practice',
          learningLanguageCode: 'de',
          messageText: 'Hello there',
        ),
        primaryKnownLanguage: 'en',
        knownLanguages: const ['en'],
      );
      await tester.pumpWidget(_host(container, accessibleNavigation: true));
      await _settle(tester);

      expect(
        find.byKey(const ValueKey('incoming-translation-placeholder')),
        findsNothing,
      );
      expect(find.byKey(const ValueKey('translation-wave')), findsOneWidget);
      expect(
        find.byKey(const ValueKey('incoming-translation-skeleton')),
        findsNothing,
      );
      expect(find.text('Translating…'), findsNothing);
      expect(find.text('Hello there'), findsWidgets);
      await tester.pump(const Duration(seconds: 9));
      await tester.pump();
      expect(find.byKey(const ValueKey('translation-wave')), findsOneWidget);
      expect(find.text('Translating…'), findsNothing);

      container
          .read(messageTranslationsProvider('chat-1').notifier)
          .hydrateFromDb(
            const {
              'msg-1': MessageTranslation(
                translation: 'Hallo zusammen',
                interfaceText: 'Hello there',
                interfaceLang: 'en',
                sourceLang: 'en',
                tokens: [],
                mode: LearningAidMode.translation,
              ),
            },
            'de',
            'en',
            replaceExisting: true,
          );
      await _pumpUntilFound(
        tester,
        find.byWidgetPredicate(
          (widget) => widget is MessageText && widget.text == 'Hallo zusammen',
        ),
      );
      expect(find.byKey(const ValueKey('translation-clear')), findsNothing);
      expect(
        find.byKey(const ValueKey('translation-reshape-empty')),
        findsNothing,
      );
      expect(find.byKey(const ValueKey('translation-land')), findsNothing);
      expect(
        find.byWidgetPredicate(
          (widget) => widget is MessageText && widget.text == 'Hallo zusammen',
        ),
        findsOneWidget,
      );
      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
      await tester.pump();
    },
  );

  testWidgets(
    'reduced motion keeps incoming original readable and swaps directly',
    (tester) async {
      final container = _containerForHeader(
        _PrimaryKnownLanguageChatService(
          pending: true,
          chatMode: 'practice',
          learningLanguageCode: 'de',
          messageText: 'Reduced motion message',
        ),
        primaryKnownLanguage: 'en',
        knownLanguages: const ['en'],
      );

      await tester.pumpWidget(_host(container, disableAnimations: true));
      await _settle(tester);

      expect(
        find.byKey(const ValueKey('incoming-translation-placeholder')),
        findsNothing,
      );
      expect(find.byKey(const ValueKey('translation-wave')), findsNothing);
      expect(find.text('Translating…'), findsNothing);
      expect(find.text('Reduced motion message'), findsOneWidget);

      container
          .read(messageTranslationsProvider('chat-1').notifier)
          .hydrateFromDb(
            const {
              'msg-1': MessageTranslation(
                translation: 'Nachricht ohne Bewegung',
                interfaceText: 'Reduced motion message',
                interfaceLang: 'en',
                sourceLang: 'en',
                tokens: [],
                mode: LearningAidMode.translation,
              ),
            },
            'de',
            'en',
            replaceExisting: true,
          );
      final finalMessage = find.byWidgetPredicate(
        (widget) =>
            widget is MessageText && widget.text == 'Nachricht ohne Bewegung',
      );
      await _pumpUntilFound(tester, finalMessage);

      expect(find.byKey(const ValueKey('translation-wave')), findsNothing);
      expect(find.byKey(const ValueKey('translation-clear')), findsNothing);
      expect(
        find.byKey(const ValueKey('translation-reshape-empty')),
        findsNothing,
      );
      expect(finalMessage, findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
      await tester.pump();
    },
  );

  testWidgets(
    'simultaneous incoming messages show authored text under the shared shimmer',
    (tester) async {
      final now = DateTime.now();
      final container = _containerForHeader(
        _PrimaryKnownLanguageChatService(
          pending: true,
          chatMode: 'practice',
          learningLanguageCode: 'de',
          messageText: 'Second message',
          messageSentAt: now,
          previousMessageSentAt: now.subtract(const Duration(seconds: 1)),
          previousMessageIsOutgoing: false,
          previousMessageText: 'First message',
        ),
        primaryKnownLanguage: 'en',
        knownLanguages: const ['en'],
      );
      await tester.pumpWidget(_host(container));
      await _settle(tester);

      expect(
        find.byKey(const ValueKey('incoming-translation-placeholder')),
        findsNothing,
      );
      expect(find.text('Translating 2 messages…'), findsNothing);
      expect(find.text('Translating…'), findsNothing);
      expect(find.byKey(const ValueKey('translation-wave')), findsNWidgets(2));
      expect(find.text('First message'), findsWidgets);
      expect(find.text('Second message'), findsWidgets);

      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
      await tester.pump();
    },
  );

  testWidgets(
    'unread divider stays anchored as translations resolve and mode changes',
    (tester) async {
      final now = DateTime.now();
      final container = _containerForHeader(
        _PrimaryKnownLanguageChatService(
          pending: true,
          chatMode: 'practice',
          learningLanguageCode: 'de',
          messageText: 'The second original message is intentionally longer.',
          messageSentAt: now,
          previousMessageSentAt: now.subtract(const Duration(seconds: 1)),
          previousMessageIsOutgoing: false,
          previousMessageText:
              'The first original message is also intentionally much longer.',
        ),
        unreadMessageIds: const ['msg-0', 'msg-1'],
        primaryKnownLanguage: 'en',
        knownLanguages: const ['en'],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(_host(container));
      await _settle(tester);

      final divider = find.text('2 new messages');
      expect(divider, findsOneWidget);

      container
          .read(messageTranslationsProvider('chat-1').notifier)
          .hydrateFromDb(
            const {
              'msg-0': MessageTranslation(
                translation: 'Erste Nachricht.',
                interfaceText:
                    'The first original message is also intentionally much longer.',
                interfaceLang: 'en',
                sourceLang: 'en',
                tokens: [],
                mode: LearningAidMode.translation,
              ),
              'msg-1': MessageTranslation(
                translation: 'Zweite Nachricht.',
                interfaceText:
                    'The second original message is intentionally longer.',
                interfaceLang: 'en',
                sourceLang: 'en',
                tokens: [],
                mode: LearningAidMode.translation,
              ),
            },
            'de',
            'en',
            replaceExisting: true,
          );
      await tester.pump(const Duration(milliseconds: 700));
      expect(divider, findsOneWidget);
      expect(
        tester.widget<ListView>(find.byType(ListView).first).controller!.offset,
        0,
      );

      await tester.tap(find.byKey(const ValueKey('mode-toggle')));
      await _settle(tester);
      expect(divider, findsOneWidget);
      // FR-39: when all content fits, bottom retention takes precedence over
      // keeping the old divider coordinate across different bubble heights.
      expect(
        tester.widget<ListView>(find.byType(ListView).first).controller!.offset,
        0,
      );

      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
      await tester.pump(const Duration(seconds: 9));
    },
  );

  testWidgets('chat header separates navigation, identity, and mode groups', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const partnerName = 'Alexandria Longlastname';
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(partnerName: partnerName),
    );
    await tester.pumpWidget(_host(container, textScale: 2));
    await _settle(tester);

    final back = find.byWidgetPredicate(
      (widget) => widget is BlabIcon && widget.name == 'nav-arrow-left - 20',
    );
    final avatar = find.ancestor(
      of: find.text('AL'),
      matching: find.byWidgetPredicate((widget) {
        final decoration = widget is Container ? widget.decoration : null;
        return decoration is BoxDecoration &&
            decoration.shape == BoxShape.circle;
      }),
    );
    final name = find.text(partnerName);
    final modeSwitch = find.byKey(const ValueKey('mode-toggle'));

    final backRect = tester.getRect(back);
    final avatarRect = tester.getRect(avatar);
    final nameRect = tester.getRect(name);
    final switchRect = tester.getRect(modeSwitch);

    expect(avatarRect.left - backRect.right, 12);
    expect(nameRect.left - avatarRect.right, 10);
    expect(switchRect.top, greaterThan(nameRect.bottom));
  });

  testWidgets('standard chat header keeps the switch before the menu', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(
        partnerName: 'Bob Local',
        chatMode: 'practice',
      ),
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      _host(
        container,
        theme: blabTheme.copyWith(
          textTheme: blabTheme.textTheme.apply(fontFamily: 'Roboto'),
        ),
      ),
    );
    await _settle(tester);

    final overflow = find.byWidgetPredicate(
      (widget) => widget is BlabIcon && widget.name == 'more-vert - 20',
    );
    final mode = find.byKey(const ValueKey('mode-toggle'));
    final before = tester.getRect(mode);
    final menu = tester.getRect(overflow);
    expect(before.right, lessThan(menu.left));
    expect(before.center.dy, closeTo(menu.center.dy, 1));
    await tester.tap(overflow);
    await tester.pumpAndSettle();
    expect(tester.getRect(mode), before);
    expect(
      tester.getTopLeft(find.byType(MenuItemButton).first).dy,
      greaterThanOrEqualTo(before.bottom),
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 9));
  });

  testWidgets('chat header avatar and name use the approved treatment', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(partnerName: 'Bob Local'),
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(_host(container));
    await _settle(tester);

    final avatar = find.ancestor(
      of: find.text('BO'),
      matching: find.byWidgetPredicate((widget) {
        final decoration = widget is Container ? widget.decoration : null;
        return decoration is BoxDecoration &&
            decoration.shape == BoxShape.circle;
      }),
    );
    final avatarRect = tester.getRect(avatar);
    final decoration =
        tester.widget<Container>(avatar).decoration! as BoxDecoration;
    final name = tester.widget<Text>(find.text('Bob Local'));

    expect(avatarRect.size, const Size.square(36));
    expect(decoration.color, const Color(0xFF46281C));
    expect(decoration.boxShadow, const [
      BoxShadow(color: Color(0x21231208), offset: Offset(0, 2), blurRadius: 4),
    ]);
    expect(name.style?.fontSize, 15);
    expect(name.style?.height, 1.2);
    expect(name.style?.fontWeight, FontWeight.w800);
    expect(name.style?.color, const Color(0xFF46281C));
    // Real Roboto glyphs replace Ahem's square-glyph width assumption.
    final nameText = find.text('Bob Local');
    expect(
      tester.renderObject<RenderParagraph>(nameText).didExceedMaxLines,
      false,
    );
    expect(name.maxLines, 1);
    expect(name.overflow, TextOverflow.ellipsis);
    expect(find.text('ONLINE'), findsNothing);
  });

  testWidgets('chat menu uses the approved warm preference treatment', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(
        partnerName: 'Bob Local',
        learningLanguageCode: 'uk',
      ),
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(_host(container));
    await _settle(tester);

    await tester.tap(
      find.byWidgetPredicate(
        (widget) => widget is BlabIcon && widget.name == 'more-vert - 20',
      ),
    );
    await tester.pump();

    expect(find.byType(MenuItemButton), findsNWidgets(2));
    final menu = tester.widget<MenuAnchor>(find.byType(MenuAnchor));
    expect(menu.style!.backgroundColor!.resolve({}), BlabColors.chatSurface);
    final shape = menu.style!.shape!.resolve({})! as RoundedRectangleBorder;
    expect(shape.borderRadius, BorderRadius.circular(14));
    expect(shape.side.color, BlabColors.chatDivider);

    final learningLabel = tester.widget<Text>(find.text('Learning language'));
    expect(learningLabel.style?.fontSize, 15);
    expect(learningLabel.style?.fontWeight, FontWeight.w400);
    expect(learningLabel.style?.color, const Color(0xFF46281C));

    final languageValue = tester.widget<Text>(find.text('Ukrainian'));
    expect(languageValue.style?.fontSize, 14);
    expect(languageValue.style?.fontWeight, FontWeight.w400);
    expect(languageValue.style?.color, const Color(0xFF917869));

    final menuRows = <Finder>[
      find.ancestor(
        of: find.text('Learning language'),
        matching: find.byType(InkWell),
      ),
      find.ancestor(
        of: find.text('Translation preferences'),
        matching: find.byType(InkWell),
      ),
    ];
    for (final row in menuRows) {
      expect(tester.getSize(row).height, greaterThanOrEqualTo(52));
    }

    final arrows = tester
        .widgetList<BlabIcon>(find.byType(BlabIcon))
        .where((icon) => icon.name == 'nav-arrow-right - 20');
    expect(arrows, hasLength(2));
    expect(
      arrows.every(
        (icon) => icon.size == 20 && icon.color == const Color(0xFF917869),
      ),
      isTrue,
    );
    final arrowFinder = find.byWidgetPredicate(
      (widget) => widget is BlabIcon && widget.name == 'nav-arrow-right - 20',
    );
    final firstArrow = tester.getRect(arrowFinder.at(0));
    final secondArrow = tester.getRect(arrowFinder.at(1));
    final language = tester.getRect(find.text('Ukrainian'));
    final row = tester.getRect(menuRows.first);
    expect(firstArrow.right, secondArrow.right);
    expect(firstArrow.left - language.right, closeTo(4, 0.01));
    expect(row.right - firstArrow.right, closeTo(16, 0.01));
    expect(row.width, lessThan(300));
    expect(row.left, greaterThanOrEqualTo(8));
    expect(row.right, lessThanOrEqualTo(382));
    final overflow = find.byWidgetPredicate(
      (widget) => widget is BlabIcon && widget.name == 'more-vert - 20',
    );
    expect(row.top, greaterThan(tester.getRect(overflow).bottom));
  });

  const chatMenuCopy = {
    'en': ('Learning language', 'Portuguese', 'Translation preferences'),
    'de': ('Lernsprache', 'Portugiesisch', 'Übersetzungs\u00ADeinstellungen'),
    'es': ('Idioma de aprendizaje', 'Portugués', 'Preferencias de traducción'),
    'uk': ('Мова вивчення', 'Португальська', 'Налаштування перекладу'),
  };
  for (final entry in chatMenuCopy.entries) {
    for (final group in [false, true]) {
      for (final mode in ['normal', 'practice']) {
        for (final largeText in [false, true]) {
          testWidgets(
            'chat menu layout: ${entry.key} group=$group mode=$mode large=$largeText',
            (tester) async {
              final screenWidth = largeText ? 320.0 : 390.0;
              tester.view.physicalSize = Size(screenWidth, 800);
              tester.view.devicePixelRatio = 1;
              addTearDown(tester.view.resetPhysicalSize);
              addTearDown(tester.view.resetDevicePixelRatio);
              final container = _containerForHeader(
                _PrimaryKnownLanguageChatService(
                  partnerName: group ? 'Local chat group' : 'Bob Local',
                  learningLanguageCode: 'pt',
                  chatMode: mode,
                  groupAiStartedAt: group ? DateTime.utc(2026, 8, 2) : null,
                ),
              );
              addTearDown(container.dispose);
              await tester.pumpWidget(
                _host(
                  container,
                  locale: Locale(entry.key),
                  theme: blabTheme.copyWith(
                    textTheme: blabTheme.textTheme.apply(fontFamily: 'Roboto'),
                  ),
                  textScale: largeText ? 2 : 1,
                ),
              );
              await _settle(tester);
              final overflow = find.byWidgetPredicate(
                (widget) =>
                    widget is BlabIcon && widget.name == 'more-vert - 20',
              );
              final toggle = find.byKey(const ValueKey('mode-toggle'));
              final switchBounds = tester.getRect(toggle);
              final dot = tester.getRect(overflow);
              final l10n = tester.element(toggle).l10n;
              expect(
                find.descendant(
                  of: toggle,
                  matching: find.text(
                    mode == 'practice' ? l10n.practiceMode : l10n.normalMode,
                  ),
                ),
                findsOneWidget,
              );
              if (!largeText && !group) {
                expect(switchBounds.right, lessThan(dot.left));
                expect(switchBounds.center.dy, closeTo(dot.center.dy, 1));
              }
              await tester.tap(overflow);
              await tester.pumpAndSettle();
              expect(tester.getRect(toggle), switchBounds);
              final rows = find.byType(MenuItemButton);
              expect(rows, findsNWidgets(2));
              final first = tester.getRect(rows.first);
              final second = tester.getRect(rows.last);
              expect(first.top, greaterThanOrEqualTo(switchBounds.bottom));
              expect(first.left, greaterThanOrEqualTo(8));
              expect(first.right, lessThanOrEqualTo(screenWidth - 8));
              expect(
                first.width,
                lessThanOrEqualTo(screenWidth - (largeText ? 24 : 50)),
              );
              expect(first.left, closeTo(second.left, 0.01));
              expect(first.right, closeTo(second.right, 0.01));
              expect(first.height, greaterThanOrEqualTo(52));
              expect(second.height, greaterThanOrEqualTo(52));
              for (final (row, copy) in [
                (rows.first, entry.value.$1),
                (rows.first, entry.value.$2),
                (rows.last, entry.value.$3),
              ]) {
                final text = find.descendant(
                  of: row,
                  matching: find.text(copy),
                );
                expect(
                  text,
                  findsOneWidget,
                  reason: tester
                      .widgetList<Text>(
                        find.descendant(of: row, matching: find.byType(Text)),
                      )
                      .map((label) => label.data?.runes.toList())
                      .toString(),
                );
                final richText = find.descendant(
                  of: text,
                  matching: find.byType(RichText),
                );
                final paragraph = tester.renderObject<RenderParagraph>(
                  richText,
                );
                expect(paragraph.didExceedMaxLines, isFalse);
                if (!largeText) {
                  final boxes = paragraph.getBoxesForSelection(
                    TextSelection(baseOffset: 0, extentOffset: copy.length),
                  );
                  expect(boxes.map((box) => box.top).toSet(), hasLength(1));
                }
              }
              final chevrons = find.descendant(
                of: rows,
                matching: find.byWidgetPredicate(
                  (widget) =>
                      widget is BlabIcon &&
                      widget.name == 'nav-arrow-right - 20',
                ),
              );
              expect(chevrons, findsNWidgets(2));
              expect(
                tester.getRect(chevrons.first).right,
                closeTo(tester.getRect(chevrons.last).right, 0.01),
              );
              expect(
                tester.getRect(chevrons.first).left -
                    tester.getRect(find.text(entry.value.$2)).right,
                closeTo(4, 0.01),
              );
              await tester.tapAt(const Offset(10, 760));
              await tester.pumpAndSettle();
              expect(rows, findsNothing);
              expect(tester.takeException(), isNull);
              await tester.pumpWidget(const SizedBox.shrink());
              await tester.pump(const Duration(seconds: 9));
            },
          );
        }
      }
    }
  }

  testWidgets('date divider precedes and introduces a learning-language era', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final sentAt = DateTime.now().subtract(const Duration(days: 1));
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(
        learningLanguageCode: 'uk',
        messageIsOutgoing: true,
        messageSentAt: sentAt,
        previousMessageSentAt: sentAt.subtract(const Duration(days: 1)),
      ),
      languageTimeline: [
        {
          'revision': 2,
          'learning_language': 'uk',
          'created_at': sentAt
              .subtract(const Duration(minutes: 1))
              .toIso8601String(),
        },
      ],
    );
    await tester.pumpWidget(_host(container));
    await _settle(tester);

    final previousBubbleRect = tester.getRect(
      find.ancestor(
        of: find.text('Earlier'),
        matching: find.byType(MessageInteractionTarget),
      ),
    );
    final dateRect = tester.getRect(find.text('Yesterday'));
    final languageRect = tester.getRect(find.text('Now learning Ukrainian'));
    final messageRect = tester.getRect(
      find.byType(MessageInteractionTarget).first,
    );

    expect(dateRect.top - previousBubbleRect.bottom, 18);
    expect(dateRect.top, lessThan(languageRect.top));
    expect(languageRect.top, lessThan(messageRect.top));
    expect(languageRect.top - dateRect.bottom, 10);
    expect(messageRect.top - languageRect.bottom, 10);

    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
  });

  testWidgets('Ukrainian learning markers use natural accusative sentences', (
    tester,
  ) async {
    const expectations = {
      'nl': 'Тепер вивчаєш нідерландську.',
      'en': 'Тепер вивчаєш англійську.',
      'fr': 'Тепер вивчаєш французьку.',
      'de': 'Тепер вивчаєш німецьку.',
      'hi': 'Тепер вивчаєш гінді.',
      'it': 'Тепер вивчаєш італійську.',
      'pt': 'Тепер вивчаєш португальську.',
      'es': 'Тепер вивчаєш іспанську.',
      'ta': 'Тепер вивчаєш тамільську.',
      'tr': 'Тепер вивчаєш турецьку.',
      'uk': 'Тепер вивчаєш українську.',
    };

    for (final entry in expectations.entries) {
      final sentAt = DateTime.now().subtract(const Duration(days: 1));
      final container = _containerForHeader(
        _PrimaryKnownLanguageChatService(
          learningLanguageCode: entry.key,
          messageIsOutgoing: true,
          messageSentAt: sentAt,
          previousMessageSentAt: sentAt.subtract(const Duration(days: 1)),
        ),
        languageTimeline: [
          {
            'revision': 2,
            'learning_language': entry.key,
            'created_at': sentAt
                .subtract(const Duration(minutes: 1))
                .toIso8601String(),
          },
        ],
      );
      await tester.pumpWidget(_host(container, locale: const Locale('uk')));
      await _settle(tester);

      expect(find.text(entry.value), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
    }
  });

  testWidgets(
    'practice history keeps the completed language from its saved era',
    (tester) async {
      final sentAt = DateTime.utc(2026, 8, 28, 16, 11, 56);
      final cutoff = DateTime.utc(2026, 8, 29, 7, 40, 50);
      final timeline = [
        {
          'revision': 1,
          'learning_language': 'de',
          'created_at': DateTime.utc(2026, 8, 28, 10, 5).toIso8601String(),
        },
        {
          'revision': 2,
          'learning_language': 'uk',
          'created_at': DateTime.utc(2026, 8, 28, 16, 11, 45).toIso8601String(),
        },
        {
          'revision': 3,
          'learning_language': 'en',
          'created_at': DateTime.utc(2026, 8, 29, 7, 39, 38).toIso8601String(),
        },
        {
          'revision': 4,
          'learning_language': 'de',
          'created_at': cutoff.toIso8601String(),
        },
      ];
      final service = _PrimaryKnownLanguageChatService(
        learningLanguageCode: 'de',
        chatMode: 'practice',
        translationCutoffAt: cutoff,
        messageIsOutgoing: true,
        messageSentAt: sentAt,
        messageText: 'I went to school today',
        languageTimeline: timeline,
        preparedPackages: [
          {
            'message_id': 'msg-1',
            'chat_id': 'chat-1',
            'viewer_id': 'alice',
            'learning_language': 'uk',
            'primary_known_language': 'en',
            'language_revision': 2,
            'status': 'ready',
            'translation_text': 'Я сьогодні ходила до школи',
            'interface_text': 'I went to school today',
            'source_lang': 'en',
            'aid_mode': 'translation',
            'tokens': const <Map<String, dynamic>>[],
          },
        ],
      );
      final container = _containerForHeader(
        service,
        languageTimeline: timeline,
        primaryKnownLanguage: 'en',
        knownLanguages: const ['en'],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(_host(container));
      await _settle(tester);
      await tester.pump(const Duration(seconds: 3));

      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is MessageText &&
              widget.text == 'Я сьогодні ходила до школи',
        ),
        findsOneWidget,
      );
      expect(find.text('I went to school today'), findsNothing);
    },
  );

  testWidgets(
    'outgoing practice history updates after recovering a stale timeline',
    (tester) async {
      final sentAt = DateTime.utc(2026, 8, 28, 16, 11, 56);
      final fullTimeline = [
        {
          'revision': 1,
          'learning_language': 'de',
          'created_at': DateTime.utc(2026, 8, 28, 10, 5).toIso8601String(),
        },
        {
          'revision': 2,
          'learning_language': 'nl',
          'created_at': DateTime.utc(2026, 8, 28, 16, 12).toIso8601String(),
        },
      ];
      SharedPreferences.setMockInitialValues({
        'cached_language_timeline:alice:chat-1': jsonEncode([
          fullTimeline.last,
        ]),
      });
      final service = _PrimaryKnownLanguageChatService(
        learningLanguageCode: 'nl',
        chatMode: 'practice',
        messageIsOutgoing: true,
        messageSentAt: sentAt,
        messageText: 'Good morning, Alice!',
        languageTimeline: fullTimeline,
        preparedPackages: [
          {
            'message_id': 'msg-1',
            'chat_id': 'chat-1',
            'viewer_id': 'alice',
            'learning_language': 'de',
            'primary_known_language': 'en',
            'language_revision': 1,
            'status': 'ready',
            'translation_text': 'Guten Morgen, Alice!',
            'interface_text': 'Good morning, Alice!',
            'source_lang': 'en',
            'aid_mode': 'translation',
            'tokens': const <Map<String, dynamic>>[],
          },
          {
            'message_id': 'msg-1',
            'chat_id': 'chat-1',
            'viewer_id': 'alice',
            'learning_language': 'nl',
            'primary_known_language': 'en',
            'language_revision': 2,
            'status': 'ready',
            'translation_text': 'Goedemorgen, Alice!',
            'interface_text': 'Good morning, Alice!',
            'source_lang': 'en',
            'aid_mode': 'translation',
            'tokens': const <Map<String, dynamic>>[],
          },
        ],
      );
      final container = _containerForHeader(
        service,
        loadLanguageTimelineFromService: true,
        primaryKnownLanguage: 'en',
        knownLanguages: const ['en'],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(_host(container));
      await _settle(tester);
      await tester.pump(const Duration(seconds: 3));

      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is MessageText && widget.text == 'Guten Morgen, Alice!',
        ),
        findsOneWidget,
      );
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is MessageText && widget.text == 'Goedemorgen, Alice!',
        ),
        findsNothing,
      );
    },
  );

  testWidgets('language marker keeps padding between message bubbles', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final sentAt = DateTime.utc(2026, 8, 3, 12, 1);
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(
        learningLanguageCode: 'uk',
        messageIsOutgoing: true,
        messageSentAt: sentAt,
        previousMessageSentAt: sentAt.subtract(const Duration(minutes: 1)),
      ),
      languageTimeline: [
        {
          'revision': 2,
          'learning_language': 'uk',
          'created_at': sentAt
              .subtract(const Duration(seconds: 30))
              .toIso8601String(),
        },
      ],
    );
    await tester.pumpWidget(_host(container));
    await _settle(tester);

    final previousBubbleRect = tester.getRect(
      find.ancestor(
        of: find.text('Earlier'),
        matching: find.byType(MessageInteractionTarget),
      ),
    );
    final markerRect = tester.getRect(find.text('Now learning Ukrainian'));
    final bubbleRects = [
      tester.getRect(find.byType(MessageInteractionTarget).at(0)),
      tester.getRect(find.byType(MessageInteractionTarget).at(1)),
    ]..sort((a, b) => a.top.compareTo(b.top));
    final currentBubbleRect = bubbleRects.last;

    expect(markerRect.top - previousBubbleRect.bottom, 10);
    expect(currentBubbleRect.top - markerRect.bottom, 10);

    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
  });

  testWidgets(
    'consecutive language changes without messages show only the final marker',
    (tester) async {
      final sentAt = DateTime.utc(2026, 8, 3, 12, 3);
      final container = _containerForHeader(
        _PrimaryKnownLanguageChatService(
          learningLanguageCode: 'fr',
          messageIsOutgoing: true,
          messageSentAt: sentAt,
          previousMessageSentAt: DateTime.utc(2026, 8, 3, 12),
        ),
        languageTimeline: [
          {
            'revision': 1,
            'learning_language': 'de',
            'created_at': DateTime.utc(2026, 8, 3, 11).toIso8601String(),
          },
          {
            'revision': 2,
            'learning_language': 'es',
            'created_at': DateTime.utc(2026, 8, 3, 12, 1).toIso8601String(),
          },
          {
            'revision': 3,
            'learning_language': 'fr',
            'created_at': DateTime.utc(2026, 8, 3, 12, 2).toIso8601String(),
          },
        ],
      );
      await tester.pumpWidget(_host(container));
      await _settle(tester);

      expect(find.text('Now learning Spanish'), findsNothing);
      expect(find.text('Now learning French'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
    },
  );

  testWidgets('language changes separated by messages keep both markers', (
    tester,
  ) async {
    final sentAt = DateTime.utc(2026, 8, 3, 12, 3);
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(
        learningLanguageCode: 'fr',
        messageIsOutgoing: true,
        messageSentAt: sentAt,
        previousMessageSentAt: DateTime.utc(2026, 8, 3, 12, 1, 30),
      ),
      languageTimeline: [
        {
          'revision': 1,
          'learning_language': 'de',
          'created_at': DateTime.utc(2026, 8, 3, 11).toIso8601String(),
        },
        {
          'revision': 2,
          'learning_language': 'es',
          'created_at': DateTime.utc(2026, 8, 3, 12, 1).toIso8601String(),
        },
        {
          'revision': 3,
          'learning_language': 'fr',
          'created_at': DateTime.utc(2026, 8, 3, 12, 2).toIso8601String(),
        },
      ],
    );
    await tester.pumpWidget(_host(container));
    await _settle(tester);

    expect(find.text('Now learning Spanish'), findsOneWidget);
    expect(find.text('Now learning French'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
  });

  test('saving a learning language refreshes its private timeline', () async {
    final service = _PrimaryKnownLanguageChatService(
      learningLanguageCode: 'uk',
      languageTimeline: [
        {
          'revision': 1,
          'learning_language': 'uk',
          'created_at': DateTime.utc(2026, 8, 28).toIso8601String(),
        },
      ],
    );
    final container = ProviderContainer(
      overrides: [
        chatServiceProvider.overrideWithValue(service),
        authSessionProvider.overrideWith((ref) => Stream.value(null)),
      ],
    );
    addTearDown(container.dispose);

    await container.read(chatListProvider.future);
    await container.read(chatLanguageTimelineProvider('chat-1').future);
    expect(service.languageTimelineFetchCount, 1);

    final german = kBlabLanguages.firstWhere((lang) => lang.code == 'de');
    await container
        .read(learningLanguageProvider('chat-1').notifier)
        .set(german);
    await container.read(chatLanguageTimelineProvider('chat-1').future);

    expect(service.languageTimelineFetchCount, 2);
  });

  testWidgets('both modes expose authored text while Practice still waits', (
    tester,
  ) async {
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(
        pending: true,
        chatMode: 'practice',
        messageText: 'Read this immediately',
      ),
      primaryKnownLanguage: 'en',
      knownLanguages: ['en'],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(_host(container));
    await _settle(tester);
    expect(find.text('Read this immediately'), findsWidgets);
    await tester.tap(find.byKey(const ValueKey('mode-toggle')));
    await _settle(tester);
    expect(container.read(chatModeProvider('chat-1')), ChatMode.normal);
    expect(find.text('Read this immediately'), findsWidgets);
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
    await tester.pump(const Duration(seconds: 20));
  });

  testWidgets(
    'mode switches retain the same visible history message in both directions',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final service = _InteractionHistoryService();
      final container = _containerForHeader(
        service,
        primaryKnownLanguage: 'en',
        knownLanguages: ['en'],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(_host(container));
      await _settle(tester);
      final controller = tester
          .widget<ListView>(find.byType(ListView).first)
          .controller!;
      controller.jumpTo(1600);
      await _settle(tester);
      final texts = find
          .byType(Text)
          .evaluate()
          .where(
            (e) =>
                (e.widget as Text).data?.startsWith('Original message ') ??
                false,
          );
      final visible =
          texts.where((e) {
            final r = e.findRenderObject() as RenderBox;
            final top = r.localToGlobal(Offset.zero).dy;
            return top + r.size.height > 80 && top < 700;
          }).toList()..sort(
            (a, b) => (a.findRenderObject() as RenderBox)
                .localToGlobal(Offset.zero)
                .dy
                .compareTo(
                  (b.findRenderObject() as RenderBox)
                      .localToGlobal(Offset.zero)
                      .dy,
                ),
          );
      final original = (visible.first.widget as Text).data!;
      final id = RegExp(
        r'Original message (\d+)',
      ).firstMatch(original)!.group(1)!;
      final before = tester.getTopLeft(find.text(original)).dy;
      await tester.tap(find.byKey(const ValueKey('mode-toggle')));
      await _settle(tester);
      final translated = find.byWidgetPredicate(
        (w) => w is MessageText && w.text.startsWith('Nachricht $id.'),
      );
      expect(translated, findsOneWidget);
      expect(tester.getTopLeft(translated).dy, closeTo(before, 2));
      await tester.tap(find.byKey(const ValueKey('mode-toggle')));
      await _settle(tester);
      expect(tester.getTopLeft(find.text(original)).dy, closeTo(before, 2));
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 20));
    },
  );

  testWidgets('quoted reply tap finds its virtualized original', (
    tester,
  ) async {
    final service = _InteractionHistoryService(paged: true);
    final container = _containerForHeader(
      service,
      primaryKnownLanguage: 'en',
      knownLanguages: ['en'],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(_host(container));
    await _settle(tester);
    final quote = find.text(service.history[4].originalText);
    expect(quote, findsOneWidget);
    await tester.tap(quote);
    for (var i = 0; i < 50; i++) {
      await tester.pump(const Duration(milliseconds: 20));
    }
    expect(service.historyPageRequests, greaterThan(1));
    final highlight = tester.widget<AnimatedContainer>(
      find.byKey(ValueKey('reply-jump-highlight-${service.history[4].id}')),
    );
    expect(
      (highlight.decoration as BoxDecoration).color,
      const Color(0xFFE9E1D7),
    );
    await tester.pump(const Duration(milliseconds: 1400));
    final faded = tester.widget<AnimatedContainer>(
      find.byKey(ValueKey('reply-jump-highlight-${service.history[4].id}')),
    );
    expect((faded.decoration as BoxDecoration).color, const Color(0x00E9E1D7));
    final targets = find.text(service.history[4].originalText).evaluate();
    expect(
      targets.any((e) {
        final r = e.findRenderObject() as RenderBox;
        final y = r.localToGlobal(Offset.zero).dy;
        return y > 60 && y < 500;
      }),
      isTrue,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 20));
  });

  for (final retainedFocus in [false, true]) {
    testWidgets(
      'BLA17 composer tap dismisses selected message with retainedFocus=$retainedFocus',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final container = _containerForHeader(
          _PrimaryKnownLanguageChatService(),
        );
        addTearDown(container.dispose);
        await tester.pumpWidget(_host(container));
        await _settle(tester);
        final composer = find.byKey(
          const ValueKey('composer-message-text-field'),
        );
        await tester.enterText(composer, 'Keep my draft');
        final field = tester.widget<TextField>(composer);
        if (retainedFocus) {
          tester.testTextInput.hide();
        } else {
          field.focusNode!.unfocus();
        }
        await _settle(tester);
        expect(field.focusNode!.hasFocus, retainedFocus);
        await tester.longPress(find.text('Привіт'));
        await _settle(tester);
        expect(
          find.byKey(const ValueKey('message-action-reply')),
          findsOneWidget,
        );
        final restingY = tester.getTopLeft(composer).dy;
        await tester.tap(composer);
        await _settle(tester);
        expect(
          find.byKey(const ValueKey('message-action-reply')),
          findsNothing,
        );
        expect(field.focusNode!.hasFocus, isTrue);
        expect(tester.testTextInput.isVisible, isTrue);
        expect(field.controller!.text, 'Keep my draft');
        tester.view.viewInsets = const FakeViewPadding(bottom: 300);
        await _settle(tester);
        expect(tester.getTopLeft(composer).dy, lessThan(restingY - 250));
        expect(field.controller!.text, 'Keep my draft');
        tester.view.resetViewInsets();
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 20));
      },
    );
  }

  testWidgets(
    'BLA17 composer selection preserves mention draft and edit identity',
    (tester) async {
      final service = _PrimaryKnownLanguageChatService(
        partnerName: 'Ash',
        messageText: '@Ash hello',
        messageMentions: const [
          MessageMention(userId: 'ash', label: 'Ash', start: 0),
        ],
        messageIsOutgoing: true,
        messageSentAt: DateTime.now(),
      );
      final container = _containerForHeader(
        service,
        mentionMembers: [
          {'user_id': 'ash', 'display_name': 'Ash'},
        ],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(_host(container));
      await _settle(tester);
      final composer = find.byKey(
        const ValueKey('composer-message-text-field'),
      );
      await tester.enterText(composer, '@');
      await _settle(tester);
      await tester.tap(find.text('Ash').last);
      await _settle(tester);
      final field = tester.widget<TextField>(composer);
      final controller = field.controller! as MentionController;
      expect(controller.mentions.single.userId, 'bob');
      field.focusNode!.unfocus();
      await _settle(tester);
      await tester.longPress(find.text('Привіт'));
      await _settle(tester);
      expect(find.byKey(const ValueKey('message-action-edit')), findsOneWidget);
      await tester.tap(composer);
      await _settle(tester);
      expect(find.byKey(const ValueKey('message-action-edit')), findsNothing);
      expect(controller.text, '@Ash ');
      expect(controller.mentions.single.userId, 'bob');
      await tester.enterText(composer, '@');
      await _settle(tester);
      await tester.tap(find.text('Ash').last);
      await _settle(tester);
      field.focusNode!.unfocus();
      await _settle(tester);
      await tester.longPress(find.text('Привіт'));
      await _settle(tester);
      await tester.tap(find.byKey(const ValueKey('message-action-edit')));
      await _settle(tester);
      expect(controller.text, '@Ash hello');
      expect(controller.mentions.single.userId, 'ash');
      expect(controller.mentions.single.start, 0);
      expect(controller.selection.baseOffset, controller.text.length);
      expect(field.focusNode!.hasFocus, isTrue);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 20));
    },
  );

  testWidgets('BLA17 Edit remains distinct from composer draft tap', (
    tester,
  ) async {
    final service = _PrimaryKnownLanguageChatService(
      messageText: 'Authored original',
      messageIsOutgoing: true,
      messageSentAt: DateTime.now(),
    );
    final container = _containerForHeader(service);
    addTearDown(container.dispose);
    await tester.pumpWidget(_host(container));
    await _settle(tester);
    final composer = find.byKey(const ValueKey('composer-message-text-field'));
    await tester.enterText(composer, 'Unsent draft');
    tester.widget<TextField>(composer).focusNode!.unfocus();
    await _settle(tester);
    await tester.longPress(find.text('Привіт'));
    await _settle(tester);
    await tester.tap(find.byKey(const ValueKey('message-action-edit')));
    await _settle(tester);
    final field = tester.widget<TextField>(composer);
    expect(find.byKey(const ValueKey('message-action-edit')), findsNothing);
    expect(container.read(editingProvider('chat-1'))?.id, 'msg-1');
    expect(field.controller!.text, 'Authored original');
    expect(field.controller!.selection.isCollapsed, isTrue);
    expect(
      field.controller!.selection.baseOffset,
      field.controller!.text.length,
    );
    expect(field.focusNode!.hasFocus, isTrue);
    expect(tester.testTextInput.isVisible, isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 20));
  });

  testWidgets(
    'swipe reply opens keyboard; Back cancels reply then opens Chats',
    (tester) async {
      final service = _PrimaryKnownLanguageChatService(
        messageText: 'Reply to me',
      );
      final container = _containerForHeader(service);
      addTearDown(container.dispose);
      final router = GoRouter(
        initialLocation: '/chat/chat-1',
        routes: [
          GoRoute(
            path: '/chats',
            builder: (_, _) => const Scaffold(body: Text('Chats home')),
          ),
          GoRoute(
            path: '/chat/:id',
            builder: (_, _) => const ChatScreen(chatId: 'chat-1'),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp.router(
            routerConfig: router,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
          ),
        ),
      );
      await _settle(tester);
      await tester.drag(find.text('Привіт'), const Offset(160, 0));
      await _settle(tester);
      expect(container.read(replyingToProvider('chat-1')), isNotNull);
      expect(tester.testTextInput.isVisible, isTrue);
      await tester.binding.handlePopRoute();
      await _settle(tester);
      expect(container.read(replyingToProvider('chat-1')), isNull);
      expect(find.byType(ChatScreen), findsOneWidget);
      await tester.binding.handlePopRoute();
      await _settle(tester);
      expect(find.text('Chats home'), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 20));
    },
  );

  testWidgets(
    'emoji panel preserves draft and reply; Back closes panel first',
    (tester) async {
      final service = _PrimaryKnownLanguageChatService(
        messageText: 'Reply to me',
      );
      final container = _containerForHeader(service);
      addTearDown(container.dispose);
      await tester.pumpWidget(_host(container, locale: const Locale('de')));
      await _settle(tester);
      final field = find.byKey(const ValueKey('composer-message-text-field'));
      await tester.enterText(field, 'Hello world');
      final controller = tester.widget<TextField>(field).controller!;
      controller.selection = const TextSelection(
        baseOffset: 6,
        extentOffset: 11,
      );
      await tester.tap(find.byKey(const ValueKey('composer-emoji-toggle')));
      await _settle(tester);
      expect(
        find.byKey(const ValueKey('composer-emoji-panel')),
        findsOneWidget,
      );
      final picker = tester.widget<EmojiPicker>(find.byType(EmojiPicker));
      expect(picker.config.locale.languageCode, 'de');
      picker.onEmojiSelected!(null, const Emoji('👩🏽‍💻', 'coder'));
      await tester.pump();
      expect(controller.text, 'Hello 👩🏽‍💻');
      expect(
        find.byKey(const ValueKey('composer-emoji-panel')),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('composer-emoji-toggle')));
      await _settle(tester);
      // With no platform IME in this harness, artwork stays during handoff.
      expect(find.byType(EmojiPicker), findsOneWidget);
      await tester.pump(const Duration(seconds: 2));
      expect(find.byType(EmojiPicker), findsNothing);
      expect(tester.testTextInput.isVisible, isTrue);
      expect(controller.text, 'Hello 👩🏽‍💻');
      await tester.tap(find.byKey(const ValueKey('composer-emoji-toggle')));
      await _settle(tester);
      await tester.tap(field);
      await _settle(tester);
      // With no platform IME in this harness, artwork stays during handoff.
      expect(find.byType(EmojiPicker), findsOneWidget);
      await tester.pump(const Duration(seconds: 2));
      expect(find.byType(EmojiPicker), findsNothing);
      expect(tester.testTextInput.isVisible, isTrue);
      expect(tester.widget<TextField>(field).focusNode!.hasFocus, isTrue);
      container
          .read(replyingToProvider('chat-1').notifier)
          .set(service.message);
      await _settle(tester);
      await tester.tap(find.byKey(const ValueKey('composer-emoji-toggle')));
      await _settle(tester);
      await tester.binding.handlePopRoute();
      await _settle(tester);
      expect(find.byType(EmojiPicker), findsNothing);
      expect(container.read(replyingToProvider('chat-1')), isNotNull);
      expect(find.byType(ChatScreen), findsOneWidget);
      expect(controller.text, 'Hello 👩🏽‍💻');
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 20));
    },
  );

  testWidgets('emoji and IME keep identical composer height through handoff', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(430, 900);
    tester.view.viewPadding = const FakeViewPadding(bottom: 24);
    tester.view.viewInsets = const FakeViewPadding(bottom: 320);
    addTearDown(tester.view.reset);
    final service = _PrimaryKnownLanguageChatService(messageText: 'Hello');
    final container = _containerForHeader(service);
    addTearDown(container.dispose);
    await tester.pumpWidget(_host(container));
    await _settle(tester);
    final field = find.byKey(const ValueKey('composer-message-container'));
    final toggle = find.byKey(const ValueKey('composer-emoji-toggle'));
    final keyboardY = tester.getTopLeft(field).dy;
    await tester.tap(toggle);
    await _settle(tester);
    expect(tester.getTopLeft(field).dy, keyboardY);
    tester.view.viewInsets = const FakeViewPadding();
    tester.view.padding = const FakeViewPadding(bottom: 24);
    await _settle(tester);
    expect(tester.getTopLeft(field).dy, keyboardY);
    expect(
      tester.getSize(find.byKey(const ValueKey('composer-emoji-panel'))).height,
      296,
    );
    await tester.tap(toggle);
    await tester.pump();
    expect(tester.getTopLeft(field).dy, keyboardY);
    tester.view.viewInsets = const FakeViewPadding(bottom: 320);
    tester.view.padding = const FakeViewPadding();
    await _settle(tester);
    expect(tester.getTopLeft(field).dy, keyboardY);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 20));
  });

  test('avatar colors use only the refreshed palette', () {
    expect(BlabColors.avatarPalette, const [
      Color(0xFF46281C),
      Color(0xFF917869),
      Color(0xFFBC6C4E),
      Color(0xFF788C73),
      Color(0xFFAF787D),
      Color(0xFF5F3C4B),
    ]);
  });
}

// Replays retained live-provider word help through the real chat screen.
Future<void> runContextualWordHelpJourney(
  WidgetTester tester,
  Map<String, dynamic> fixture, {
  Future<void> Function(String)? capture,
}) async {
  SharedPreferences.setMockInitialValues({});
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  final results = fixture['result'] as Map<String, dynamic>;
  for (final key in ['v0', 'v1']) {
    final primary = key == 'v0' ? 'uk' : 'de';
    final raw = results[key] as Map<String, dynamic>;
    final text = raw['translation'] as String;
    final tokens = (raw['tokens'] as List).map((value) {
      final token = value as Map<String, dynamic>;
      return MessageToken(
        text: token['text'] as String,
        gloss: token['gloss'] as String?,
        romanization: token['roman'] as String?,
        isContent: token['isContent'] as bool,
      );
    }).toList();
    final container = _containerForHeader(
      _PrimaryKnownLanguageChatService(
        pending: true,
        chatMode: 'practice',
        learningLanguageCode: 'en',
        messageText: text,
        messageIsOutgoing: key == 'v0',
      ),
      primaryKnownLanguage: primary,
      knownLanguages: [primary],
      isOnline: true,
    );
    await tester.pumpWidget(
      _host(
        container,
        locale: key == 'v0' ? const Locale('en') : const Locale('uk'),
        theme: blabTheme,
      ),
    );
    await _settle(tester);
    container
        .read(messageTranslationsProvider('chat-1').notifier)
        .hydrateFromDb(
          {
            'msg-1': MessageTranslation(
              translation: text,
              interfaceText: raw['interfaceText'] as String,
              interfaceLang: primary,
              sourceLang: 'en',
              tokens: tokens,
              mode: LearningAidMode.none,
            ),
          },
          'en',
          primary,
          replaceExisting: true,
        );
    final resolved = container
        .read(messageTranslationsProvider('chat-1'))[translationEntryKey(
          'msg-1',
          'en',
          primary,
        )]!
        .value!;
    await tester.pump(const Duration(seconds: 2));
    for (final word in key == 'v0' ? ['the', 'of', 'message'] : ['message']) {
      await tester.longPress(find.text(word).first);
      await _settle(tester);
      final expected = tokens
          .firstWhere((t) => t.text.replaceAll('.', '') == word)
          .gloss!;
      expect(find.byKey(const ValueKey('word-popup-card')), findsNothing);
      expect(
        find.byKey(const ValueKey('message-action-reply')),
        findsOneWidget,
      );
      expect(resolved.interfaceLang, primary);
      expect(
        resolved.tokens
            .firstWhere((t) => t.text.replaceAll('.', '') == word)
            .gloss,
        expected,
      );
      if (word != 'message') expect(expected, isNot('повідомлення'));
      if (capture != null) await capture('$primary-$word');
      await tester.tapAt(const Offset(8, 180));
      await _settle(tester);
    }
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
    await tester.pump(const Duration(seconds: 20));
  }
}

class _LifecycleService extends _PrimaryKnownLanguageChatService {
  _LifecycleService({this.restoreDuringDelete = false})
    : super(partnerName: 'Bob', messageText: 'See you tomorrow!');
  final bool restoreDuringDelete;
  bool left = false;
  bool hidden = false;
  int leaveCalls = 0;
  int deleteCalls = 0;
  @override
  Future<List<Map<String, dynamic>>> fetchChatList() async {
    final rows = await super.fetchChatList();
    if (hidden) return [];
    return rows
        .map(
          (row) => {
            ...row,
            if (left)
              'left_at': DateTime.utc(2026, 10, 16, 15).toIso8601String(),
          },
        )
        .toList();
  }

  @override
  Future<void> leaveChat(String chatId) async {
    leaveCalls++;
    left = true;
  }

  @override
  Future<void> deleteChat(String chatId) async {
    deleteCalls++;
    hidden = !restoreDuringDelete;
  }
}

// Actual production widgets; synthetic service responses. Database tests separately
// prove lifecycle/RLS. This journey is also run on Android and iOS for UI review.
Future<void> runChatLifecycleJourney(
  WidgetTester tester, {
  Future<void> Function(String)? capture,
  bool restoreDuringDelete = false,
}) async {
  SharedPreferences.setMockInitialValues({});
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  final service = _LifecycleService(restoreDuringDelete: restoreDuringDelete);
  final container = _containerForHeader(service);
  await tester.pumpWidget(_host(container, theme: blabTheme));
  await _settle(tester);
  await tester.tap(find.text('Bob').first);
  await _settle(tester);
  final leaveAction = find.byKey(const ValueKey('partner-leave-action'));
  await tester.ensureVisible(leaveAction);
  await _settle(tester);
  expect(leaveAction, findsOneWidget);
  if (capture != null) await capture('01-safety-leave');
  await tester.tap(leaveAction);
  await _settle(tester);
  expect(find.text('Leave chat?'), findsOneWidget);
  if (capture != null) await capture('02-leave-confirmation');
  await tester.tap(find.text('Cancel'));
  await _settle(tester);
  expect(service.leaveCalls, 0);
  await tester.tap(leaveAction);
  await _settle(tester);
  await tester.tap(find.widgetWithText(TextButton, 'Leave chat').last);
  await _settle(tester);
  expect(service.leaveCalls, 1);
  expect(find.byKey(const ValueKey('left-chat-bar')), findsOneWidget);
  expect(find.byType(MessageInteractionTarget), findsWidgets);
  if (capture != null) await capture('03-left-chat-history');
  // A receiver gets the same server-backed terminal state.
  await tester.pumpWidget(const SizedBox.shrink());
  await _settle(tester);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: blabTheme,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const ChatsScreen(),
      ),
    ),
  );
  await _settle(tester);
  expect(find.text('Left chat'), findsOneWidget);
  if (capture != null) await capture('04-chats-left-state');
  service.left = false;
  await container.read(chatListProvider.notifier).refresh();
  await _settle(tester);
  if (capture != null) await capture('04b-active-chat-before-delete');
  final row = find.byKey(const ValueKey('delete-chat-chat-1'));
  await tester.drag(row, const Offset(-360, 0));
  await _settle(tester);
  expect(find.text('Delete chat?'), findsOneWidget);
  if (capture != null) await capture('05-delete-confirmation');
  await tester.tap(find.text('Cancel'));
  await _settle(tester);
  expect(service.deleteCalls, 0);
  expect(row, findsOneWidget);
  await tester.drag(row, const Offset(-360, 0));
  await _settle(tester);
  await tester.tap(find.widgetWithText(TextButton, 'Delete chat').last);
  await _settle(tester);
  expect(service.deleteCalls, 1);
  expect(row, restoreDuringDelete ? findsOneWidget : findsNothing);
  expect(tester.takeException(), isNull);
  if (capture != null) await capture('06-deleted-chat');
  await tester.pumpWidget(const SizedBox.shrink());
  container.dispose();
  await tester.pump(const Duration(seconds: 20));
}

class _HeartChatService extends _PrimaryKnownLanguageChatService {
  _HeartChatService({required bool outgoing, required String mode})
    : super(messageIsOutgoing: outgoing, chatMode: mode, messageText: 'Hallo');
  @override
  Future<CachedMessageTranslation?> fetchCachedTranslation({
    required String messageId,
    required String targetLang,
    required String interfaceLang,
  }) async {
    if (targetLang == 'de' && interfaceLang == 'uk') {
      return (
        text: 'Hallo',
        interfaceText: 'Привіт',
        interfaceLang: 'uk',
        sourceLang: 'de',
        mode: 'translation',
        explanation: null,
        confidence: null,
        tokens: <Map<String, dynamic>>[],
      );
    }
    return super.fetchCachedTranslation(
      messageId: messageId,
      targetLang: targetLang,
      interfaceLang: interfaceLang,
    );
  }

  final reactionRows = <Map<String, dynamic>>[
    {
      'message_id': 'msg-1',
      'user_id': 'bob',
      'emoji': '❤️',
      'created_at': '2026-10-20T10:00:00Z',
    },
  ];
  @override
  Future<List<Map<String, dynamic>>> fetchMessageReactions(
    String chatId,
  ) async => List.of(reactionRows);
  @override
  Stream<MessageReactionChange> watchMessageReactionChanges(String chatId) =>
      const Stream.empty();
  @override
  Future<void> upsertMessageReaction({
    required String chatId,
    required String messageId,
    required String emoji,
  }) async {
    reactionRows.removeWhere(
      (r) => r['message_id'] == messageId && r['user_id'] == 'alice',
    );
    reactionRows.add({
      'message_id': messageId,
      'user_id': 'alice',
      'emoji': emoji,
      'created_at': DateTime.now().toUtc().toIso8601String(),
    });
  }

  @override
  Future<void> deleteMessageReaction({required String messageId}) async {
    reactionRows.removeWhere(
      (r) => r['message_id'] == messageId && r['user_id'] == 'alice',
    );
  }
}

Future<void> runDoubleTapHeartJourney(
  WidgetTester tester, {
  Future<void> Function(String)? capture,
}) async {
  SharedPreferences.setMockInitialValues({});
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  for (final mode in ['normal', 'practice']) {
    for (final outgoing in [false, true]) {
      final service = _HeartChatService(outgoing: outgoing, mode: mode);
      final container = _containerForHeader(service);
      await tester.pumpWidget(_host(container, theme: blabTheme));
      await _settle(tester);
      await tester.runAsync(
        () async => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await _settle(tester);
      final target = find.byType(MessageInteractionTarget).first;
      final suffix = '$mode-${outgoing ? 'outgoing' : 'incoming'}';
      Future<void> doubleTap() async {
        await tester.tap(target);
        await tester.pump(const Duration(milliseconds: 70));
        await tester.tap(target);
        await _settle(tester);
      }

      await doubleTap();
      var hearts = container
          .read(messageReactionsProvider('chat-1'))
          .value!['msg-1']!;
      expect(hearts.single.emoji, '❤️');
      expect(hearts.single.count, 2);
      expect(hearts.single.reactedByMe, isTrue);
      if (capture != null) await capture('01-heart-added-$suffix');
      await doubleTap();
      hearts = container
          .read(messageReactionsProvider('chat-1'))
          .value!['msg-1']!;
      expect(hearts.single.count, 1);
      expect(hearts.single.reactedByMe, isFalse);
      expect(service.reactionRows.single['user_id'], 'bob');
      if (capture != null) await capture('02-own-heart-removed-$suffix');
      await container
          .read(messageReactionsProvider('chat-1').notifier)
          .react(messageId: 'msg-1', emoji: '😂');
      await _settle(tester);
      final mixed = container
          .read(messageReactionsProvider('chat-1'))
          .value!['msg-1']!;
      expect(
        mixed.map((reaction) => reaction.emoji),
        containsAll(['❤️', '😂']),
      );
      expect(find.text('2'), findsOneWidget);
      final pillRect = tester.getRect(
        find.byKey(const ValueKey('message-reaction-pill')),
      );
      expect(pillRect.left, greaterThanOrEqualTo(0));
      expect(
        pillRect.right,
        lessThanOrEqualTo(
          tester.view.physicalSize.width / tester.view.devicePixelRatio,
        ),
      );
      if (capture != null) await capture('03-mixed-reactions-$suffix');
      await tester.longPress(target);
      await _settle(tester);
      expect(
        find.byKey(const ValueKey('message-action-reply')),
        findsOneWidget,
      );
      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
    }
  }
}

Future<void> runOfflineAccessJourney(
  WidgetTester tester, {
  Future<void> Function(String)? capture,
}) async {
  SharedPreferences.setMockInitialValues({});
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  var offline = false;
  var status = 'active';
  final container = _containerForHeader(
    _PrimaryKnownLanguageChatService(messageText: 'Hallo'),
    accessCheck: () async {
      if (offline) throw Exception('Injected offline access-check failure');
      return {'channel': 'test', 'status': status};
    },
  );
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: blabTheme,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const TestAccessGate(child: ChatScreen(chatId: 'chat-1')),
      ),
    ),
  );
  await _settle(tester);
  final field = find.byType(TextField).first;
  await tester.enterText(field, 'I will send this when I reconnect');
  FocusManager.instance.primaryFocus?.unfocus();
  await _settle(tester);
  offline = true;
  await tester.pump(const Duration(seconds: 15));
  await _settle(tester);
  expect(find.text('Couldn’t check test access'), findsNothing);
  expect(find.byType(ChatScreen), findsOneWidget);
  expect(
    tester.widget<TextField>(field).controller!.text,
    'I will send this when I reconnect',
  );
  if (capture != null) await capture('01-offline-chat-and-draft');
  tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
  tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  await _settle(tester);
  expect(
    tester.widget<TextField>(field).controller!.text,
    'I will send this when I reconnect',
  );
  offline = false;
  status = 'ended';
  await tester.pump(const Duration(seconds: 15));
  await _settle(tester);
  expect(find.text('This testing session has ended'), findsNothing);
  expect(find.byType(TextField), findsWidgets);
  expect(
    tester.widget<TextField>(field).controller!.text,
    'I will send this when I reconnect',
  );
  if (capture != null) await capture('02-ended-session-retains-chat');
  offline = true;
  tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
  tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  await _settle(tester);
  expect(find.text('This testing session has ended'), findsNothing);
  offline = false;
  status = 'active';
  await tester.pump(const Duration(seconds: 15));
  await _settle(tester);
  expect(
    tester.widget<TextField>(field).controller!.text,
    'I will send this when I reconnect',
  );
  if (capture != null) await capture('03-restored-with-draft');
  await tester.pumpWidget(const SizedBox.shrink());
  container.dispose();
}

class _PracticeEntryService extends _PrimaryKnownLanguageChatService {
  _PracticeEntryService()
    : super(
        needsPracticeLanguageSelection: true,
        messageText: 'Hello',
        learningLanguageCode: 'en',
      );
  String? savedLanguage;
  int attempts = 0;
  int claims = 0;
  @override
  Future<InviteMetadata?> getInvite(String token) async => InviteMetadata(
    token: token,
    inviterUserId: 'bob',
    inviterName: 'Bob',
    inviterLearningLanguage: 'en',
    expiresAt: DateTime(2099),
    status: 'valid',
  );
  @override
  Future<InviteClaimResult> claimInviteDetails({required String token}) async {
    claims++;
    return const InviteClaimResult(chatId: 'chat-1', isNewConnection: true);
  }

  @override
  Future<List<Map<String, dynamic>>> fetchChatList() async {
    final rows = await super.fetchChatList();
    rows.single['needs_practice_language_selection'] = savedLanguage == null;
    rows.single['my_learning'] = savedLanguage ?? 'en';
    return rows;
  }

  @override
  Future<String> initializeChatLanguage(String chatId) async {
    attempts++;
    return savedLanguage = 'de';
  }
}

class _PracticeEntryAuth implements SupabaseAuthService {
  @override
  User? currentUser;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// BLA-6: actual Chats → ChatScreen journey; service responses are controlled.
/// Persistence here is a service readback, not live database evidence.
Future<void> runPracticeEntryJourney(
  WidgetTester tester, {
  Future<void> Function(String)? capture,
  bool afterLogin = false,
  bool withPendingInvite = false,
}) async {
  SharedPreferences.setMockInitialValues({});
  if (withPendingInvite) {
    await savePendingInvite(AppChannel.isTest ? 'test-bla6' : 'bla6');
  }
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  final service = _PracticeEntryService();
  final auth = _PracticeEntryAuth();
  var loginCalls = 0;
  final container = _containerForHeader(
    service,
    knownLanguages: ['en'],
    primaryKnownLanguage: 'en',
    authService: afterLogin ? auth : null,
    emailAuth: (_) async {
      loginCalls++;
      auth.currentUser = User(
        id: 'alice',
        appMetadata: const {},
        userMetadata: const {},
        aud: 'authenticated',
        createdAt: '2026-01-01',
      );
    },
    isOnline: withPendingInvite,
    resolveDestination: () async => await loadPendingInvite() == null
        ? OnboardingDestination.chats
        : OnboardingDestination.pendingInvite,
  );
  if (afterLogin) container.read(openingAnimationGateProvider).claim();
  final router = GoRouter(
    routes: blabRouter.configuration.routes,
    initialLocation: afterLogin ? '/auth/login' : '/chats',
  );
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: blabTheme,
        routerConfig: router,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
      ),
    ),
  );
  await _settle(tester);
  if (afterLogin) {
    final emailEntry = find.text('Continue with email');
    await tester.ensureVisible(emailEntry);
    await tester.tap(emailEntry);
    await tester.pumpAndSettle();
    expect(router.routeInformationProvider.value.uri.path, '/auth/login/email');
    await tester.enterText(find.byType(TextField).at(0), 'qa@blab.test');
    await tester.enterText(find.byType(TextField).at(1), 'Blab-local-123!');
    final submit = find.text('Log in').last;
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();
    await _settle(tester);
    expect(loginCalls, 1);
    if (withPendingInvite) expect(service.claims, greaterThanOrEqualTo(1));
  }
  expect(find.byType(ChatsScreen), findsOneWidget);
  expect(find.text('I want to learn...'), findsNothing);
  if (capture != null) await capture('01-chats-no-language-prompt');
  await tester.tap(find.text('Bob'));
  await _settle(tester);
  expect(service.savedLanguage, 'de');
  expect(service.attempts, 1);
  expect(find.text('I want to learn...'), findsNothing);
  expect(find.byType(ChatScreen), findsOneWidget);
  await tester.pump(const Duration(seconds: 5));
  await _settle(tester);
  if (capture != null) await capture('04-confirmed-chat');
  await tester.binding.handlePopRoute();
  await _settle(tester);
  expect(find.byType(ChatsScreen), findsOneWidget);
  await container.read(chatListProvider.notifier).refresh();
  await tester.tap(find.text('Bob'));
  await _settle(tester);
  expect(find.byType(ChatScreen), findsOneWidget);
  expect(find.text('I want to learn...'), findsNothing);
  expect(service.attempts, 1);
  if (capture != null) await capture('05-reopened-no-repeat');
  await tester.pumpWidget(const SizedBox.shrink());
  router.dispose();
  container.dispose();
  await tester.pump();
}

class _Bla26ChatService extends _PrimaryKnownLanguageChatService {
  _Bla26ChatService(bool outgoing)
    : super(
        chatMode: 'practice',
        learningLanguageCode: 'de',
        messageIsOutgoing: outgoing,
        languagesMatchedAtSend: true,
        messageText: 'Yesterday I go to the park.',
        partnerName: 'Bob',
      );
  @override
  Future<CachedMessageTranslation?> fetchCachedTranslation({
    required String messageId,
    required String targetLang,
    required String interfaceLang,
  }) async => (
    text: 'Gestern bin ich in den Park gegangen.',
    interfaceText: 'Yesterday I go to the park.',
    interfaceLang: interfaceLang,
    sourceLang: 'en',
    mode: 'correction',
    explanation: 'Stale source correction',
    confidence: 'high',
    tokens: <Map<String, dynamic>>[],
  );
}

Future<void> runBla26CorrectionJourney(
  WidgetTester tester, {
  Future<void> Function(String)? capture,
}) async {
  SharedPreferences.setMockInitialValues({});
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  for (final outgoing in [true, false]) {
    final service = _Bla26ChatService(outgoing);
    final container = _containerForHeader(
      service,
      primaryKnownLanguage: 'en',
      knownLanguages: ['en'],
    );
    await tester.pumpWidget(
      _host(container, theme: blabTheme, locale: const Locale('uk')),
    );
    await _settle(tester);
    await tester.runAsync(
      () async => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await _settle(tester);
    expect(find.byKey(const ValueKey('inline-correction')), findsNothing);
    final target = find.byType(MessageInteractionTarget).first;
    await tester.longPress(target);
    await _settle(tester);
    expect(find.text('Yesterday I go to the park.'), findsOneWidget);
    expect(find.byKey(const ValueKey('inline-correction')), findsNothing);
    expect(find.textContaining('Stale source correction'), findsNothing);
    if (capture != null) {
      await capture('bla26-${outgoing ? 'sender' : 'receiver'}');
    }
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
  }
}

class _Bla27LongChatService extends _PrimaryKnownLanguageChatService {
  _Bla27LongChatService({bool outgoing = false})
    : super(
        chatMode: 'practice',
        learningLanguageCode: 'de',
        messageIsOutgoing: outgoing,
        messageText: List.filled(
          12,
          'We walked through the park and talked about our plans for tomorrow.',
        ).join(' '),
      );
  @override
  Future<CachedMessageTranslation?> fetchCachedTranslation({
    required String messageId,
    required String targetLang,
    required String interfaceLang,
  }) async => (
    text: List.filled(
      8,
      'Wir gingen durch den Park und sprachen über unsere Pläne für morgen.',
    ).join(' '),
    interfaceText: message.originalText,
    interfaceLang: interfaceLang,
    sourceLang: 'en',
    mode: 'translation',
    explanation: null,
    confidence: null,
    tokens: <Map<String, dynamic>>[],
  );
}

Future<void> runBla27ReadingJourney(
  WidgetTester tester, {
  Future<void> Function(String)? capture,
}) async {
  SharedPreferences.setMockInitialValues({});
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  for (final outgoing in [false, true]) {
    final service = _Bla27LongChatService(outgoing: outgoing);
    final container = _containerForHeader(
      service,
      primaryKnownLanguage: 'en',
      knownLanguages: ['en'],
    );
    await tester.pumpWidget(
      _host(container, theme: blabTheme, locale: const Locale('uk')),
    );
    await _settle(tester);
    await tester.runAsync(
      () async => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await _settle(tester);
    final target = find.byType(MessageInteractionTarget).first;
    // Press a visible point, not the center of an off-screen long bubble.
    final rect = tester.getRect(target);
    final viewport = tester.getRect(find.byType(ChatTimeline));
    await tester.longPressAt(rect.intersect(viewport).center);
    await tester.pump(const Duration(milliseconds: 350));
    await _settle(tester);
    final row = find.byKey(const ValueKey('floating-reaction-row-msg-1'));
    expect(row, findsOneWidget);
    final readingViewport = tester.getRect(find.byType(ChatTimeline));
    expect(tester.getRect(row).top, greaterThanOrEqualTo(readingViewport.top));
    expect(
      tester.getRect(row).bottom,
      lessThanOrEqualTo(readingViewport.bottom),
    );
    final fixedRowRect = tester.getRect(row);
    expect(
      find.byKey(const ValueKey('message-comprehension-lane')),
      findsNothing,
    );
    if (capture != null) {
      await capture('bla27-${outgoing ? 'outgoing' : 'incoming'}-reading');
    }
    await tester.drag(find.byType(ChatTimeline), const Offset(0, 260));
    await _settle(tester);
    expect(row, findsOneWidget);
    expect(tester.getRect(row), fixedRowRect);
    expect(
      find.byKey(const ValueKey('message-comprehension-lane')),
      findsNothing,
    );
    expect(find.byKey(const ValueKey('message-action-reply')), findsOneWidget);
    if (capture != null) {
      await capture('bla27-${outgoing ? 'outgoing' : 'incoming'}-scrolled');
    }
    await tester.tap(find.byKey(const ValueKey('floating-reaction-more')));
    await _settle(tester);
    expect(find.byType(EmojiPicker), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
  }
}

Future<void> runMentionsJourney(
  WidgetTester tester, {
  Future<void> Function(String)? capture,
}) async {
  SharedPreferences.setMockInitialValues({});
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  for (final scenario in [
    const String.fromEnvironment('BLAB_MENTION_SCENE', defaultValue: 'picker'),
  ]) {
    final picker = scenario == 'picker';
    final service = _PrimaryKnownLanguageChatService(
      partnerName: 'Deutsch zusammen',
      chatMode: 'practice',
      groupAiStartedAt: DateTime.utc(2026, 10, 29),
      messageSentAt: DateTime.utc(2026, 10, 28, 9, 41),
      messageSenderId: scenario == 'sender' ? 'alice' : 'robert',
      messageSenderName: picker ? 'Nastia' : 'Robert',
      messageIsOutgoing: scenario == 'sender',
      messageText: picker
          ? 'Shall we practise tomorrow?'
          : '@Ash and @Nastia shall we practise at 6?',
      messageMentions: picker
          ? const []
          : [
              MessageMention(
                userId: scenario == 'recipient' ? 'alice' : 'ash',
                label: 'Ash',
                start: 0,
              ),
              const MessageMention(userId: 'nastia', label: 'Nastia', start: 9),
            ],
    );
    final container = _containerForHeader(
      service,
      primaryKnownLanguage: 'en',
      knownLanguages: ['en'],
      mentionMembers: [
        {'user_id': 'ash', 'display_name': 'Ash'},
        {'user_id': 'nastia', 'display_name': 'Nastia'},
      ],
    );
    await tester.pumpWidget(_host(container, theme: blabTheme));
    await _settle(tester);
    if (picker) {
      await tester.enterText(find.byType(TextField).last, '@');
      await _settle(tester);
      expect(find.text('Mention someone'), findsNothing);
      await capture?.call('01-mention-picker');
      await tester.tap(find.text('Ash').last);
      await _settle(tester);
      expect(
        tester.widget<TextField>(find.byType(TextField).last).controller!.text,
        '@Ash ',
      );
    } else {
      await capture?.call(
        scenario == 'sender' ? '02-sender-grey-tags' : '03-recipient-peach-tag',
      );
    }
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
  }
}

/// Standalone, synthetic-data host for real framebuffer capture (no test surface).
Widget mentionsPreview(String scene) {
  SharedPreferences.setMockInitialValues({});
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  final picker = scene == 'picker';
  final service = _PrimaryKnownLanguageChatService(
    partnerName: 'Deutsch zusammen',
    chatMode: scene.contains('normal') ? 'normal' : 'practice',
    groupAiStartedAt: DateTime.utc(2026, 10, 29),
    messageSentAt: DateTime.utc(2026, 10, 28, 9, 41),
    messageSenderId: scene.startsWith('sender') ? 'alice' : 'robert',
    messageSenderName: picker ? 'Nastia' : 'Robert',
    messageIsOutgoing: scene.startsWith('sender'),
    messageText: picker
        ? 'Shall we practise tomorrow?'
        : '@Ash and @Nastia shall we practise at 6?',
    messageMentions: picker
        ? const []
        : [
            MessageMention(
              userId: scene == 'recipient' ? 'alice' : 'ash',
              label: 'Ash',
              start: 0,
            ),
            const MessageMention(userId: 'nastia', label: 'Nastia', start: 9),
          ],
  );
  return _host(
    _containerForHeader(
      service,
      primaryKnownLanguage: 'en',
      knownLanguages: ['en'],
      mentionMembers: [
        {'user_id': 'ash', 'display_name': 'Ash'},
        {'user_id': 'nastia', 'display_name': 'Nastia'},
      ],
    ),
    theme: blabTheme,
  );
}

// BLA-31: identical viewer, messages and learning state across deletion.
class _Bla31AppearanceService extends _PrimaryKnownLanguageChatService {
  _Bla31AppearanceService({
    required String mode,
    required this.pendingResult,
    this.photoOutgoing = false,
  }) : super(
         chatMode: mode,
         pending: pendingResult,
         messageText: 'Your history stays here.',
         messageIsOutgoing: false,
         previousMessageText: 'My history stays here.',
         previousMessageIsOutgoing: true,
         previousMessageSentAt: DateTime.utc(2026, 8, 3, 11, 59),
       );
  @override
  Future<MessagePage> fetchMessagePage(
    String chatId, {
    int limit = 50,
    MessageCursor? before,
  }) async {
    final page = await super.fetchMessagePage(
      chatId,
      limit: limit,
      before: before,
    );
    return MessagePage(
      messages: [
        Message(
          id: 'photo-retained',
          chatId: 'chat-1',
          isOutgoing: photoOutgoing,
          originalText: '',
          translation: '',
          sentAt: DateTime.utc(2026, 8, 3, 11, 58),
          status: MessageStatus.delivered,
          type: MessageType.image,
          attachment: MessageAttachment(
            id: 'photo-attachment',
            messageId: 'photo-retained',
            chatId: 'chat-1',
            storageBucket: 'fixture',
            storagePath: 'retained.png',
            mimeType: 'image/png',
            byteSize: base64Decode(
              'iVBORw0KGgoAAAANSUhEUgAAAKAAAABkCAIAAACO1KzYAAABW0lEQVR4nO3RQU1DURQA0crBBg7eBnWIwAsisAGLLiEhbe/7/ZmcZARMci7r40vhLk8/0NYAxwMcD3A8wPEAxwMcD3A8wPEAxwMcD/Devj9ffnfkAOBd/Ul7PDPg+f6lPZIZ8HA36R5gDHiyO3R3GwMe627drcaAZ3pQd58x4JkAlxvR3WQMeCDA5QZ1dxgDfjTA8QDHAxwPcDzA8QD3O63uAjwS4H7n1F2ApwLc74S6C/BsZ9NdgMc7le4CvKPz6C7A+3o67TXAe3si7TXA8QDHAxwPcDzA8QDHAxwPcDzA8QDHAxwPcDzA8QDHAxwPcDzA8QDHAxwPcDzA8QDHAxwPcDzA8QDHAxzv8vr+pnCA4wGOBzge4HiA4wGOBzge4HiA4wGOBzge4HiA4wGOBzge4HiA4wGOBzge4HiA4wGOBzge4HiA4wGOBzge4HiA4wGOBzge4HiA4/0A/lOpXgXXno0AAAAASUVORK5CYII=',
            ).length,
            localBytes: base64Decode(
              'iVBORw0KGgoAAAANSUhEUgAAAKAAAABkCAIAAACO1KzYAAABW0lEQVR4nO3RQU1DURQA0crBBg7eBnWIwAsisAGLLiEhbe/7/ZmcZARMci7r40vhLk8/0NYAxwMcD3A8wPEAxwMcD3A8wPEAxwMcD/Devj9ffnfkAOBd/Ul7PDPg+f6lPZIZ8HA36R5gDHiyO3R3GwMe627drcaAZ3pQd58x4JkAlxvR3WQMeCDA5QZ1dxgDfjTA8QDHAxwPcDzA8QD3O63uAjwS4H7n1F2ApwLc74S6C/BsZ9NdgMc7le4CvKPz6C7A+3o67TXAe3si7TXA8QDHAxwPcDzA8QDHAxwPcDzA8QDHAxwPcDzA8QDHAxwPcDzA8QDHAxwPcDzA8QDHAxwPcDzA8QDHAxzv8vr+pnCA4wGOBzge4HiA4wGOBzge4HiA4wGOBzge4HiA4wGOBzge4HiA4wGOBzge4HiA4wGOBzge4HiA4wGOBzge4HiA4wGOBzge4HiA4/0A/lOpXgXXno0AAAAASUVORK5CYII=',
            ),
          ),
        ),
        ...page.messages,
      ],
      hasMore: false,
    );
  }

  final bool pendingResult;
  final bool photoOutgoing;
  bool deleted = false;
  @override
  Future<List<Map<String, dynamic>>> fetchChatList() async => [
    for (final row in await super.fetchChatList())
      {...row, 'partner_account_deleted': deleted},
  ];
  @override
  Future<CachedMessageTranslation?> fetchCachedTranslation({
    required String messageId,
    required String targetLang,
    required String interfaceLang,
  }) async => pendingResult
      ? null
      : (
          text: messageId == 'msg-1'
              ? 'Your history stays here.'
              : 'My history stays here.',
          interfaceText: messageId == 'msg-1'
              ? 'Your history stays here.'
              : 'My history stays here.',
          interfaceLang: interfaceLang,
          sourceLang: 'en',
          mode: 'translation',
          explanation: null,
          confidence: null,
          tokens: <Map<String, dynamic>>[],
        );
}

Future<void> runBla31AppearanceJourney(
  WidgetTester tester, {
  required String mode,
  bool pending = false,
  bool photoOutgoing = false,
  Future<void> Function(String)? capture,
}) async {
  SharedPreferences.setMockInitialValues({});
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  final service = _Bla31AppearanceService(
    mode: mode,
    pendingResult: pending,
    photoOutgoing: photoOutgoing,
  );
  final container = _containerForHeader(
    service,
    primaryKnownLanguage: 'en',
    knownLanguages: ['en'],
    translate: (_) async => throw const MessageTranslationPending(),
  );
  await tester.pumpWidget(_host(container, theme: blabTheme));
  await _settle(tester);
  await tester.pump(const Duration(seconds: 4));
  await _settle(tester);
  Map<String, Object?> appearance(String id) {
    final bubble = find.byKey(ValueKey('bubble-content-$id'));
    expect(bubble, findsOneWidget);
    final text = tester
        .widgetList<RichText>(
          find.descendant(of: bubble, matching: find.byType(RichText)),
        )
        .toList();
    expect(text, isNotEmpty);
    final expectedInk = mode == 'practice' && pending
        ? BlabColors.bubbleInk.withValues(alpha: 0.48)
        : BlabColors.bubbleInk;
    expect(
      text.any((t) => t.text.style?.color == expectedInk) ||
          tester
              .widgetList<MessageText>(
                find.descendant(of: bubble, matching: find.byType(MessageText)),
              )
              .any((t) => t.style.color == expectedInk),
      isTrue,
      reason:
          'Practice pending ink is a learning state, not a deleted-account state',
    );
    return {
      'text': [for (final t in text) (t.text.toPlainText(), t.text.style)],
      'decoration': [
        for (final c in tester.widgetList<Container>(
          find.descendant(of: bubble, matching: find.byType(Container)),
        ))
          c.decoration,
      ],
      'opacity': [
        for (final o in tester.widgetList<Opacity>(
          find.descendant(of: bubble, matching: find.byType(Opacity)),
        ))
          o.opacity,
      ],
      'size': tester.getSize(bubble),
    };
  }

  final beforeIncoming = appearance('msg-1');
  final beforeOutgoing = appearance('msg-0');
  expect(find.byType(TextField), findsOneWidget);
  final label = pending ? 'pending' : 'ready';
  if (capture != null) await capture('$mode-$label-before');
  service.deleted = true;
  await container.read(chatListProvider.notifier).refresh();
  await _settle(tester);
  expect(find.text('Deleted account'), findsWidgets);
  expect(
    find.text(
      'This account has been deleted. You can no longer send messages.',
    ),
    findsOneWidget,
  );
  expect(find.byType(TextField), findsNothing);
  expect(
    appearance('msg-1'),
    beforeIncoming,
    reason: 'incoming history must not dim after deletion',
  );
  expect(
    appearance('msg-0'),
    beforeOutgoing,
    reason: 'outgoing history must not dim after deletion',
  );
  if (capture != null) await capture('$mode-$label-after');
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
  container.dispose();
}
