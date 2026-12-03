import 'dart:async';

import 'package:blab/shared/state/auth_state.dart';
import 'package:blab/shared/state/chat_ai_consent.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final _actor = NotifierProvider<_Actor, String>(_Actor.new);

class _Actor extends Notifier<String> {
  @override
  String build() => 'first';
  void switchTo(String value) => state = value;
}

class _PendingConsent implements ChatAiConsentService {
  final second = Completer<ChatAiConsent>();
  final saving = Completer<ChatAiConsent>();
  final saveStarted = Completer<void>();

  @override
  Future<ChatAiConsent> read(String userId) async =>
      userId == 'first' ? const ChatAiConsent(practice: true) : second.future;

  @override
  Future<ChatAiConsent> setPractice(String userId, bool allowed) {
    expect(userId, 'first');
    saveStarted.complete();
    return saving.future;
  }
}

void main() {
  test(
    'account change drops prior permission and any in-flight save',
    () async {
      final service = _PendingConsent();
      final provider = ProviderContainer.test(
        overrides: [
          currentUserIdProvider.overrideWith((ref) => ref.watch(_actor)),
          chatAiConsentServiceProvider.overrideWithValue(service),
        ],
      );
      expect(provider.read(practiceAiAllowedProvider), isFalse);
      await provider.read(chatAiConsentProvider.future);
      expect(provider.read(practiceAiAllowedProvider), isTrue);
      final change = provider
          .read(chatAiConsentProvider.notifier)
          .setPractice(false);
      final rejected = expectLater(change, throwsStateError);
      await service.saveStarted.future;
      provider.read(_actor.notifier).switchTo('second');
      expect(provider.read(practiceAiAllowedProvider), isFalse);
      service.saving.complete(const ChatAiConsent());
      await rejected;
      service.second.complete(const ChatAiConsent(translation: true));
      await provider.read(chatAiConsentProvider.future);
      final consent = provider.read(confirmedChatAiConsentProvider);
      expect(consent?.ownerId, 'second');
      expect(consent?.translation, isTrue);
      expect(consent?.practice, isFalse);
    },
  );
}
