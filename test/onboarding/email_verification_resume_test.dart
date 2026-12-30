import 'package:blab/app/router.dart';
import 'package:blab/app/theme.dart';
import 'package:blab/features/onboarding/auth/email_auth_screen.dart';
import 'package:blab/features/onboarding/state/language_draft.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
    'a fresh app bootstrap resumes pending code; correcting the email keeps guest languages',
    (t) async {
      SharedPreferences.setMockInitialValues({
        'pending_email_signup_v1': 'typo@example.test',
        LanguageDraftStore.guestKey: const LanguageDraft(
          learning: 'de',
          understood: 'en',
        ).encode(),
      });
      blabRouter.go('/bootstrap');
      await t.pumpWidget(
        ProviderScope(
          child: MaterialApp.router(theme: blabTheme, routerConfig: blabRouter),
        ),
      );
      await t.pumpAndSettle();
      expect(find.text('Enter verification code'), findsOneWidget);
      expect(find.text('typo@example.test'), findsOneWidget);
      await t.tap(find.text('Change email'));
      await t.pumpAndSettle();
      expect(
        blabRouter.routeInformationProvider.value.uri.path,
        '/auth/signup',
      );
      final consent = find.byKey(const Key('onboarding-ai-consent'));
      expect(t.widget<Checkbox>(consent).value, isFalse);
      expect(find.byType(EmailAuthScreen), findsNothing);
      final p = await SharedPreferences.getInstance();
      expect(p.containsKey('pending_email_signup_v1'), isFalse);

      await t.ensureVisible(consent);
      await t.tap(consent);
      final emailEntry = find.text('Continue with email');
      await t.ensureVisible(emailEntry);
      await t.tap(emailEntry);
      await t.pumpAndSettle();
      expect(
        blabRouter.routeInformationProvider.value.uri.path,
        '/auth/signup/email',
      );
      expect(find.byType(EmailAuthScreen), findsOneWidget);
      final draft = await LanguageDraftStore().guest();
      expect(draft.complete, isTrue);
      expect(draft.learning, 'de');
      expect(draft.understood, 'en');
      await t.pumpWidget(const SizedBox());
    },
  );
}
