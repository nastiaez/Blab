import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../shared/state/auth_state.dart';
import '../../shared/state/chat_list_state.dart';
import '../../shared/services/chat_service.dart';
import '../../shared/models/chat.dart';
import '../../shared/data/languages.dart';
import '../chats/widgets/chat_list_tile.dart';

final groupInvitationChangesProvider = StreamProvider<int>((ref) {
  if (ref.watch(currentUserIdProvider) == null) return const Stream.empty();
  var revision = 0;
  return ref
      .watch(chatServiceProvider)
      .watchGroupInvitationChanges()
      .map((_) => ++revision);
});

final pendingGroupInvitationsProvider = FutureProvider.autoDispose
    .family<List<PendingGroupInvitation>, String?>((ref, viewer) async {
      String? activeViewer() => chatsViewerId(
        () => ref.read(supabaseClientProvider),
        ref.read(currentUserIdProvider),
      );
      ref.watch(currentUserIdProvider);
      if (viewer == null || viewer != activeViewer()) return [];
      ref.watch(groupInvitationChangesProvider);
      final invitations = await ref
          .watch(chatServiceProvider)
          .fetchPendingGroupInvitations();
      return ref.mounted && viewer == activeViewer() ? invitations : [];
    });

class PendingGroupInvitationTile extends StatelessWidget {
  const PendingGroupInvitationTile({super.key, required this.invitation});
  final PendingGroupInvitation invitation;
  @override
  Widget build(BuildContext context) {
    final language = kBlabLanguages.first;
    return ChatListTile(
      invitation: true,
      chat: Chat(
        id: invitation.chatId,
        partnerName: invitation.groupName,
        partnerInitial: invitation.groupName.isEmpty
            ? '?'
            : invitation.groupName[0],
        learningLanguage: language,
        mode: ChatMode.normal,
        partnerNativeLanguage: language,
        partnerLearningLanguage: language,
        lastMessage: '',
        lastMessageTranslation: '',
        timestamp: invitation.createdAt,
        unreadCount: invitation.unread ? 1 : 0,
        kind: ChatKind.group,
      ),
      onTap: () => context.push(
        '/group-invite/${Uri.encodeComponent(invitation.token)}',
      ),
    );
  }
}
