import 'package:blab/app/router.dart';
import 'package:blab/app/theme.dart';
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
        '/auth/signup/email',
      );
      final p = await SharedPreferences.getInstance();
      expect(p.containsKey('pending_email_signup_v1'), isFalse);
      expect((await LanguageDraftStore().guest()).complete, isTrue);
      await t.pumpWidget(const SizedBox());
    },
  );
}
