import 'package:blab/app/router.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('classifies recovery and email-change callback URIs', () {
    expect(
      classifyAuthCallbackUri('blab://auth/reset?code=valid'),
      AuthCallbackRoute.passwordRecovery,
    );
    expect(
      classifyAuthCallbackUri('blab://auth/email-changed?code=valid'),
      AuthCallbackRoute.emailChange,
    );
    expect(
      classifyAuthCallbackUri('blab://i/invite-token'),
      AuthCallbackRoute.none,
    );
  });

  test(
    'valid recovery callbacks exchange before opening password reset',
    () async {
      final uri = Uri.parse('blab://auth/reset?code=valid');
      Uri? exchanged;

      final resolution = await resolveAuthCallbackUri(
        uri,
        exchange: (value) async => exchanged = value,
      );

      expect(exchanged, uri);
      expect(resolution, AuthCallbackResolution.passwordRecovery);
    },
  );

  test('failed recovery exchange opens the invalid-link destination', () async {
    final resolution = await resolveAuthCallbackUri(
      Uri.parse('blab://auth/reset?code=expired'),
      exchange: (_) async => throw StateError('expired'),
    );

    expect(resolution, AuthCallbackResolution.passwordRecoveryInvalid);
  });

  test('non-auth links are ignored without attempting an exchange', () async {
    var exchangeCalls = 0;

    final resolution = await resolveAuthCallbackUri(
      Uri.parse('blab://i/invite-token'),
      exchange: (_) async => exchangeCalls++,
    );

    expect(exchangeCalls, 0);
    expect(resolution, AuthCallbackResolution.none);
  });

  test(
    'reopening a rejected reset link shows the error without exchanging again',
    () async {
      final guard = AuthCallbackGuard();
      final uri = Uri.parse('blab://auth/reset?code=expired');
      var exchanges = 0;
      Future<void> reject(Uri _) async {
        exchanges++;
        throw StateError('expired');
      }

      expect(
        await guard.resolve(uri, exchange: reject),
        AuthCallbackResolution.passwordRecoveryInvalid,
      );
      expect(
        await guard.resolve(uri, exchange: reject),
        AuthCallbackResolution.passwordRecoveryInvalid,
      );
      expect(exchanges, 1);
    },
  );

  test(
    'ignores a duplicate during and after a successful reset exchange',
    () async {
      final guard = AuthCallbackGuard();
      final uri = Uri.parse('blab://auth/reset?code=valid');
      var exchanges = 0;
      Future<void> exchange(Uri _) async {
        exchanges++;
      }

      final first = guard.resolve(uri, exchange: exchange);
      expect(
        await guard.resolve(uri, exchange: exchange),
        AuthCallbackResolution.none,
      );
      expect(await first, AuthCallbackResolution.passwordRecovery);
      expect(
        await guard.resolve(uri, exchange: exchange),
        AuthCallbackResolution.none,
      );
      expect(exchanges, 1);
    },
  );

  test('email-change duplicates do not exchange or route twice', () async {
    final guard = AuthCallbackGuard();
    final uri = Uri.parse('blab://auth/email-changed?code=valid');
    var exchanges = 0;
    Future<void> exchange(Uri _) async {
      exchanges++;
    }

    expect(
      await guard.resolve(uri, exchange: exchange),
      AuthCallbackResolution.emailChange,
    );
    expect(
      await guard.resolve(uri, exchange: exchange),
      AuthCallbackResolution.none,
    );
    expect(exchanges, 1);
  });
}
