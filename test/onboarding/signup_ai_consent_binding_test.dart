import 'package:blab/shared/data/signup_ai_consent.dart';
import 'package:blab/shared/state/chat_ai_consent.dart';
import 'package:blab/shared/state/signup_ai_consent_intent.dart';
import 'package:blab/shared/state/signup_ai_notice_consent.dart';
import 'package:flutter_test/flutter_test.dart';

const _userId = '11111111-1111-1111-1111-111111111111';

class _FakeConsent implements ChatAiConsentService {
  _FakeConsent({this.practice = false, this.noticeVersion, this.readError});

  final bool practice;
  final int? noticeVersion;
  final Object? readError;
  final List<String> calls = [];

  @override
  Future<ChatAiConsent> read(String userId) async {
    calls.add('read:$userId');
    if (readError != null) throw readError!;
    return ChatAiConsent(
      practice: practice,
      translation: practice,
      noticeVersion: noticeVersion,
    );
  }

  @override
  Future<ChatAiConsent> setPractice(String userId, bool allowed) async {
    calls.add('setPractice:$userId:$allowed');
    return ChatAiConsent(practice: allowed, translation: false);
  }
}

class _FakeNotice implements SignupAiNoticeService {
  _FakeNotice({this.error});

  final Object? error;
  final List<String> accepted = [];

  @override
  Future<void> accept(
    String userId, {
    required int noticeVersion,
    required bool includeTranslation,
  }) async {
    accepted.add('$userId:v$noticeVersion:translation=$includeTranslation');
    if (error != null) throw error!;
  }
}

void main() {
  group('SignupAiConsentIntent', () {
    test('starts empty and records an acceptance', () {
      final intent = SignupAiConsentIntent();
      expect(intent.accepted, isFalse);
      intent.record();
      expect(intent.accepted, isTrue);
    });

    test('consume hands over once and then stays empty', () {
      final intent = SignupAiConsentIntent()..record();
      expect(intent.consume(), isTrue);
      expect(intent.consume(), isFalse);
      expect(intent.accepted, isFalse);
    });

    test('clear drops a pending acceptance', () {
      final intent = SignupAiConsentIntent()..record();
      intent.clear();
      expect(intent.consume(), isFalse);
    });
  });

  group('bindSignupAiConsent', () {
    test('without an acceptance nothing is read or written', () async {
      final consent = _FakeConsent();
      final notice = _FakeNotice();
      await bindSignupAiConsent(
        intent: SignupAiConsentIntent(),
        consent: consent,
        notice: notice,
        userId: _userId,
      );
      expect(consent.calls, isEmpty);
      expect(notice.accepted, isEmpty);
    });

    test('an acceptance is recorded for the account that signed in', () async {
      final consent = _FakeConsent();
      final notice = _FakeNotice();
      await bindSignupAiConsent(
        intent: SignupAiConsentIntent()..record(),
        consent: consent,
        notice: notice,
        userId: _userId,
      );
      expect(consent.calls, ['read:$_userId']);
      expect(notice.accepted, [
        '$_userId:v$kSignupAiNoticeVersion:translation=true',
      ]);
    });

    test('an account that already agreed is never touched', () async {
      final consent = _FakeConsent(practice: true, noticeVersion: 3);
      final notice = _FakeNotice();
      final intent = SignupAiConsentIntent()..record();
      await bindSignupAiConsent(
        intent: intent,
        consent: consent,
        notice: notice,
        userId: _userId,
      );
      expect(notice.accepted, isEmpty);
      // The acceptance is consumed either way: it can never bind later.
      expect(intent.accepted, isFalse);
    });

    test('a legacy receipt does not count as an all-chat agreement', () async {
      final notice = _FakeNotice();
      await bindSignupAiConsent(
        intent: SignupAiConsentIntent()..record(),
        consent: _FakeConsent(practice: true, noticeVersion: 2),
        notice: notice,
        userId: _userId,
      );
      expect(notice.accepted, ['$_userId:v3:translation=true']);
    });

    test('a failed write does not replay and does not throw', () async {
      final notice = _FakeNotice(error: StateError('write failed'));
      final intent = SignupAiConsentIntent()..record();
      await bindSignupAiConsent(
        intent: intent,
        consent: _FakeConsent(),
        notice: notice,
        userId: _userId,
      );
      expect(notice.accepted, hasLength(1));
      expect(intent.accepted, isFalse);
    });

    test('a failed read grants nothing', () async {
      final notice = _FakeNotice();
      await bindSignupAiConsent(
        intent: SignupAiConsentIntent()..record(),
        consent: _FakeConsent(readError: StateError('read failed')),
        notice: notice,
        userId: _userId,
      );
      expect(notice.accepted, isEmpty);
    });

    test('one acceptance cannot bind twice', () async {
      final notice = _FakeNotice();
      final intent = SignupAiConsentIntent()..record();
      final consent = _FakeConsent();
      await bindSignupAiConsent(
        intent: intent,
        consent: consent,
        notice: notice,
        userId: _userId,
      );
      await bindSignupAiConsent(
        intent: intent,
        consent: consent,
        notice: notice,
        userId: '22222222-2222-2222-2222-222222222222',
      );
      expect(notice.accepted, hasLength(1));
      expect(notice.accepted.single, startsWith('$_userId:'));
    });

    test('legacy recipient translation can be left out', () async {
      final notice = _FakeNotice();
      await bindSignupAiConsent(
        intent: SignupAiConsentIntent()..record(),
        consent: _FakeConsent(),
        notice: notice,
        userId: _userId,
        noticeVersion: 2,
        includeTranslation: false,
      );
      expect(notice.accepted, ['$_userId:v2:translation=false']);
    });
  });
}
