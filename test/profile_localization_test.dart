import 'dart:async';

import 'package:blab/app/theme.dart';
import 'package:blab/features/profile/profile_screen.dart';
import 'package:blab/l10n/l10n.dart';
import 'package:blab/shared/services/push_notification_gateway.dart';
import 'package:blab/shared/state/auth_state.dart';
import 'package:blab/shared/state/known_languages_state.dart';
import 'package:blab/shared/state/profile_state.dart';
import 'package:blab/shared/state/push_notifications_state.dart';
import 'package:blab/shared/services/profile_service.dart';
import 'package:blab/shared/widgets/blab_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _PushGateway implements PushNotificationGateway {
  const _PushGateway({required this.isSupported});

  @override
  final bool isSupported;

  @override
  Future<PushAuthorizationStatus> authorizationStatus() async => isSupported
      ? PushAuthorizationStatus.denied
      : PushAuthorizationStatus.unavailable;

  @override
  Future<PushAuthorizationStatus> requestPermission() async =>
      PushAuthorizationStatus.denied;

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

Future<void> _pumpProfile(
  WidgetTester tester, {
  required Locale locale,
  GoRouter? router,
  double textScale = 1,
  bool pushSupported = false,
  KnownLanguages knownLanguages = const KnownLanguages(
    codes: ['nl'],
    primary: 'nl',
  ),
}) async {
  SharedPreferences.setMockInitialValues({});
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        hasPasswordIdentityProvider.overrideWithValue(true),
        authSessionProvider.overrideWith((_) => Stream.value(null)),
        currentProfileProvider.overrideWith(
          (_) async => UserProfile(
            displayName: 'Bob Local',
            interfaceLanguage: locale.languageCode,
          ),
        ),
        knownLanguagesProvider.overrideWith((_) async => knownLanguages),
        pushNotificationGatewayProvider.overrideWithValue(
          _PushGateway(isSupported: pushSupported),
        ),
      ],
      child: router != null
          ? MaterialApp.router(
              routerConfig: router,
              theme: blabTheme,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
            )
          : MaterialApp(
              locale: locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              theme: blabTheme,
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: TextScaler.linear(textScale)),
                child: child!,
              ),
              home: const ProfileScreen(),
            ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'Android Back leaves a Profile detail first, then Profile for Chats',
    (tester) async {
      final router = GoRouter(
        initialLocation: '/profile',
        routes: [
          GoRoute(
            path: '/profile',
            builder: (_, _) => const ProfileScreen(),
            routes: [
              GoRoute(
                path: 'edit',
                builder: (_, _) => const Scaffold(body: Text('Edit fixture')),
              ),
            ],
          ),
          GoRoute(
            path: '/chats',
            builder: (_, _) => const Scaffold(body: Text('Chats fixture')),
          ),
        ],
      );
      addTearDown(router.dispose);
      await _pumpProfile(tester, locale: const Locale('en'), router: router);
      router.push('/profile/edit');
      await tester.pumpAndSettle();
      expect(find.text('Edit fixture'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(ProfileScreen), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Chats fixture'), findsOneWidget);
    },
  );
  testWidgets('Profile viewport ignores keyboard insets from another route', (
    tester,
  ) async {
    await _pumpProfile(tester, locale: const Locale('en'));
    final scroll = find.byType(SingleChildScrollView).first;
    final resting = tester.getRect(scroll);
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpAndSettle();
    expect(tester.getRect(scroll), resting);
  });

  testWidgets('German Profile chrome and language names are localized', (
    tester,
  ) async {
    await _pumpProfile(tester, locale: const Locale('de'));

    expect(find.text('KONTO'), findsOneWidget);
    expect(find.text('Übersetzungs\u00adeinstellungen'), findsOneWidget);
    expect(find.text('EINSTELLUNGEN'), findsOneWidget);
    expect(find.text('Niederländisch'), findsNWidgets(2));
    expect(find.text('Account'), findsNothing);
    expect(find.text('Translation preferences'), findsNothing);
    expect(find.text('Dutch'), findsNothing);
  });

  testWidgets('Profile leading icons grow modestly at 200% text', (
    tester,
  ) async {
    await _pumpProfile(tester, locale: const Locale('de'), textScale: 2);

    final privacyIcon = tester.widget<BlabIcon>(
      find.byWidgetPredicate(
        (widget) => widget is BlabIcon && widget.name == 'historic-shield - 20',
      ),
    );
    expect(privacyIcon.size, 24);
    expect(tester.takeException(), isNull);
  });

  test('language settings use the approved canonical copy', () {
    expect(
      lookupAppLocalizations(const Locale('en')).knownLanguages,
      'Languages you understand',
    );
    expect(
      lookupAppLocalizations(const Locale('de')).knownLanguages,
      'Sprachen, die du verstehst',
    );
    expect(
      lookupAppLocalizations(const Locale('es')).knownLanguages,
      'Idiomas que entiendes',
    );
    expect(
      lookupAppLocalizations(const Locale('uk')).knownLanguages,
      'Мови, які ти розумієш',
    );

    final english = lookupAppLocalizations(const Locale('en'));
    expect(
      english.knownLanguagesHelp,
      'Select every language you can read without translation. '
      'In Normal mode, messages in these languages stay as written.',
    );
    expect(english.translationLanguage, 'Translation language');
    expect(
      english.translationLanguageHelp,
      'Choose the language you understand best. '
      'Blab uses it for translations and explanations.',
    );
  });

  testWidgets('Profile keeps language chips and exposes translation language', (
    tester,
  ) async {
    await _pumpProfile(
      tester,
      locale: const Locale('en'),
      knownLanguages: const KnownLanguages(codes: ['es', 'uk'], primary: 'uk'),
    );

    expect(find.text('LANGUAGES YOU UNDERSTAND (2)'), findsOneWidget);
    expect(find.text('Spanish'), findsOneWidget);
    expect(find.text('Ukrainian'), findsNWidgets(2));
    expect(find.text('Translation language'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) => widget is BlabIcon && widget.name == 'star - 25',
      ),
      findsNothing,
    );
  });

  test('Ukrainian profile error uses informal copy', () {
    final localizations = lookupAppLocalizations(const Locale('uk'));

    expect(
      localizations.couldNotUpdateProfile,
      'Не вдалося оновити профіль. Спробуй ще раз.',
    );
  });

  test('Ukrainian account forms use natural informal copy', () {
    final localizations = lookupAppLocalizations(const Locale('uk'));

    expect(localizations.displayName, 'Ім’я в профілі');
    expect(localizations.yourName, 'Твоє ім’я');
    expect(localizations.enterDisplayName, 'Введи ім’я в профілі');
    expect(
      localizations.displayNameTooLong,
      'Ім’я в профілі має містити не більше 50 символів',
    );
    expect(
      localizations.displayNameUnsupported,
      'Ім’я в профілі містить непідтримувані символи',
    );
    expect(localizations.emailHint, 'name@example.com');
    expect(localizations.checkYourInbox, 'Перевір вхідні');
    expect(
      localizations.emailConfirmationSent('bob@example.com'),
      'Ми надіслали посилання для підтвердження на\n'
      'bob@example.com. Натисни його, щоб завершити зміну.',
    );
    expect(localizations.enterNewEmail, 'Введи нову адресу електронної пошти');
    expect(localizations.emailAlreadyUsed, 'Це вже твоя електронна пошта');
  });

  test('Ukrainian password flow uses natural informal copy', () {
    final localizations = lookupAppLocalizations(const Locale('uk'));

    expect(localizations.forgotYourPassword, 'Не пам’ятаєш пароль?');
    expect(localizations.enterCurrentPassword, 'Введи поточний пароль');
    expect(localizations.enterNewPassword, 'Введи новий пароль');
    expect(localizations.confirmNewPassword, 'Підтверди новий пароль');
    expect(localizations.confirmPassword, 'Підтверди новий пароль');
    expect(localizations.chooseDifferentPassword, 'Вибери інший пароль');
    expect(
      localizations.signInAgain,
      'Увійди знову, перш ніж змінювати пароль',
    );
    expect(localizations.tooManyAttempts, 'Забагато спроб. Спробуй пізніше.');
    expect(
      localizations.couldNotUpdatePassword,
      'Не вдалося оновити пароль. Спробуй ще раз.',
    );
  });

  testWidgets('Profile hides Notifications when push is unavailable', (
    tester,
  ) async {
    await _pumpProfile(tester, locale: const Locale('en'));

    expect(find.text('Privacy'), findsOneWidget);
    expect(find.text('Notifications'), findsNothing);
  });

  testWidgets('Profile shows Notifications when push is supported', (
    tester,
  ) async {
    await _pumpProfile(tester, locale: const Locale('en'), pushSupported: true);

    expect(find.text('Notifications'), findsOneWidget);
  });

  testWidgets('Log out confirmation contains only the decision', (
    tester,
  ) async {
    await _pumpProfile(tester, locale: const Locale('en'));

    final logOut = find.text('Log out');
    await tester.ensureVisible(logOut);
    await tester.tap(logOut);
    await tester.pumpAndSettle();

    expect(find.text('Log out?'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.text('Log out'), findsNWidgets(2));
    final confirmLogOut = tester.widget<Text>(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Log out'),
      ),
    );
    expect(confirmLogOut.style!.color, BlabColors.error);
    expect(
      find.text(
        "You'll need your email and password (or Google) to sign back in.",
      ),
      findsNothing,
    );
  });
}
