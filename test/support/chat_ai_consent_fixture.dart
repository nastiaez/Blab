import 'package:blab/shared/data/signup_ai_consent.dart';
import 'package:blab/shared/state/chat_ai_consent.dart';

// Machine-local permissions for fixtures that exercise already-enabled AI UI.
class AllowedChatAiFixture implements ChatAiConsentService {
  const AllowedChatAiFixture();

  @override
  Future<ChatAiConsent> read(String userId) async => const ChatAiConsent(
    practice: true,
    translation: true,
    noticeVersion: kSignupAiNoticeVersion,
  );

  @override
  Future<ChatAiConsent> setPractice(String userId, bool allowed) async =>
      throw StateError('This fixture does not expect permission changes');
}
