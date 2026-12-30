import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/signup_ai_consent.dart';
import 'auth_state.dart';
import 'chat_ai_consent.dart';
import 'signup_ai_consent_intent.dart';

/// Records the required sign-up AI permission for the signed-in account.
///
/// Separate from [ChatAiConsentService] so an acceptance is never filed under
/// the older in-app notice version, and so existing fakes stay untouched.
abstract interface class SignupAiNoticeService {
  /// Records the all-chat agreement atomically for version 3. Older notices
  /// used a separate write for recipient translation.
  Future<void> accept(
    String userId, {
    required int noticeVersion,
    required bool includeTranslation,
  });
}

class _SupabaseSignupAiNoticeService implements SignupAiNoticeService {
  const _SupabaseSignupAiNoticeService(this.client);

  final SupabaseClient client;

  void _requireSession(String userId) {
    if (client.auth.currentUser?.id != userId) {
      throw StateError('Sign-up AI consent session changed');
    }
  }

  Future<void> _rpc(
    String userId,
    String name,
    Map<String, Object?> params,
  ) async {
    _requireSession(userId);
    final result = client.rpc<Object?>(name, params: params);
    _requireSession(userId);
    await result.timeout(const Duration(seconds: 12));
    _requireSession(userId);
  }

  @override
  Future<void> accept(
    String userId, {
    required int noticeVersion,
    required bool includeTranslation,
  }) async {
    await _rpc(userId, 'set_practice_ai_consent', {
      'p_allowed': true,
      'p_notice_version': noticeVersion,
    });
    // With v3 the backend grants both scopes in the versioned RPC. Do not
    // issue a second write that could fail after the agreement was recorded.
    if (noticeVersion == kSignupAiNoticeVersion || !includeTranslation) return;
    await _rpc(userId, 'set_chat_ai_consent', {
      'p_scope': 'translation',
      'p_allowed': true,
    });
  }
}

final signupAiNoticeServiceProvider = Provider<SignupAiNoticeService>(
  (ref) => _SupabaseSignupAiNoticeService(ref.watch(supabaseClientProvider)),
);

/// Binds an acceptance from the sign-up screen to the account that was
/// actually created.
///
/// At most once per acceptance: the pending intent is consumed first, so a
/// cancelled picker, a second account or an app restart cannot inherit it.
/// An account that already agreed before is left untouched.
Future<void> bindSignupAiConsent({
  required SignupAiConsentIntent intent,
  required ChatAiConsentService consent,
  required SignupAiNoticeService notice,
  required String userId,
  int noticeVersion = kSignupAiNoticeVersion,
  bool includeTranslation = true,
}) async {
  final accepted = intent.consume();
  if (!accepted) return;
  try {
    final existing = await consent.read(userId);
    if (existing.noticeVersion == noticeVersion &&
        existing.practice &&
        (!includeTranslation || existing.translation)) {
      return;
    }
    await notice.accept(
      userId,
      noticeVersion: noticeVersion,
      includeTranslation: includeTranslation,
    );
  } catch (_) {
    // Fail closed: nothing is assumed to be granted. The required-permission
    // gate keeps the app closed until a later read confirms the permission.
  }
}

/// Container flavour of the binding for the email sign-up completion path,
/// which resolves providers from [ProviderScope] instead of a [WidgetRef].
Future<void> bindSignupAiConsentForContainer(
  ProviderContainer container,
) async {
  if (!kRequireSignupAiConsent) return;
  final intent = container.read(signupAiConsentIntentProvider);
  final userId = container.read(supabaseAuthServiceProvider).currentUser?.id;
  if (userId == null) {
    intent.clear();
    return;
  }
  await bindSignupAiConsent(
    intent: intent,
    consent: container.read(chatAiConsentServiceProvider),
    notice: container.read(signupAiNoticeServiceProvider),
    userId: userId,
  );
}
