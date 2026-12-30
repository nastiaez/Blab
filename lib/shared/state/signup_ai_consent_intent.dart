import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Single-use record of an AI permission accepted on the sign-up screen.
///
/// The record is deliberately in memory only: an app restart, a cancelled
/// account picker or a different account that signs in next must never inherit
/// it. [consume] clears it, so an acceptance can be bound at most once.
class SignupAiConsentIntent {
  bool _accepted = false;

  bool get accepted => _accepted;

  /// Records that the wording currently on screen was accepted.
  void record() => _accepted = true;

  /// Discards any pending acceptance, for example when a picker is cancelled.
  void clear() => _accepted = false;

  /// Returns whether an acceptance is pending and clears it either way.
  bool consume() {
    final pending = _accepted;
    _accepted = false;
    return pending;
  }
}

final signupAiConsentIntentProvider = Provider<SignupAiConsentIntent>(
  (ref) => SignupAiConsentIntent(),
);
