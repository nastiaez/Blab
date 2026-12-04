import 'dart:async';

import 'package:blab/app/theme.dart';
import 'package:blab/features/chats/chats_screen.dart';
import 'package:blab/features/groups/pending_group_invitations.dart';
import 'package:blab/l10n/l10n.dart';
import 'package:blab/shared/services/chat_service.dart';
import 'package:blab/shared/services/local_chat_history_cache.dart';
import 'package:blab/shared/state/app_update_state.dart';
import 'package:blab/shared/state/auth_state.dart';
import 'package:blab/shared/state/chat_list_state.dart';
import 'package:blab/shared/state/connectivity_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _Identity extends Notifier<String?> {
  @override
  String? build() => 'alice';

  void set(String? id) => state = id;
}

final _observedIdentity = NotifierProvider<_Identity, String?>(_Identity.new);

typedef _Rows = List<Map<String, dynamic>>;

class _FakeAuth extends Fake implements GoTrueClient {
  String? id = 'alice';

  @override
  User? get currentUser => id == null
      ? null
      : User(
          id: id!,
          appMetadata: {},
          userMetadata: {},
          aud: 'authenticated',
          createdAt: '2026-01-01',
        );
}

class _FakeSupabase extends Fake implements SupabaseClient {
  @override
  final _FakeAuth auth = _FakeAuth();
}

class _FakeChats extends Fake implements ChatService {
  final listRequests = <Completer<_Rows>>[];
  final invitationRequests = <Completer<List<PendingGroupInvitation>>>[];

  @override
  Future<_Rows> fetchChatList() {
    final request = Completer<_Rows>();
    listRequests.add(request);
    return request.future;
  }

  @override
  Future<List<PendingGroupInvitation>> fetchPendingGroupInvitations() {
    final request = Completer<List<PendingGroupInvitation>>();
    invitationRequests.add(request);
    return request.future;
  }

  @override
  Stream<void> watchGroupInvitationChanges() => const Stream.empty();

  @override
  Stream<_Rows> watchMyMemberships() => const Stream.empty();

  @override
  Stream<void> watchChatListMessageChanges() => const Stream.empty();

  @override
  Stream<void> watchChatListTranslationChanges() => const Stream.empty();
}

_Rows _group(String name, String preview) => [
  {
    'chat_id': name,
    'chat_kind': 'group',
    'partner_name': name,
    'last_body': preview,
    'last_message_id': 'message-$name',
    'my_mode': 'normal',
    'last_at': '2026-12-04T10:00:00Z',
  },
];

List<PendingGroupInvitation> _invite(String title) => [
  PendingGroupInvitation(
    token: title,
    chatId: title,
    groupName: title,
    memberCount: 2,
    unread: false,
    createdAt: DateTime.utc(2026, 12, 4),
  ),
];

class _Harness {
  _Harness() {
    container = ProviderContainer(
      overrides: [
        supabaseClientProvider.overrideWithValue(sdk),
        authSessionProvider.overrideWith((_) => const Stream.empty()),
        appUpdateNoticeProvider.overrideWith((_) async => null),
        currentUserIdProvider.overrideWith(
          (ref) => ref.watch(_observedIdentity),
        ),
        chatServiceProvider.overrideWithValue(service),
        localChatHistoryCacheProvider.overrideWithValue(null),
        onlineProvider.overrideWith((_) => Stream.value(true)),
      ],
      retry: (_, _) => null,
    );
  }

  final sdk = _FakeSupabase();
  final service = _FakeChats();
  late final ProviderContainer container;

  void observe(String? id) =>
      container.read(_observedIdentity.notifier).set(id);

