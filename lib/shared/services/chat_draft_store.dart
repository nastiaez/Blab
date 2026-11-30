import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../data/local_storage_keys.dart';
import '../models/message_mention.dart';

/// The new-message composer only: no reply target, attachments or edits.
typedef ChatDraft = ({String text, List<MessageMention> mentions});

class ChatDraftStore {
  ChatDraftStore({required this.userId, required String chatId})
    : _key = chatDraftStorageKey(userId: userId, chatId: chatId);

  final String userId;
  final String _key;
  static final _writes = <String, Future<void>>{};

  static final _erasedOwners = <String>{};

  /// Block further composer writes for a confirmed deletion, and drain any
  /// already queued writes before the preference keys are enumerated.
  static Future<void> prepareAccountErasure(String? owner) async {
    if (owner != null) _erasedOwners.add(owner);
    await Future.wait(
      _writes.entries
          .where(
            (entry) =>
                owner == null ||
                entry.key.startsWith('$kChatDraftKeyPrefix$owner:'),
          )
          .map((entry) => entry.value),
    );
  }

  Future<ChatDraft?> read() async {
    try {
      await _writes[_key];
      final preferences = await SharedPreferences.getInstance();
      if (_erasedOwners.contains(userId)) return null;
      final raw = preferences.getString(_key);
      if (raw == null) return null;
      final json = jsonDecode(raw);
      if (json is! Map || json['text'] is! String) return null;
      final text = json['text'] as String;
      if (text.isEmpty) return null;
      return (
        text: text,
        mentions: MessageMention.parse(json['mentions'], text),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> save(ChatDraft draft) {
    if (_erasedOwners.contains(userId)) return Future<void>.value();
    final payload = draft.text.isEmpty
        ? null
        : jsonEncode({
            'text': draft.text,
            'mentions': draft.mentions
                .map((mention) => mention.toJson())
                .toList(),
          });
    final write = (_writes[_key] ?? Future<void>.value()).then((_) async {
      try {
        final preferences = await SharedPreferences.getInstance();
        if (payload == null) {
          await preferences.remove(_key);
        } else {
          await preferences.setString(_key, payload);
        }
      } catch (_) {
        // Device storage errors must not stop typing or sending.
      }
    });
    _writes[_key] = write;
    return write.whenComplete(() {
      if (identical(_writes[_key], write)) _writes.remove(_key);
    });
  }
}
