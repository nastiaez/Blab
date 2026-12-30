import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/signup_ai_consent.dart';
import 'auth_state.dart';

// Bump with the server when the Practice sharing notice materially changes.
const _practiceNoticeVersion = 1;

/// The pre-launch scopes remain separate. Only a current all-chat agreement
/// authorizes chat in required mode.
class ChatAiConsent {
  const ChatAiConsent({
    this.practice = false,
    this.translation = false,
    this.noticeVersion,
  }) : ownerId = null;

  ChatAiConsent._bound(String userId, ChatAiConsent value)
    : ownerId = userId,
      practice = value.practice,
      translation = value.translation,
      noticeVersion = value.noticeVersion;

  factory ChatAiConsent.fromRpc(Object? json) {
    if (json is! Map ||
        json['practice'] is! bool ||
        json['translation'] is! bool) {
      throw const FormatException('Invalid chat AI consent response');
    }
    final version = json['notice_version'];
    return ChatAiConsent(
      noticeVersion: version is int ? version : null,
      practice: json['practice'] as bool,
      translation: json['translation'] as bool,
    );
  }

  final String? ownerId;
  final bool practice;
  final bool translation;
  final int? noticeVersion;

  bool get acceptedAllChatAgreement =>
      noticeVersion == kSignupAiNoticeVersion && practice && translation;
}

abstract interface class ChatAiConsentService {
  Future<ChatAiConsent> read(String userId);
  Future<ChatAiConsent> setPractice(String userId, bool allowed);
}

class _SupabaseChatAiConsentService implements ChatAiConsentService {
  const _SupabaseChatAiConsentService(this.client);

  final SupabaseClient client;

  Future<ChatAiConsent> _rpc(
    String userId,
    String name, {
    Map<String, Object?>? params,
  }) async {
    if (client.auth.currentUser?.id != userId) {
      throw StateError('Chat AI consent session changed');
    }
    final result = await client
        .rpc<Object?>(name, params: params)
        .timeout(const Duration(seconds: 12));
    if (client.auth.currentUser?.id != userId) {
      throw StateError('Chat AI consent session changed');
    }
    return ChatAiConsent.fromRpc(result);
  }

  @override
  Future<ChatAiConsent> read(String userId) =>
      _rpc(userId, 'get_chat_ai_consent');

  @override
  Future<ChatAiConsent> setPractice(String userId, bool allowed) => _rpc(
    userId,
    'set_practice_ai_consent',
    params: {'p_allowed': allowed, 'p_notice_version': _practiceNoticeVersion},
  );
}

final chatAiConsentServiceProvider = Provider<ChatAiConsentService>(
  (ref) => _SupabaseChatAiConsentService(ref.watch(supabaseClientProvider)),
);

final chatAiConsentProvider =
    AsyncNotifierProvider<ChatAiConsentNotifier, ChatAiConsent>(
      ChatAiConsentNotifier.new,
    );

class ChatAiConsentNotifier extends AsyncNotifier<ChatAiConsent> {
  int _revision = 0;
  Object? _mutation;

  @override
  Future<ChatAiConsent> build() async {
    final userId = ref.watch(currentUserIdProvider);
    _revision++;
    _mutation = null;
    if (userId == null) return const ChatAiConsent();
    final loaded = await ref.watch(chatAiConsentServiceProvider).read(userId);
    return ChatAiConsent._bound(userId, loaded);
  }

  /// Never optimistically claim permission or revocation before a receipt.
  Future<void> setPractice(bool allowed) async {
    final userId = ref.read(currentUserIdProvider);
    if (userId == null || _mutation != null) {
      throw StateError('Chat AI consent is not available');
    }
    final mutation = _mutation = Object();
    final revision = _revision;
    try {
      // Let the initial read finish so it cannot overwrite a newer choice.
      try {
        await future;
      } catch (_) {
        // A scope-specific write can recover from a failed read.
      }
      if (!ref.mounted ||
          revision != _revision ||
          ref.read(currentUserIdProvider) != userId) {
        throw StateError('Chat AI consent session changed');
      }
      final saved = await ref
          .read(chatAiConsentServiceProvider)
          .setPractice(userId, allowed);
      if (!ref.mounted ||
          revision != _revision ||
          ref.read(currentUserIdProvider) != userId ||
          saved.practice != allowed) {
        throw StateError('Chat AI consent not confirmed');
      }
      state = AsyncData(ChatAiConsent._bound(userId, saved));
    } finally {
      if (identical(_mutation, mutation)) _mutation = null;
    }
  }
}

final confirmedChatAiConsentProvider = Provider<ChatAiConsent?>((ref) {
  final userId = ref.watch(currentUserIdProvider);
  final value = ref.watch(chatAiConsentProvider).asData?.value;
  return userId != null && value?.ownerId == userId ? value : null;
});

final practiceAiAllowedProvider = Provider<bool>(
  (ref) => ref.watch(confirmedChatAiConsentProvider)?.practice ?? false,
);
