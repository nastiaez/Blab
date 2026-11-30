import 'package:blab/shared/services/chat_draft_store.dart';
import 'package:blab/shared/data/local_storage_keys.dart';
import 'package:blab/shared/models/message_mention.dart';
import 'package:blab/shared/services/local_account_data_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  ChatDraftStore store({String user = 'alice', String chat = 'one'}) =>
      ChatDraftStore(userId: user, chatId: chat);

  test(
    'reopening restores exact text and selected mention identities',
    () async {
      const mention = MessageMention(userId: 'bob', label: 'Bob', start: 2);
      const text = '  @Bob 👋\none more thing  ';
      await store().save((text: text, mentions: [mention]));
      final draft = await store().read();
      expect(draft?.text, text);
      expect(draft?.mentions.single.toJson(), mention.toJson());
      expect(await store(chat: 'two').read(), isNull);
      expect(await store(user: 'bob').read(), isNull);
    },
  );

  test(
    'reopening waits for prior writes and an empty draft removes it',
    () async {
      final first = store().save((text: 'earlier', mentions: []));
      final second = store().save((text: 'latest', mentions: []));
      expect((await store().read())?.text, 'latest');
      final clear = store().save((text: '', mentions: []));
      expect(await store().read(), isNull);
      await Future.wait([first, second, clear]);
    },
  );

  test('account deletion removes only the deleted account’s drafts', () async {
    const deletedUser = 'deleted-user';
    await store(user: 'bob').save((text: 'other account', mentions: []));
    final queued = store(
      user: deletedUser,
    ).save((text: 'private', mentions: []));
    await LocalAccountDataStore(
      clearNotifications: () async {},
    ).clearForOwner(deletedUser);
    await queued;
    await store(
      user: deletedUser,
    ).save((text: 'stale composer update', mentions: []));
    expect(await store(user: deletedUser).read(), isNull);
    final prefs = await SharedPreferences.getInstance();
    expect(
      prefs.containsKey(
        chatDraftStorageKey(userId: deletedUser, chatId: 'one'),
      ),
      isFalse,
    );
    expect((await store(user: 'bob').read())?.text, 'other account');
  });

  test('broken stored data does not stop the composer opening', () async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      chatDraftStorageKey(userId: 'alice', chatId: 'one'),
      '{',
    );
    expect(await store().read(), isNull);
  });
}
