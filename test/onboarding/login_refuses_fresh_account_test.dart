import 'package:blab/app/theme.dart';
import 'package:blab/features/auth/auth_screen.dart';
import 'package:blab/features/onboarding/auth/auth_method_screen.dart';
import 'package:blab/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// A social sign-in on Log in must never create an account: accounts are only
/// created through sign-up with the required AI agreement accepted.
void main() {
  testWidgets(
    'Log in reports the refusal once a fresh-account attempt was rejected',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: blabTheme,
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: AuthMethodScreen(
              mode: AuthMode.logIn,
              interfaceLanguageCode: 'en',
              onBack: () {},
              onGoogle: () async {},
              onEmail: () {},
              onSwitchMode: () {},
              onChangeInterfaceLanguage: (_) async {},
              onTerms: () {},
              onPrivacy: () {},
              freshAccountRefused: true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text(
          'No Blab account exists for that sign-in. Create an account with '
          'Sign up and accept the AI agreement.',
        ),
        findsOneWidget,
      );
      // The refusal is not the generic failure message.
      expect(find.text('Something went wrong'), findsNothing);
    },
  );

  testWidgets(
    'ordinary Log in shows no refusal message',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: blabTheme,
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: AuthMethodScreen(
              mode: AuthMode.logIn,
              interfaceLanguageCode: 'en',
              onBack: () {},
              onGoogle: () async {},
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
      expect(
        find.textContaining('No Blab account exists for that sign-in'),
        findsNothing,
      );
    },
  );
}
