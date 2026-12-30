import 'package:blab/shared/state/tester_ai_reentry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late TesterAiReentry state;
  late List<String> operations;
  late bool allowed;
  late bool sameSession;
  late bool failRead;

  setUp(() {
    state = TesterAiReentry();
    operations = [];
    allowed = false;
    sameSession = true;
    failRead = false;
  });

  Future<TesterAiEntry> resolve({
    bool enabled = true,
    bool tester = true,
    String? id = 'tester',
  }) => resolveTesterAiEntry(
    enabled: enabled,
    markedTester: tester,
    userId: id,
    reentry: state,
    signupChoicePending: false,
    sessionUnchanged: () => sameSession,
    hasPermission: (id) async {
      operations.add('read:$id');
      if (failRead) throw StateError('offline');
      return allowed;
    },
    signOutLocal: (id) async {
      operations.add('logout:$id');
      return true;
    },
  );

  Future<void> bind(String id, {bool tester = true, bool fail = false}) =>
      state.bind(
        authenticatedUserId: id,
        markedTester: tester,
        save: (owner) async {
          operations.add('save:$owner');
          if (fail) throw StateError('offline');
          allowed = true;
        },
      );

  test(
    'ordinary login and disabled rollout do not check or sign out',
    () async {
      expect(await resolve(tester: false), TesterAiEntry.normal);
      expect(await resolve(enabled: false), TesterAiEntry.normal);
      expect(await resolve(id: null), TesterAiEntry.normal);
      expect(operations, isEmpty);
    },
  );

  test('approved tester stays signed in', () async {
    allowed = true;
    expect(await resolve(), TesterAiEntry.normal);
    expect(operations, ['read:tester']);
  });

  test(
    'unapproved tester signs out, accepts, and never needs tick again',
    () async {
      expect(await resolve(), TesterAiEntry.login);
      expect(await resolve(id: null), TesterAiEntry.login);
      state.choose();
      expect(await resolve(), TesterAiEntry.waitForAuth);
      await bind('tester');
      await bind('tester');
      expect(await resolve(), TesterAiEntry.normal);
      expect(await resolve(id: null), TesterAiEntry.normal);
      expect(operations, [
        'read:tester',
        'logout:tester',
        'save:tester',
        'read:tester',
      ]);
    },
  );

  test(
    'checkbox does not grant consent to a different or unmarked account',
    () async {
      await resolve();
      state.choose();
      await bind('another');
      await bind('tester');
      state.choose();
      await bind('tester', tester: false);
      expect(operations, ['read:tester', 'logout:tester']);
      expect(state.needsLogin, isTrue);
    },
  );

  test('cancelled or failed acceptance does not unlock the account', () async {
    await resolve();
    state.choose();
    state.discardChoice();
    await bind('tester');
    state.choose();
    await bind('tester', fail: true);
    expect(await resolve(), TesterAiEntry.login);
    expect(operations, [
      'read:tester',
      'logout:tester',
      'save:tester',
      'read:tester',
      'logout:tester',
    ]);
  });

  test(
    'unavailable receipt or changed account never triggers logout',
    () async {
      failRead = true;
      await expectLater(resolve(), throwsStateError);
      failRead = false;
      sameSession = false;
      expect(await resolve(), TesterAiEntry.waitForAuth);
      expect(operations, ['read:tester', 'read:tester']);
      expect(state.needsLogin, isFalse);
    },
  );
}
