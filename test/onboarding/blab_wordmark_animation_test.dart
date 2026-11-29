import 'dart:async';

import 'package:blab/features/onboarding/widgets/blab_wordmark_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('curls wait for the real first frame before starting', (
    tester,
  ) async {
    final firstFrame = Completer<void>();
    var completions = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: BlabWordmarkAnimation(
          startAfter: firstFrame.future,
          onCompleted: () => completions++,
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 3));
    expect(completions, 0);
    firstFrame.complete();
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1711));
    expect(completions, 1);
  });

  testWidgets('1.71-second curl launch reports completion only once', (
    tester,
  ) async {
    var completions = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: BlabWordmarkAnimation(onCompleted: () => completions++),
      ),
    );
    await tester.pump();
    expect(completions, 0);
    await tester.pump(const Duration(milliseconds: 1709));
    expect(completions, 0);
    // Flutter reports completion on the first elapsed tick past the end.
    await tester.pump(const Duration(milliseconds: 2));
    expect(completions, 1);
    await tester.pump(const Duration(seconds: 3));
    expect(completions, 1);
  });

  testWidgets(
    'static wordmark completes without waiting on motion or its start signal',
    (tester) async {
      final firstFrame = Completer<void>();
      var completions = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: BlabWordmarkAnimation(
            animate: false,
            startAfter: firstFrame.future,
            onCompleted: () => completions++,
          ),
        ),
      );
      await tester.pump();
      expect(completions, 1);
      expect(firstFrame.isCompleted, isFalse);
      await tester.pump(const Duration(seconds: 3));
      expect(completions, 1);
      expect(tester.takeException(), isNull);
    },
  );
}
