import 'package:flutter_riverpod/flutter_riverpod.dart';

// A server-managed app_metadata marker for the one-time tester cohort. Never
// use user_metadata or an email typed into the form to select this flow.
const testerAiReentryMarker = 'blab_tester_ai_reentry';
const testerAiReentryEnabled = bool.fromEnvironment('BLAB_TESTER_AI_REENTRY');

final testerAiReentryProvider = Provider((ref) => TesterAiReentry());

class TesterAiReentry {
  String? _owner;
  String? _accepted;
  String? _binding;

  bool get needsLogin => _owner != null;

  void requireLogin(String userId) {
    if (_owner != userId) _accepted = null;
    _owner = userId;
  }

  void choose() => _accepted = _owner;

  void discardChoice() => _accepted = null;

  void leave() {
    _owner = null;
    _accepted = null;
  }

  bool processingFor(String userId) =>
      _accepted == userId || _binding == userId;

  void complete(String userId) {
    if (_owner == userId) _owner = null;
    if (_accepted == userId) _accepted = null;
  }

  Future<void> bind({
    required String? authenticatedUserId,
    required bool markedTester,
    required Future<void> Function(String) save,
  }) async {
    final accepted = _accepted;
    _accepted = null;
    if (!markedTester || accepted == null || accepted != authenticatedUserId) {
      return;
    }
    _binding = accepted;
    try {
      await save(accepted);
      complete(accepted);
    } catch (_) {
      // Do not assume consent. Bootstrap will read the server's receipt; if
      // absent this account goes back to the same recoverable login flow.
    } finally {
      if (_binding == accepted) _binding = null;
    }
  }
}

enum TesterAiEntry { normal, waitForAuth, login }

/// The selected account's server receipt must explicitly say no before we
/// sign out. A transport failure is not a negative answer.
Future<TesterAiEntry> resolveTesterAiEntry({
  required bool enabled,
  required bool markedTester,
  required String? userId,
  required TesterAiReentry reentry,
  required bool signupChoicePending,
  required bool Function() sessionUnchanged,
  required Future<bool> Function(String) hasPermission,
  required Future<bool> Function(String) signOutLocal,
}) async {
  if (!enabled) return TesterAiEntry.normal;
  if (userId == null) {
    return reentry.needsLogin ? TesterAiEntry.login : TesterAiEntry.normal;
  }
  if (!markedTester) {
    reentry.leave();
    return TesterAiEntry.normal;
  }
  if (signupChoicePending || reentry.processingFor(userId)) {
    return TesterAiEntry.waitForAuth;
  }
  final allowed = await hasPermission(userId);
  if (!sessionUnchanged()) return TesterAiEntry.waitForAuth;
  if (allowed) {
    reentry.complete(userId);
    return TesterAiEntry.normal;
  }
  reentry.requireLogin(userId);
  if (await signOutLocal(userId)) return TesterAiEntry.login;
  reentry.complete(userId);
  return TesterAiEntry.waitForAuth;
}
