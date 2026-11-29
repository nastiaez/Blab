import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../test/chat_screen_primary_known_language_test.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;
  testWidgets('Android keyboard closes before Deep Dive; draft survives', (
    tester,
  ) async {
    tester.testTextInput.unregister();
    await runDeepDiveKeyboardJourney(
      tester,
      nativeGesture: (point, hold) async {
        final pixels = point * tester.view.devicePixelRatio;
        debugPrint(
          'BLAB_KEYBOARD_GESTURE:${pixels.dx.round()},${pixels.dy.round()},$hold',
        );
        await Future<void>.delayed(const Duration(seconds: 4));
      },
      capture: (name) async {
        debugPrint('BLAB_KEYBOARD_QA:$name');
        await Future<void>.delayed(const Duration(seconds: 4));
      },
    );
    debugPrint('BLAB_KEYBOARD_QA:journey-pass');
  });
}
