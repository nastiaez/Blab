import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:blab/features/onboarding/widgets/blab_wordmark_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('launch curls move and settle into the official black wordmark', (
    tester,
  ) async {
    const asset = 'assets/onboarding/blab-logo-official-black.svg';
    const animated = Key('animated-wordmark');
    const reduced = Key('static-wordmark');
    const official = Key('official-wordmark');
    await tester.runAsync(
      () => svg.cache.putIfAbsent(
        const SvgAssetLoader(asset).cacheKey(null),
        () => const SvgAssetLoader(asset).loadBytes(null),
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const RepaintBoundary(
                key: animated,
                child: BlabWordmarkAnimation(),
              ),
              const RepaintBoundary(
                key: reduced,
                child: BlabWordmarkAnimation(animate: false),
              ),
              RepaintBoundary(
                key: official,
                child: SizedBox(
                  width: 198,
                  height: 72,
                  child: SvgPicture.asset(asset),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pump();
    Future<ByteData> capture(Key key) async {
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byKey(key),
      );
      expect(boundary.size, const Size(198, 72));
      return (await tester.runAsync(() async {
        final image = await boundary.toImage();
        try {
          return (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
        } finally {
          image.dispose();
        }
      }))!;
    }

    int coverage(ByteData pixels) => Iterable<int>.generate(
      pixels.lengthInBytes ~/ 4,
    ).where((i) => pixels.getUint8(i * 4 + 3) > 64).length;
    int changedPixels(ByteData a, ByteData b) {
      expect(a.lengthInBytes, b.lengthInBytes);
      return Iterable<int>.generate(a.lengthInBytes ~/ 4).where((i) {
        final offset = i * 4;
        return [0, 1, 2, 3].any(
          (c) => (a.getUint8(offset + c) - b.getUint8(offset + c)).abs() > 2,
        );
      }).length;
    }

    final start = await capture(animated);
    await tester.pump(const Duration(milliseconds: 600));
    final curls = await capture(animated);
    await tester.pump(const Duration(milliseconds: 350));
    final reveal = await capture(animated);
    await tester.pump(const Duration(milliseconds: 760));
    await tester.runAsync(() async {
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await tester.pump();
    final finalFrame = await capture(animated);
    final logo = await capture(official);

    expect(
      coverage(logo),
      greaterThan(1000),
      reason: 'SVG must actually be painted',
    );
    expect(coverage(curls), greaterThan(500));
    expect(changedPixels(start, curls), greaterThan(500));
    expect(changedPixels(curls, reveal), greaterThan(500));
    expect(changedPixels(reveal, finalFrame), greaterThan(500));
    expect(changedPixels(finalFrame, await capture(reduced)), 0);
    expect(
      changedPixels(finalFrame, logo),
      lessThan(143),
      reason: 'Only subpixel edges may differ from the official SVG',
    );
    await tester.pump(const Duration(seconds: 2));
    expect(changedPixels(finalFrame, await capture(animated)), 0);
  });
}
