import 'dart:io';
import 'dart:ui' as ui;

import 'package:blab/app/theme.dart';
import 'package:blab/features/auth/auth_screen.dart';
import 'package:blab/features/onboarding/auth/auth_method_screen.dart';
import 'package:blab/l10n/l10n.dart';
import 'package:blab/shared/data/signup_ai_consent.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _error = 'Please agree to AI translation and corrections to continue.';
const _capture = Key('review-capture');
const _checkbox = Key('onboarding-ai-consent');

void main() {
  setUpAll(() async {
    await (FontLoader('ReviewRoboto')..addFont(
          rootBundle.load('assets/fonts/deep_dive/Roboto-Variable.ttf'),
        ))
        .load();
    final icons = Platform.environment['REVIEW_MATERIAL_ICONS'];
    if (icons != null) {
      await (FontLoader(
        'MaterialIcons',
      )..addFont(File(icons).readAsBytes().then(ByteData.sublistView))).load();
    }
  });

  Future<void> capture(WidgetTester tester, String filename) async {
    final folder = Platform.environment['REVIEW_CAPTURE_DIR'];
    if (folder == null) return;
    await tester.runAsync(() async {
      final render = tester.renderObject<RenderRepaintBoundary>(
        find.byKey(_capture),
      );
      final image = await render.toImage(pixelRatio: 2);
      try {
        final bytes = (await image.toByteData(format: ui.ImageByteFormat.png))!;
        await File(
          '$folder/$filename',
        ).writeAsBytes(bytes.buffer.asUint8List());
      } finally {
        image.dispose();
      }
    });
  }

  Widget app({
    required VoidCallback onEmail,
    required VoidCallback onGoogle,
    required VoidCallback onApple,
    required VoidCallback onLogin,
    double scale = 1,
    bool aiConsent = true,
    bool testerReentry = false,
    VoidCallback? onTesterContinue,
    VoidCallback? onPrivacy,
    ValueChanged<bool>? onAiConsentChanged,
    AuthMode mode = AuthMode.signUp,
    String locale = 'en',
  }) => ProviderScope(
    child: RepaintBoundary(
      key: _capture,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: blabTheme.copyWith(
          textTheme: blabTheme.textTheme.apply(fontFamily: 'ReviewRoboto'),
        ),
        locale: Locale(locale),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
        home: AuthMethodScreen(
          mode: mode,
          interfaceLanguageCode: locale,
          onBack: () {},
          onGoogle: () async => onGoogle(),
          onApple: () async => onApple(),
          onEmail: onEmail,
          onSwitchMode: onLogin,
          onChangeInterfaceLanguage: (_) async {},
          onTerms: () {},
          onPrivacy: onPrivacy ?? () {},
          aiConsentRequired: aiConsent,
          testerReentry: testerReentry,
          onTesterAiContinue: onTesterContinue,
          onAiConsentChanged: onAiConsentChanged,
        ),
      ),
    ),
  );

  testWidgets(
    'required sign-up permission guards each sign-up choice and leaves Log in available',
    (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(() {
        debugDefaultTargetPlatformOverride = null;
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      final actions = <String>[];
      await tester.pumpWidget(
        app(
          onEmail: () => actions.add('email'),
          onGoogle: () => actions.add('google'),
          onApple: () => actions.add('apple'),
          onLogin: () => actions.add('login'),
        ),
      );
      await tester.pumpAndSettle();
      final box = find.byKey(_checkbox);
      final login = find.text('Already have an account? Log in');
      expect(tester.widget<Checkbox>(box).value, false);
      expect(
        tester.getTopLeft(box).dy,
        greaterThan(tester.getBottomLeft(find.text('Continue with email')).dy),
      );
      expect(
        tester.getTopLeft(login).dy,
        greaterThan(tester.getBottomLeft(box).dy),
      );
      expect(find.text(_error), findsNothing);
      await capture(tester, '01-signup-unchecked.png');
      for (final method in ['Google', 'Apple', 'email']) {
        await tester.tap(find.text('Continue with $method'));
        await tester.pumpAndSettle();
        expect(actions, isEmpty);
        expect(find.text(_error), findsOneWidget);
      }
      expect(
        tester.getTopLeft(find.text(_error)).dy,
        greaterThan(tester.getTopLeft(box).dy),
      );
      expect(tester.takeException(), isNull);
      await capture(tester, '02-signup-unchecked-error.png');
      await tester.tap(login);
      await tester.pumpAndSettle();
      expect(actions, ['login']);
      await tester.tap(box);
      await tester.pumpAndSettle();
      expect(find.text(_error), findsNothing);
      for (final method in ['Google', 'Apple', 'email']) {
        await tester.tap(find.text('Continue with $method'));
        await tester.pumpAndSettle();
      }
      expect(actions, ['login', 'google', 'apple', 'email']);
      debugDefaultTargetPlatformOverride = null;
    },
  );

  for (final locale in ['en', 'de', 'es', 'uk']) {
    testWidgets('only link span opens the Privacy Policy directly: $locale', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      var calls = 0;
      var privacy = 0;
      await tester.pumpWidget(
        app(
          onEmail: () => calls++,
          onGoogle: () => calls++,
          onApple: () => calls++,
          onLogin: () => calls++,
          onPrivacy: () => privacy++,
          locale: locale,
        ),
      );
      await tester.pumpAndSettle();
      final screen = find.byType(AuthMethodScreen);
      final strings = AppLocalizations.of(tester.element(screen));
      final email = find.text(strings.continueWithEmail);
      await tester.tap(email);
      await tester.pumpAndSettle();
      final box = find.byKey(_checkbox);
      expect(tester.widget<Checkbox>(box).value, false);
      final consentText = find.byWidgetPredicate(
        (widget) =>
            widget is RichText &&
            widget.text.toPlainText().startsWith(
              strings.onboardingAiConsentLabel,
            ),
      );
      final paragraph = tester.renderObject<RenderParagraph>(consentText);
      Offset textPoint(String text) {
        final start = paragraph.text.toPlainText().indexOf(text);
        expect(start, isNonNegative);
        final glyphs = paragraph.getBoxesForSelection(
          TextSelection(baseOffset: start, extentOffset: start + text.length),
        );
        return paragraph.localToGlobal(glyphs.first.toRect().center);
      }

      await tester.tapAt(textPoint(strings.onboardingAiConsentLearnMore));
      await tester.pumpAndSettle();
      expect(privacy, 0);
      await tester.tapAt(textPoint(strings.onboardingAiConsentDataLink));
      await tester.pumpAndSettle();
      expect(privacy, 1);
      expect(screen, findsOneWidget);
      expect(tester.widget<Checkbox>(box).value, false);
      expect(find.text(strings.onboardingAiConsentRequired), findsOneWidget);
      expect(calls, 0);
      expect(tester.takeException(), isNull);
    });
  }

  for (final locale in ['de', 'es', 'uk']) {
    testWidgets('localized signup validation at large text: $locale', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 570);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      var calls = 0;
      await tester.pumpWidget(
        app(
          onEmail: () => calls++,
          onGoogle: () {},
          onApple: () {},
          onLogin: () {},
          scale: 2,
          locale: locale,
        ),
      );
      await tester.pumpAndSettle();
      final strings = AppLocalizations.of(
        tester.element(find.byType(AuthMethodScreen)),
      );
      final email = find.text(strings.continueWithEmail);
      await tester.ensureVisible(email);
      await tester.tap(email);
      await tester.pumpAndSettle();
      final error = find.text(strings.onboardingAiConsentRequired);
      expect(error, findsOneWidget);
      expect(find.text(_error), findsNothing);
      await tester.ensureVisible(error);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final box = find.byKey(_checkbox);
      await tester.ensureVisible(box);
      await tester.tap(box);
      await tester.pumpAndSettle();
      expect(error, findsNothing);
      await tester.ensureVisible(email);
      await tester.tap(email);
      expect(calls, 1);
    });
  }

  testWidgets(
    'tester re-entry shows a visible tick state without a deletion button',
    (tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final actions = <String>[];
      await tester.pumpWidget(
        app(
          onEmail: () => actions.add('email'),
          onGoogle: () => actions.add('google'),
          onApple: () => actions.add('apple'),
          onLogin: () {},
          mode: AuthMode.logIn,
          testerReentry: true,
          onTesterContinue: () => actions.add('choice'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(_checkbox), findsOneWidget);
      await capture(tester, 'login-unchecked.png');
      final email = find.text('Continue with email');
      await tester.tap(email);
      await tester.pumpAndSettle();
      expect(actions, isEmpty);
      expect(find.text(_error), findsOneWidget);
      expect(find.text('Delete account'), findsNothing);
      const uncheckedIcon = ValueKey('ai-consent-unchecked');
      const checkedIcon = ValueKey('ai-consent-checked');
      expect(find.byKey(uncheckedIcon), findsOneWidget);
      await tester.ensureVisible(find.byKey(_checkbox));
      await tester.tap(find.byKey(_checkbox));
      await tester.pumpAndSettle();
      expect(find.byKey(uncheckedIcon), findsNothing);
      expect(find.byKey(checkedIcon), findsOneWidget);
      expect(tester.widget<Checkbox>(find.byKey(_checkbox)).value, isTrue);
      await capture(tester, 'login-checked.png');
      expect(actions, isEmpty);
      await tester.ensureVisible(email);
      await tester.tap(email);
      expect(actions, ['choice', 'email']);
    },
  );

  testWidgets('ordinary log in never displays the checkbox', (tester) async {
    var calls = 0;
    await tester.pumpWidget(
      app(
        onEmail: () => calls++,
        onGoogle: () {},
        onApple: () {},
        onLogin: () {},
        mode: AuthMode.logIn,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(_checkbox), findsNothing);
    await tester.tap(find.text('Continue with email'));
    expect(calls, 1);
    expect(find.text(_error), findsNothing);
  });

  testWidgets(
    'compact large text can reach permission and log in; ordinary sign-up is unchanged',
    (tester) async {
      tester.view.physicalSize = const Size(320, 570);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      var calls = 0;
      Widget build(bool aiConsent) => app(
        onEmail: () => calls++,
        onGoogle: () {},
        onApple: () {},
        onLogin: () {},
        scale: 2,
        aiConsent: aiConsent,
      );
      await tester.pumpWidget(build(true));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(_checkbox));
      await tester.pumpAndSettle();
      expect(find.byKey(_checkbox).hitTestable(), findsOneWidget);
      await tester.ensureVisible(find.text('Already have an account? Log in'));
      await tester.pumpAndSettle();
      expect(
        find.text('Already have an account? Log in').hitTestable(),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(build(false));
      await tester.pumpAndSettle();
      expect(find.byKey(_checkbox), findsNothing);
      final email = find.text('Continue with email');
      await tester.ensureVisible(email);
      await tester.tap(email);
      await tester.pumpAndSettle();
      expect(calls, 1);
    },
  );

  testWidgets(
    'reports every acceptance change, including the one that proceeds',
    (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(() {
        debugDefaultTargetPlatformOverride = null;
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      final actions = <String>[];
      final reported = <bool>[];
      await tester.pumpWidget(
        app(
          onEmail: () => actions.add('email'),
          onGoogle: () => actions.add('google'),
          onApple: () => actions.add('apple'),
          onLogin: () => actions.add('login'),
          onAiConsentChanged: reported.add,
        ),
      );
      await tester.pumpAndSettle();
      final box = find.byKey(_checkbox);

      // A blocked attempt reports nothing, so no permission can be inferred.
      await tester.tap(find.text('Continue with email'));
      await tester.pumpAndSettle();
      expect(actions, isEmpty);
      expect(reported, isEmpty);

      await tester.tap(box);
      await tester.pumpAndSettle();
      expect(reported, [true]);

      // Withdrawing the tick before continuing clears the recorded acceptance.
      await tester.tap(box);
      await tester.pumpAndSettle();
      expect(reported, [true, false]);
      await tester.tap(find.text('Continue with Google'));
      await tester.pumpAndSettle();
      expect(actions, isEmpty);
      expect(reported, [true, false]);

      await tester.tap(box);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue with email'));
      await tester.pumpAndSettle();
      expect(actions, ['email']);
      expect(reported, [true, false, true, true]);
      expect(tester.takeException(), isNull);
      debugDefaultTargetPlatformOverride = null;
    },
  );

  testWidgets('omitting the parameter follows the single release switch', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: blabTheme,
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: AuthMethodScreen(
            mode: AuthMode.signUp,
            interfaceLanguageCode: 'en',
            onBack: () {},
            onGoogle: () async {},
            onApple: () async {},
            onEmail: () {},
            onSwitchMode: () {},
            onChangeInterfaceLanguage: (_) async {},
            onTerms: () {},
            onPrivacy: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    if (kRequireSignupAiConsent) {
      expect(find.byKey(_checkbox), findsOneWidget);
    } else {
      expect(find.byKey(_checkbox), findsNothing);
    }
    expect(tester.takeException(), isNull);
  });
}
