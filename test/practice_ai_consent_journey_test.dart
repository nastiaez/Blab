import 'package:blab/shared/data/signup_ai_consent.dart';
import 'package:flutter_test/flutter_test.dart';
import 'chat_screen_primary_known_language_test.dart' as fixture;

void main() {
  testWidgets(
    kRequireSignupAiConsent
        ? 'Required signup retires the Practice prompt and AI settings switch without granting consent'
        : 'Practice always prompts when off, Not now stays in the same Normal chat, and allow and revoke are saved',
    fixture.runPracticeAiConsentJourney,
  );
}
