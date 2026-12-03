import 'package:flutter_test/flutter_test.dart';
import 'chat_screen_primary_known_language_test.dart' as fixture;

void main() {
  testWidgets(
    'Practice always prompts when off, Not now stays in the same Normal chat, and allow and revoke are saved',
    fixture.runPracticeAiConsentJourney,
  );
}
