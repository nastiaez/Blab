import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:blab/app/early_opening.dart';
import 'package:blab/app/native_opening_handoff.dart';
import 'package:blab/features/onboarding/widgets/blab_wordmark_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('a missing Android splash reply does not strand first launch', (
    tester,
  ) async {
    const channel = MethodChannel('blab/startup');
    final messenger = tester.binding.defaultBinaryMessenger;
    final reply = Completer<void>();
    messenger.setMockMethodCallHandler(channel, (_) => reply.future);
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    var initialized = 0;
    final stages = <String>[];
    late VoidCallback ready;
    await tester.pumpWidget(
      EarlyOpening(
        trace: stages.add,
        firstPaint: waitForNativeOpeningHandoff(trace: stages.add),
        initialize: () async {
          initialized++;
        },
        application: (callback) {
          ready = callback;
          return const MaterialApp(home: Text('Welcome'));
        },
      ),
    );
    await tester.pump(
      nativeOpeningHandoffDeadline - const Duration(milliseconds: 1),
    );
    expect(initialized, 0);
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump();
    expect(stages, contains('native-opening-timeout'));
    expect(initialized, 1);
    ready();
    await tester.pump();
    expect(find.byType(BlabWordmarkAnimation), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.byType(BlabWordmarkAnimation), findsNothing);
    expect(find.text('Welcome'), findsOneWidget);

    reply.complete();
    await tester.pump();
    expect(initialized, 1);
    expect(
      stages.where((stage) => stage == 'destination-visible'),
      hasLength(1),
    );
    expect(stages, isNot(contains('native-opening-visible')));
  });

  testWidgets('a normal Android splash reply adds no fallback delay', (
    tester,
  ) async {
    const channel = MethodChannel('blab/startup');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (_) async => null);
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final stages = <String>[];
    var done = false;
    unawaited(
      waitForNativeOpeningHandoff(trace: stages.add).then((_) {
        done = true;
      }),
    );
    await tester.pump();
    expect(done, isTrue);
    expect(stages, ['native-opening-request', 'native-opening-visible']);
  });
  testWidgets('first frame precedes initialization; slow loading holds logo', (
    tester,
  ) async {
    final services = Completer<void>();
    final stages = <String>[];
    var built = 0;
    late VoidCallback destinationReady;
    await tester.pumpWidget(
      EarlyOpening(
        trace: stages.add,
        initialize: () {
          stages.add('initialize');
          return services.future;
        },
        application: (ready) {
          built++;
          destinationReady = ready;
          return const MaterialApp(home: Text('Destination'));
        },
      ),
    );
    expect(stages.take(3), [
      'opening-first-frame',
      'opening-rasterized',
      'initialize',
    ]);
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(built, 0);
    expect(find.byType(BlabWordmarkAnimation), findsOneWidget);
    services.complete();
    await tester.pump();
    expect(built, 1);
    expect(find.byType(BlabWordmarkAnimation), findsOneWidget);
    destinationReady();
    await tester.pump();
    await tester.pump();
    expect(find.byType(BlabWordmarkAnimation), findsNothing);
    expect(find.text('Destination'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    expect(stages.where((s) => s == 'destination-visible'), hasLength(1));
  });

  testWidgets(
    'first launch prepares destination but stays covered for full motion',
    (tester) async {
      late VoidCallback destinationReady;
      var built = false;
      await tester.pumpWidget(
        EarlyOpening(
          initialize: () async {},
          application: (ready) {
            built = true;
            destinationReady = ready;
            return const MaterialApp(home: Text('Destination'));
          },
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 120));
      expect(built, isTrue);
      destinationReady();
      await tester.pump();
      await tester.pump();
      expect(find.byType(BlabWordmarkAnimation), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(built, isTrue);
      destinationReady();
      await tester.pumpAndSettle();
      expect(find.byType(BlabWordmarkAnimation), findsNothing);
    },
  );

  testWidgets('return launch uncovers a ready destination before motion ends', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'blab_opening_seen_v1': true});
    late VoidCallback ready;
    await tester.pumpWidget(
      EarlyOpening(
        initialize: () async {},
        application: (r) {
          ready = r;
          return const MaterialApp(home: Text('Chats'));
        },
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(BlabWordmarkAnimation), findsOneWidget);
    ready();
    await tester.pump();
    await tester.pump();
    expect(find.byType(BlabWordmarkAnimation), findsNothing);
    expect(find.text('Chats'), findsOneWidget);
  });
  testWidgets('failure stays closed, Retry recovers without replay', (
    tester,
  ) async {
    var attempts = 0;
    var built = 0;
    late VoidCallback destinationReady;
    await tester.pumpWidget(
      EarlyOpening(
        initialize: () async {
          if (++attempts == 1) throw StateError('initialization unavailable');
        },
        application: (ready) {
          built++;
          destinationReady = ready;
          return const MaterialApp(home: Text('Destination'));
        },
      ),
    );
    await tester.pumpAndSettle();
    expect(built, 0);
    expect(find.text('Retry'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(attempts, 2);
    expect(built, 1);
    final logo = tester.widget<BlabWordmarkAnimation>(
      find.byType(BlabWordmarkAnimation),
    );
    expect(logo.animate, isFalse);
    destinationReady();
    await tester.pumpAndSettle();
    expect(find.byType(BlabWordmarkAnimation), findsNothing);
  });

  testWidgets('disposal during initialization does not build app', (
    tester,
  ) async {
    final services = Completer<void>();
    var built = false;
    await tester.pumpWidget(
      EarlyOpening(
        initialize: () => services.future,
        application: (_) {
          built = true;
          return const SizedBox();
        },
      ),
    );
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
    services.complete();
    await tester.pump();
    expect(built, isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets('reduced motion adds no decorative wait', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    late VoidCallback ready;
    await tester.pumpWidget(
      EarlyOpening(
        initialize: () async {},
        application: (callback) {
          ready = callback;
          return const MaterialApp(home: Text('Destination'));
        },
      ),
    );
    await tester.pump();
    expect(
      tester
          .widget<BlabWordmarkAnimation>(find.byType(BlabWordmarkAnimation))
          .animate,
      isFalse,
    );
    ready();
    await tester.pumpAndSettle();
    expect(find.byType(BlabWordmarkAnimation), findsNothing);
  });

  testWidgets('real first paint gates services and animation clock together', (
    tester,
  ) async {
    final paint = Completer<void>();
    var initialized = false;
    await tester.pumpWidget(
      EarlyOpening(
        firstPaint: paint.future,
        initialize: () async {
          initialized = true;
        },
        application: (_) => const MaterialApp(home: Text('Destination')),
      ),
    );
    await tester.pump(const Duration(seconds: 2));
    expect(initialized, isFalse);
    paint.complete();
    await tester.pump();
    await tester.pump();
    expect(initialized, isTrue);
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.byType(BlabWordmarkAnimation), findsOneWidget);
    await tester.pumpAndSettle();
  });
}
