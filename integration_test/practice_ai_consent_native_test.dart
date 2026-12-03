import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../test/chat_screen_primary_known_language_test.dart' as fixture;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  testWidgets('Practice consent: decline, retry, allow and revoke', (
    tester,
  ) async {
    var converted = false;
    await fixture.runPracticeAiConsentJourney(
      tester,
      capture: (name) async {
        if (!converted && defaultTargetPlatform == TargetPlatform.android) {
          await binding.convertFlutterSurfaceToImage();
          converted = true;
          await tester.pumpAndSettle();
        }
        await binding.takeScreenshot(name);
      },
    );
    debugPrint('BLAB_CONSENT_NATIVE_COMPLETE');
  });
}
