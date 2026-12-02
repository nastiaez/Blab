import 'dart:convert';

import 'package:blab/shared/services/chat_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'stream_chat_session_test.dart' show createClient, identify, alice, bob;

Map<String, dynamic> row(String id, String? type, {String? reply}) => {
  'id': id,
  'chat_id': 'group',
  'sender_id': bob,
  'body': id == 'text' ? '@Alice, hello.' : id,
  'message_type': type,
  'created_at': '2026-12-02T15:00:00Z',
  'reply_to': ?reply,
  if (id == 'text')
    'mentions': [
      {'userId': alice, 'label': 'Alice', 'start': 0},
    ],
};

http.Response data(http.Request request, Object value) => http.Response(
  jsonEncode(value),
  200,
  request: request,
  headers: {'content-type': 'application/json'},
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('plain text and join notices send no attachment request', () async {
    final requests = <String>[];
    final client = createClient((request) async {
      final table = request.url.pathSegments.last;
      requests.add(table);
      if (table == 'messages') {
        return data(request, [
          row('text', 'text'),
          row('join', 'group_joined'),
        ]);
      }
      if (table == 'profiles') {
        return data(request, [
          {'id': alice, 'display_name': 'Alice'},
          {'id': bob, 'display_name': 'Bob'},
        ]);
      }
      fail('Unexpected transport request: $table');
    });
    addTearDown(client.dispose);
    await identify(client, alice);
    final result = await ChatService(client).fetchMessages('group');
    expect(requests, ['messages', 'profiles']);
    final text = result.singleWhere((message) => message.id == 'text');
    expect(text.senderName, 'Bob');
    expect(text.mentions.single.userId, alice);
    expect(text.attachment, isNull);
  });

  test(
    'images, quoted images, and legacy rows still request attachments',
    () async {
      final requestedIds = <String>[];
      final client = createClient((request) async {
        final table = request.url.pathSegments.last;
        if (table == 'messages') {
          if (request.url.queryParameters.containsKey('id')) {
            return data(request, [row('outside', 'image')]);
          }
          return data(request, [
            row('text', 'text', reply: 'outside'),
            row('picture', 'image'),
            row('legacy', null),
            row('join', 'group_joined'),
          ]);
        }
        if (table == 'profiles') {
          return data(request, [
            {'id': alice, 'display_name': 'Alice'},
            {'id': bob, 'display_name': 'Bob'},
          ]);
        }
        if (table == 'message_attachments') {
          final filter = request.url.queryParameters['message_id']!;
          requestedIds.addAll(
            RegExp(r'[^(),]+')
                .allMatches(filter)
                .skip(1)
                .map((match) => match[0]!.replaceAll('"', '')),
          );
          return data(request, [
            for (final id in requestedIds)
              {
                'id': '$id-attachment',
                'message_id': id,
                'chat_id': 'group',
                'storage_bucket': 'legacy-fixture',
                'storage_path': '$id.png',
                'mime_type': 'image/png',
                'byte_size': 1,
              },
          ]);
        }
        fail('Unexpected transport request: $table');
      });
      addTearDown(client.dispose);
      await identify(client, alice);
      final result = await ChatService(client).fetchMessages('group');
      expect(requestedIds, unorderedEquals(['picture', 'legacy', 'outside']));
      final byId = {for (final message in result) message.id: message};
      expect(byId['text']!.replyTo!.attachment!.id, 'outside-attachment');
      expect(byId['picture']!.attachment!.id, 'picture-attachment');
      expect(byId['legacy']!.attachment!.id, 'legacy-attachment');
    },
  );
}
