import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/rendering.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:blab/features/onboarding/widgets/blab_wordmark_animation.dart';

void main() {
  testWidgets('1710 ms curls review', (tester) async {
    const key = Key('frame');
    var done = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: RepaintBoundary(
            key: key,
            child: ColoredBox(
              color: Colors.white,
              child: SizedBox(
                width: 320,
                height: 180,
                child: Center(
                  child: BlabWordmarkAnimation(onCompleted: () => done++),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    for (int i = 0; i <= 85; i++) {
      if (i > 0) await tester.pump(Duration(milliseconds: i == 85 ? 30 : 20));
      if (Platform.environment.containsKey('BLAB_FRAMES')) {
        final box = tester.renderObject<RenderRepaintBoundary>(find.byKey(key));
        await tester.runAsync(() async {
          final img = await box.toImage(pixelRatio: 6);
          final data = await img.toByteData(format: ui.ImageByteFormat.png);
          await File(
            '/tmp/blab23183/f${i.toString().padLeft(2, '0')}.png',
          ).writeAsBytes(data!.buffer.asUint8List());
          img.dispose();
        });
      }
    }
    await tester.pump(const Duration(milliseconds: 1));
    expect(done, 1);
  });
}
