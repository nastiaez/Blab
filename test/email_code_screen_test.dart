import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:blab/app/theme.dart';
import 'package:blab/features/auth/email_code_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  testWidgets(
    'wrong code, resend, change address, and paste with leading zero',
    (t) async {
      var attempts = <String>[];
      var changes = 0;
      var resends = 0;
      await t.pumpWidget(
        MaterialApp(
          theme: blabTheme,
          home: EmailCodeScreen(
            email: 'qa@example.com',
            verify: (v) async {
              attempts.add(v);
              if (attempts.length == 1) {
                throw const AuthException('expired', code: 'otp_expired');
              }
            },
            changeEmail: () async {
              changes++;
            },
            resend: () async {
              resends++;
            },
          ),
        ),
      );
      final field = find.byType(TextField);
      await t.enterText(field, '123');
      expect(attempts, isEmpty);
      await t.enterText(field, '123456');
      await t.pump();
      expect(find.textContaining('That code didn’t work'), findsOneWidget);
      await t.pump(const Duration(seconds: 61));
      await t.tap(find.text('Resend code'));
      await t.pump();
      expect(resends, 1);
      expect(find.text('Email sent'), findsOneWidget);
      await t.tap(find.text('Change email'));
      expect(changes, 1);
      await t.enterText(field, '048 291');
      expect(attempts, ['123456', '048291']);
      await t.pumpWidget(const SizedBox());
    },
  );
}
