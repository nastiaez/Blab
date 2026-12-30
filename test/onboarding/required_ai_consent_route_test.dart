import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:blab/app/router.dart';
import 'package:blab/app/theme.dart';
import 'package:blab/features/chats/chats_screen.dart';
import 'package:blab/features/groups/pending_group_invitations.dart';
import 'package:blab/features/onboarding/auth/auth_method_screen.dart';
import 'package:blab/features/onboarding/auth/email_auth_screen.dart';
import 'package:blab/features/onboarding/state/language_draft.dart';
import 'package:blab/features/onboarding/state/onboarding_rollout_state.dart';
import 'package:blab/features/profile/delete_account_screen.dart';
import 'package:blab/features/profile/privacy_screen.dart';
import 'package:blab/l10n/l10n.dart';
import 'package:blab/shared/data/legal_links.dart';
import 'package:blab/shared/data/signup_ai_consent.dart';
import 'package:blab/shared/models/onboarding_stage.dart';
import 'package:blab/shared/services/profile_service.dart';
import 'package:blab/shared/services/supabase_auth_service.dart';
import 'package:blab/shared/state/auth_state.dart';
import 'package:blab/shared/state/chat_ai_consent.dart';
import 'package:blab/shared/state/chat_list_state.dart';
import 'package:blab/shared/state/connectivity_state.dart';
import 'package:blab/shared/state/interface_language.dart';
import 'package:blab/shared/state/profile_state.dart';
import 'package:blab/shared/state/signup_ai_notice_consent.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const _id = 'agreement-test-account';
const _capture = Key('review-capture');
const _withdraw = Key('withdraw-ai-agreement');
const _checkbox = Key('onboarding-ai-consent');
const _caption =
    'Takes you to Delete account. Deleting your account stops future AI sharing.';

class _OfflineClient implements SupabaseClient {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw StateError('Offline');
}

class _Auth extends SupabaseAuthService {
  _Auth({this.signedIn = true}) : super(_OfflineClient());
  final bool signedIn;
  int deleteCalls = 0;

  @override
  bool get hasPasswordIdentity => false;

  @override
  Session? get currentSession => !signedIn
      ? null
      : Session(
          accessToken: 'offline-fixture',
          tokenType: 'bearer',
          user: User(
            id: _id,
            appMetadata: {},
            userMetadata: {},
            aud: 'authenticated',
            createdAt: '2026-01-01',
          ),
        );

  @override
  User? get currentUser => currentSession?.user;

  @override
  Stream<AuthState> get onAuthStateChange => const Stream.empty();

  @override
  Future<void> deleteAccount({
    String? password,
    required Future<void> Function(String) clearLocalData,
  }) async {
    deleteCalls++;
  }
}

Map<String, Object?> _rpc(Object? version) => {
  'practice': true,
  'translation': true,
  'notice_version': version,
};

class _Consent implements ChatAiConsentService, SignupAiNoticeService {
  _Consent(this.response);
  Map<String, Object?> response;
  bool rejectWrite = false;
  bool omitReceipt = false;
  final writes = <(String, int, bool)>[];

  @override
  Future<ChatAiConsent> read(String userId) async =>
      ChatAiConsent.fromRpc(response);

  @override
  Future<ChatAiConsent> setPractice(String userId, bool allowed) async =>
      throw StateError('No Practice writes in this test');

  @override
  Future<void> accept(
    String userId, {
    required int noticeVersion,
    required bool includeTranslation,
  }) async {
    writes.add((userId, noticeVersion, includeTranslation));
    if (rejectWrite) throw StateError('Injected write failure');
    if (!omitReceipt) response = _rpc(noticeVersion);
  }
}

List<String> _recordExternalUrls(WidgetTester tester) {
  const channel = MethodChannel('plugins.flutter.io/url_launcher');
  final messenger = tester.binding.defaultBinaryMessenger;
  final urls = <String>[];
  messenger.setMockMethodCallHandler(channel, (call) async {
    if (call.method == 'launch') urls.add(call.arguments['url'] as String);
    return true;
  });
  addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  return urls;
}

