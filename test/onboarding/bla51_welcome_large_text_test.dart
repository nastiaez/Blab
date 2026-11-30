import 'package:blab/app/theme.dart';
import 'package:blab/features/onboarding/welcome_screen.dart';
import 'package:blab/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'compact Welcome keeps Get started visible while content scrolls',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(375, 667);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      var advance = 0;
      await tester.pumpWidget(
        MaterialApp(
          theme: blabTheme,
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(2)),
            child: child!,
          ),
          home: WelcomeScreen(
            interfaceLanguageCode: 'en',
            onContinue: () => advance++,
            onChangeInterfaceLanguage: (_) async {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      final cta = find.text('Get started');
      final initial = tester.getRect(cta);
      expect(initial.bottom, lessThan(667));
      expect(cta.hitTestable(), findsOneWidget);
      final scrollable = find.byType(Scrollable);
      final scrollView = find.byType(SingleChildScrollView);
      expect(tester.getRect(scrollView).bottom, lessThan(initial.top));
      final heading = find.textContaining('Turn chats with friends');
      expect(MediaQuery.textScalerOf(tester.element(heading)).scale(16), 32);
      await tester.drag(scrollable, const Offset(0, -250));
      await tester.pumpAndSettle();
      expect(tester.getRect(cta), initial);
      await tester.tap(cta);
      expect(advance, 1);
      expect(tester.takeException(), isNull);
    },
  );
}
