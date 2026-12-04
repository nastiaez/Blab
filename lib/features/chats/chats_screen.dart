import '../../shared/widgets/navigation/blab_app_bar.dart';
import '../../shared/widgets/actions/blab_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_svg/flutter_svg.dart';

import '../../app/theme.dart';
import '../../app/app_messenger.dart';
import '../../features/chat/widgets/chat_lifecycle_dialog.dart';
import '../../shared/models/chat.dart';
import '../../shared/services/chat_service.dart';
import '../../shared/widgets/navigation/blab_navigation_bar.dart';
import '../../l10n/l10n.dart';
import '../../shared/state/auth_state.dart';
import '../../shared/state/chat_list_state.dart';
import '../../shared/widgets/blab_icon.dart';
import '../../shared/widgets/offline_banner.dart';
import '../../shared/widgets/skeletons.dart';
import 'widgets/chat_list_tile.dart';
import '../groups/pending_group_invitations.dart';

/// PRD US-006, US-007, US-026.
class ChatsScreen extends ConsumerWidget {
  const ChatsScreen({super.key, this.preview = false});

  /// When true, always renders the empty state (used by dev preview route).
  final bool preview;

  Future<bool> _delete(
    BuildContext context,
    WidgetRef ref,
    Chat chat,
    String? viewer,
  ) async {
    final confirmed = await showChatLifecycleConfirmation(
      context,
      title: context.l10n.deleteChatQuestion,
      message: chat.isLeft
          ? context.l10n.deleteLeftChatConfirmation
          : context.l10n.deleteChatConfirmation,
      confirmLabel: context.l10n.deleteChat,
    );
    if (!confirmed ||
        !context.mounted ||
        viewer !=
            chatsViewerId(
              () => ref.read(supabaseClientProvider),
              ref.read(currentUserIdProvider),
            )) {
      return false;
    }
    try {
      await ref.read(chatListProvider.notifier).deleteChat(chat.id);
      if (!context.mounted) return false;
      // A new incoming message may already have restored the personal row.
      // Do not animate that live conversation out of the list again.
      return !(ref
              .read(visibleChatListProvider(viewer))
              .value
              ?.any((c) => c.id == chat.id) ??
          false);
    } catch (_) {
      if (context.mounted) showAppSnack(context.l10n.couldNotDeleteChat);
      return false;
    }
  }

  Future<void> _startChat(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.person_add_alt_1_outlined),
            title: Text(context.l10n.inviteFriend),
            onTap: () {
              Navigator.pop(sheetContext);
              context.push('/chats/new');
            },
          ),
          ListTile(
            leading: const Icon(Icons.group_outlined),
            title: Text(context.l10n.newGroup),
            onTap: () {
              Navigator.pop(sheetContext);
              context.push('/groups/new');
            },
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewer = preview
        ? null
        : chatsViewerId(
            () => ref.watch(supabaseClientProvider),
            ref.watch(currentUserIdProvider),
          );
    final chatsAsync = preview
        ? const AsyncData(<Chat>[])
        : ref.watch(visibleChatListProvider(viewer));
    final chats = chatsAsync.value;
    final invitationProvider = pendingGroupInvitationsProvider(viewer);
    final invitations = viewer == null
        ? const <PendingGroupInvitation>[]
        : ref.watch(invitationProvider).value ?? [];
    final hasConfirmedEmptyList =
        preview || (chats != null && chats.isEmpty && invitations.isEmpty);
    return Scaffold(
      key: ValueKey(viewer),
      resizeToAvoidBottomInset: false,
      backgroundColor: BlabColors.chatCanvas,
      appBar: BlabAppBar(
        backgroundColor: BlabColors.chatCanvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: SvgPicture.asset(
          'assets/onboarding/blab-logo-official-black.svg',
          height: 22,
        ),
      ),
      body: Column(
        children: [
          const OfflineBanner(),
          Expanded(
            child: Builder(
              builder: (context) {
                if (preview) return const ChatsEmptyState();
                // Show last-known data even during transient errors
                // (offline, token refresh, etc.) instead of collapsing
                // to the skeleton.
                if (chats == null) {
                  if (chatsAsync.isLoading) return const ChatListSkeleton();
                  return ChatsErrorState(
                    onRetry: () =>
                        ref.read(chatListProvider.notifier).refresh(),
                  );
                }
                if (chats.isEmpty && invitations.isEmpty) {
                  return const ChatsEmptyState();
                }
                return RefreshIndicator(
                  color: BlabColors.brand,
                  onRefresh: () async {
                    ref.invalidate(invitationProvider);
                    await ref.read(chatListProvider.notifier).refresh();
                  },
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: chats.length + invitations.length,
                    separatorBuilder: (context, i) => Divider(
                      height: 1,
                      indent: 76,
                      color: BlabColors.chatDivider,
                    ),
                    itemBuilder: (context, i) {
                      if (i < invitations.length) {
                        return PendingGroupInvitationTile(
                          invitation: invitations[i],
                        );
                      }
                      final c = chats[i - invitations.length];
                      return Semantics(
                        customSemanticsActions: {
                          CustomSemanticsAction(
                            label: context.l10n.deleteChat,
                          ): () =>
                              _delete(context, ref, c, viewer),
                        },
                        child: Dismissible(
                          key: ValueKey('delete-chat-${c.id}'),
                          direction: DismissDirection.endToStart,
                          confirmDismiss: (_) =>
                              _delete(context, ref, c, viewer),
                          background: Container(
                            color: BlabColors.error,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.delete_outline,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  context.l10n.deleteChat,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          child: ColoredBox(
                            color: BlabColors.chatCanvas,
                            child: ChatListTile(
                              chat: c,
                              onTap: () => context.push('/chat/${c.id}'),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: hasConfirmedEmptyList
          ? null
          : FloatingActionButton(
              shape: const CircleBorder(),
              onPressed: () => _startChat(context),
              backgroundColor: BlabColors.brand,
              foregroundColor: BlabColors.warmInk,
              tooltip: context.l10n.newChat,
              child: const BlabIcon(
                name: 'plus - 20',
                color: BlabColors.warmInk,
                size: 20,
              ),
            ),
      bottomNavigationBar: BlabNavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
          if (index != 0) context.go(index == 0 ? '/chats' : '/profile');
        },
      ),
    );
  }
}

class ChatsEmptyState extends StatelessWidget {
  const ChatsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const verticalPadding = 24.0;
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 32,
            vertical: verticalPadding,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight - (verticalPadding * 2),
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/empty-chats-friends.png',
                    width: 240,
                    height: 172,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.none,
                    excludeFromSemantics: true,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    context.l10n.noChatsYet,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: BlabColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.l10n.inviteFriendStart,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      color: BlabColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: 180,
                    child: BlabButton.account(
                      label: context.l10n.inviteFriend,
                      onPressed: () => context.push('/chats/new'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class ChatsErrorState extends StatelessWidget {
  const ChatsErrorState({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              context.l10n.couldNotLoadChats,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, color: BlabColors.error),
            ),
            const SizedBox(height: 16),
            TextButton.icon(
              key: const ValueKey('chat-list-retry'),
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text(context.l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