Future<GoRouter> _mount(
  WidgetTester tester,
  _Consent consent, {
  String path = '/chats',
  bool? privacyOverride,
  _Auth? auth,
  bool capture = false,
}) async {
  final account = auth ?? _Auth();
  final router = privacyOverride == null
      ? createBlabRouterForTest(() => account.currentSession)
      : GoRouter(
          routes: [
            GoRoute(
              path: '/',
              builder: (_, _) =>
                  PrivacyScreen(aiConsentRequired: privacyOverride),
            ),
          ],
        );
  addTearDown(router.dispose);
  if (privacyOverride == null) router.go(path);
  tester.view.physicalSize = const Size(393, 852);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authSessionProvider.overrideWith(
          (_) => Stream.value(account.currentSession),
        ),
        supabaseAuthServiceProvider.overrideWithValue(account),
        supabaseClientProvider.overrideWithValue(_OfflineClient()),
        currentUserIdProvider.overrideWithValue(account.currentUser?.id),
        chatAiConsentServiceProvider.overrideWithValue(consent),
        signupAiNoticeServiceProvider.overrideWithValue(consent),
        onboardingRefreshEnabledProvider.overrideWith((_) async => true),
        currentProfileProvider.overrideWith(
          (_) async => UserProfile(
            displayName: 'Fixture',
            onboardingVersion: currentOnboardingVersion,
            onboardingStage: OnboardingStage.complete,
          ),
        ),
        fetchInterfaceLanguageProvider.overrideWithValue(() async => 'en'),
        updateInterfaceLanguageProvider.overrideWithValue(
          (language) async => language,
        ),
        onlineProvider.overrideWith((_) => Stream.value(true)),
        visibleChatListProvider(_id).overrideWithValue(const AsyncData([])),
        pendingGroupInvitationsProvider(_id).overrideWith((_) async => []),
      ],
      child: RepaintBoundary(
        key: _capture,
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: router,
          theme: capture
              ? blabTheme.copyWith(
                  textTheme: blabTheme.textTheme.apply(
                    fontFamily: 'ReviewRoboto',
                  ),
                )
              : blabTheme,
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('all catalogs have the same message keys', () {
    Set<String> keys(String locale) =>
        (jsonDecode(File('lib/l10n/app_$locale.arb').readAsStringSync())
                as Map<String, dynamic>)
            .keys
            .where((key) => !key.startsWith('@'))
            .toSet();
    final english = keys('en');
    for (final locale in ['de', 'es', 'uk']) {
      expect(keys(locale), english, reason: locale);
    }
  });

  for (final (label, response) in <(String, Map<String, Object?>)>[
    (
      'no agreement',
      {'practice': false, 'translation': false, 'notice_version': null},
    ),
    ('version 1', _rpc(1)),
    ('version 2', _rpc(2)),
    ('version 4', _rpc(4)),
    ('string version', _rpc('3')),
    ('fractional number type', _rpc(3.0)),
    ('missing version', {'practice': true, 'translation': true}),
  ]) {
    testWidgets('$label is refused chat access', (tester) async {
      final consent = _Consent(response);
      final router = await _mount(tester, consent);
      expect(
        router.routeInformationProvider.value.uri.path,
        kRequiredAiPermissionLocation,
      );
      expect(find.byType(ChatsScreen), findsNothing);
      expect(find.byType(AuthMethodScreen), findsOneWidget);
      expect(find.byKey(_checkbox), findsOneWidget);
      expect(find.text('Continue with Google'), findsNothing);
      expect(find.text('Delete account'), findsOneWidget);
      expect(consent.writes, isEmpty);
    });
  }

  testWidgets('version 3 enables chat without prompting', (tester) async {
    final router = await _mount(tester, _Consent(_rpc(3)));
    expect(router.routeInformationProvider.value.uri.path, '/chats');
    expect(find.byType(ChatsScreen), findsOneWidget);
    expect(find.byKey(_checkbox), findsNothing);
  });

  testWidgets(
    'required permission stays closed until a bound write and receipt succeed',
    (tester) async {
      final consent = _Consent(_rpc(2))..rejectWrite = true;
      await _mount(tester, consent);
      Future<void> proceed() async {
        await tester.tap(find.widgetWithText(FilledButton, 'Continue'));
        await tester.pumpAndSettle();
      }

      await proceed();
      expect(consent.writes, isEmpty);
      expect(
        find.text(
          'Please agree to AI translation and corrections to continue.',
        ),
        findsOneWidget,
      );

      await tester.tap(find.byKey(_checkbox));
      await tester.pumpAndSettle();
      await proceed();
      expect(consent.writes, [(_id, 3, true)]);
      expect(find.byType(ChatsScreen), findsNothing);
      expect(find.byKey(_checkbox), findsOneWidget);

      consent.rejectWrite = false;
      consent.omitReceipt = true;
      await proceed();
      expect(find.byType(ChatsScreen), findsNothing);
      expect(find.byKey(_checkbox), findsOneWidget);

      consent.omitReceipt = false;
      await proceed();
      expect(consent.writes, List.filled(3, (_id, 3, true)));
      expect(find.byType(ChatsScreen), findsOneWidget);
      expect(find.byKey(_checkbox), findsNothing);
    },
  );

  testWidgets('pre-agreement account can open the public deletion page', (
    tester,
  ) async {
    final urls = _recordExternalUrls(tester);
    await _mount(tester, _Consent(_rpc(2)));
    await tester.tap(find.text('Delete account'));
    await tester.pumpAndSettle();
    expect(urls, [kDeleteAccountUrl]);
    expect(find.byType(ChatsScreen), findsNothing);
  });

  testWidgets('signup AI details opens the AI section of the policy', (
    tester,
  ) async {
    await LanguageDraftStore().saveGuest(
      const LanguageDraft(learning: 'de', understood: 'en'),
    );
    final urls = _recordExternalUrls(tester);
    await _mount(
      tester,
      _Consent(_rpc(null)),
      auth: _Auth(signedIn: false),
      path: '/auth/signup',
    );
    final text = find.textContaining(
      'how Blab handles your data',
      findRichText: true,
    );
    final rendered = tester.renderObject<RenderParagraph>(text);
    final fullText = rendered.text.toPlainText();
    final start = fullText.indexOf('how Blab handles your data');
    final link = rendered
        .getBoxesForSelection(
          TextSelection(baseOffset: start, extentOffset: start + 3),
        )
        .first;
    await tester.tapAt(rendered.localToGlobal(link.toRect().center));
    await tester.pumpAndSettle();
    expect(urls, ['$kPrivacyPolicyUrl#ai-processing']);
  });

  testWidgets('direct email signup cannot bypass the checkbox', (tester) async {
    await LanguageDraftStore().saveGuest(
      const LanguageDraft(learning: 'de', understood: 'en'),
    );
    final router = await _mount(
      tester,
      _Consent(_rpc(null)),
      auth: _Auth(signedIn: false),
      path: '/auth/signup/email',
    );
    expect(router.routeInformationProvider.value.uri.path, '/auth/signup');
    expect(find.byType(EmailAuthScreen), findsNothing);
    await tester.tap(find.byKey(_checkbox));
    await tester.tap(find.text('Continue with email'));
    await tester.pumpAndSettle();
    expect(find.byType(EmailAuthScreen), findsOneWidget);
  });

  testWidgets('launch Privacy row opens the existing delete confirmation', (
    tester,
  ) async {
    final auth = _Auth();
    final folder = Platform.environment['REVIEW_CAPTURE_DIR'];
    final oldShadows = debugDisableShadows;
    if (folder != null) {
      debugDisableShadows = false;
      await tester.runAsync(() async {
        await (FontLoader('ReviewRoboto')..addFont(
              rootBundle.load('assets/fonts/deep_dive/Roboto-Variable.ttf'),
            ))
            .load();
        final icons = Platform.environment['REVIEW_MATERIAL_ICONS'];
        if (icons != null) {
          await (FontLoader('MaterialIcons')
                ..addFont(File(icons).readAsBytes().then(ByteData.sublistView)))
              .load();
        }
      });
    }
    try {
      final router = await _mount(
        tester,
        _Consent(_rpc(3)),
        auth: auth,
        path: '/profile/privacy',
        capture: folder != null,
      );
      expect(find.byType(PrivacyScreen), findsOneWidget);
      expect(find.byKey(_withdraw), findsOneWidget);
      expect(find.text('Withdraw AI agreement'), findsOneWidget);
      expect(find.text(_caption), findsOneWidget);
      expect(find.text('AI for Practice Mode'), findsNothing);
      if (folder != null) {
        await tester.runAsync(() async {
          final render = tester.renderObject<RenderRepaintBoundary>(
            find.byKey(_capture),
          );
          final image = await render.toImage(pixelRatio: 2);
          try {
            final bytes = (await image.toByteData(
              format: ui.ImageByteFormat.png,
            ))!;
            await File(
              '$folder/privacy-withdraw-ai-agreement-rendered.png',
            ).writeAsBytes(bytes.buffer.asUint8List());
          } finally {
            image.dispose();
          }
        });
      }

      await tester.tap(find.byKey(_withdraw));
      await tester.pumpAndSettle();
      expect(
        router.routerDelegate.currentConfiguration.last.matchedLocation,
        '/profile/delete-account',
      );
      expect(find.byType(DeleteAccountScreen), findsOneWidget);
      final dialog = find.byType(AlertDialog);
      Future<void> confirm() async {
        await tester.tap(find.widgetWithText(FilledButton, 'Delete forever'));
        await tester.pumpAndSettle();
        expect(find.text('Delete your account permanently?'), findsOneWidget);
        expect(auth.deleteCalls, 0);
      }

      await confirm();
      await tester.tap(
        find.descendant(
          of: dialog,
          matching: find.widgetWithText(TextButton, 'Cancel'),
        ),
      );
      await tester.pumpAndSettle();
      expect(auth.deleteCalls, 0);
      expect(find.byType(DeleteAccountScreen), findsOneWidget);
      await confirm();
      await tester.tap(
        find.descendant(
          of: dialog,
          matching: find.widgetWithText(TextButton, 'Delete forever'),
        ),
      );
      // The fake records the deletion but does not publish the real sign-out
      // event that dismisses the existing screen and its busy indicator.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(auth.deleteCalls, 1);
      expect(dialog, findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
    } finally {
      debugDisableShadows = oldShadows;
    }
  });

  testWidgets(
    'flag-off Privacy keeps the Practice switch without the withdrawal row',
    (tester) async {
      await _mount(tester, _Consent(_rpc(1)), privacyOverride: false);
      expect(find.byKey(_withdraw), findsNothing);
      expect(find.text(_caption), findsNothing);
      final practiceCard = find.byKey(
        const Key('practice-ai-privacy-settings-card'),
      );
      expect(
        find.descendant(of: practiceCard, matching: find.byType(Switch)),
        findsOneWidget,
      );
      expect(find.text('AI for Practice Mode'), findsOneWidget);
    },
  );
}
