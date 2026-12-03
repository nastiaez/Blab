import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('translation Edge Function supports browser CORS preflight', () {
    final source = File(
      'supabase/functions/translate-message/index.ts',
    ).readAsStringSync();

    expect(source, contains('if (req.method === "OPTIONS")'));
    expect(source, contains('"Access-Control-Allow-Origin": "*"'));
    expect(
      source,
      contains('authorization, x-client-info, apikey, content-type'),
    );
    expect(source, contains('"Access-Control-Allow-Methods": "POST, OPTIONS"'));
    expect(source, contains('...CORS_HEADERS'));
  });

  test('legacy translation endpoint denies AI before storing a result', () {
    final source = File(
      'supabase/functions/translate-message/index.ts',
    ).readAsStringSync();

    final denial = source.indexOf(
      'if (!deterministicUnsupported && !protectedLiteral)',
    );
    final result = source.indexOf(
      'const result = deterministicUnsupported',
      denial,
    );
    expect(denial, isNonNegative);
    expect(result, greaterThan(denial));
    final deniedBranch = source.substring(denial, result);
    expect(deniedBranch, contains('error: "translation_not_allowed"'));
    expect(deniedBranch, contains('reason: PRACTICE_AI_DENIED'));
    final handle = source.substring(source.indexOf('Deno.serve('));
    expect(handle, isNot(contains('fetchChatCompletion(')));
  });
}