  Future<void> mount(WidgetTester tester, {int key = 0}) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: blabTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ChatsScreen(key: ValueKey(key)),
        ),
      ),
    );
    await tester.pump();
  }

  Future<void> loadAlice(WidgetTester tester) async {
    await mount(tester);
    service.listRequests.single.complete(
      _group('Alice group', 'Alice preview'),
    );
    service.invitationRequests.single.complete(_invite('Alice invitation'));
    await tester.pumpAndSettle();
    expectAlice(visible: true);
  }

  void expectAlice({required bool visible}) {
    for (final text in [
      'Alice group',
      'Alice preview',
      'Alice invitation',
      'Late Alice group',
      'Late Alice preview',
      'Late Alice invitation',
    ]) {
      expect(
        find.text(text),
        visible && !text.startsWith('Late') ? findsOneWidget : findsNothing,
      );
    }
  }

  void dispose() => container.dispose();
}

void main() {
  testWidgets('a different account never paints old chats or invitations', (
    tester,
  ) async {
    final h = _Harness();
    addTearDown(h.dispose);
    await h.loadAlice(tester);
    final lateChatRefresh = h.container
        .read(chatListProvider.notifier)
        .refresh();
    h.container.refresh(pendingGroupInvitationsProvider('alice'));
    await tester.pump();
    final lateAliceInvites = h.service.invitationRequests[1];
    final lateAliceChats = h.service.listRequests[1];

    // Model navigation outrunning the reactive auth event. The SDK is already
    // Bob, but the list notifier still has Alice's last-known value.
    h.sdk.auth.id = 'bob';
    await h.mount(tester, key: 1);
    h.expectAlice(visible: false);
    h.observe('bob');
    await tester.pump();
    await tester.pump();
    h.expectAlice(visible: false);
    final bobChats = h.service.listRequests[2];
    final bobInvites = h.service.invitationRequests.last;
    bobChats.complete(_group('Bob group', 'Bob preview'));
    await tester.pumpAndSettle();
    expect(find.text('Bob preview'), findsOneWidget);
    h.expectAlice(visible: false);

    lateAliceInvites.complete(_invite('Late Alice invitation'));
    lateAliceChats.complete(_group('Late Alice group', 'Late Alice preview'));
    await lateChatRefresh;
    await tester.pumpAndSettle();
    expect(find.text('Bob group'), findsOneWidget);
    expect(
      h.container.read(chatListProvider).value?.single.partnerName,
      'Bob group',
    );
    h.expectAlice(visible: false);

    bobInvites.complete(_invite('Bob invitation'));
    await tester.pumpAndSettle();
    expect(find.text('Bob invitation'), findsOneWidget);
    h.expectAlice(visible: false);

    h.sdk.auth.id = null;
    h.observe(null);
    await tester.pump();
    expect(find.text('Bob group'), findsNothing);
    expect(find.text('Bob preview'), findsNothing);
    expect(find.text('Bob invitation'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a new account with a failed load sees retry, not old rows', (
    tester,
  ) async {
    final h = _Harness();
    addTearDown(h.dispose);
    await h.loadAlice(tester);

    h.sdk.auth.id = 'bob';
    h.observe('bob');
    await tester.pump();
    await tester.pump();
    h.expectAlice(visible: false);
    h.service.listRequests.last.completeError(StateError('synthetic offline'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('chat-list-retry')), findsOneWidget);
    h.expectAlice(visible: false);

    await tester.tap(find.byKey(const ValueKey('chat-list-retry')));
    await tester.pump();
    h.service.listRequests.last.complete(_group('Bob group', 'Bob preview'));
    await tester.pumpAndSettle();
    expect(find.text('Bob preview'), findsOneWidget);
    h.expectAlice(visible: false);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('same account keeps its rows during reload and offline failure', (
    tester,
  ) async {
    final h = _Harness();
    addTearDown(h.dispose);
    await h.loadAlice(tester);
    h.container.refresh(chatListProvider);
    h.container.refresh(pendingGroupInvitationsProvider('alice'));
    await tester.pump();
    h.expectAlice(visible: true);
    h.service.listRequests[1].completeError(StateError('synthetic offline'));
    h.service.invitationRequests[1].completeError(
      StateError('synthetic offline'),
    );
    await tester.pumpAndSettle();
    h.expectAlice(visible: true);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
