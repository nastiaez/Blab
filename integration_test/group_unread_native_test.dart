import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../test/chat_screen_primary_known_language_test.dart' as journey;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('BLA-89 native Practice group unread regression', (tester) async {
    if (Platform.isAndroid) await binding.convertFlutterSurfaceToImage();
    await journey.runGroupUnreadJourney(
      tester,
      capture: (name) async {
        await tester.pump();
        await binding.takeScreenshot(name);
      },
    );
  });
}
