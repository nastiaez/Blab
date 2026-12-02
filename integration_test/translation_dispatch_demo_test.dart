import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../test/chat_screen_primary_known_language_test.dart' as fixture;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('native original, translation and preserved tag', (tester) async {
    await fixture.runDispatchPoolDemoJourney(
      tester,
      show: (phase) async {
        // Fixed holds are for readability in the offline video, not timings.
        // ignore: avoid_print
        print('BLAB_DISPATCH_DEMO: $phase');
        await Future<void>.delayed(const Duration(seconds: 3));
      },
    );
    // ignore: avoid_print
    print('BLAB_DISPATCH_DEMO_OK');
  });
}
