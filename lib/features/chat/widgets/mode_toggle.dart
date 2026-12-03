/// Per-chat state adapter for the reusable Material mode control.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/chat.dart';
import '../state/chat_state.dart';
import 'word_popup.dart';
import 'chat_mode_toggle.dart';

const double kNormalModeToggleWidth = 129;
const double kPracticeModeToggleWidth = 129;

class ModeToggle extends ConsumerStatefulWidget {
  const ModeToggle({
    super.key,
    required this.chatId,
    this.onBeforeToggle,
    this.onModeChanged,
    this.confirmPractice,
    this.displayMode,
    this.enabled = true,
    this.compact = false,
  });
  final String chatId;
  final bool enabled;
  final bool compact;
  final VoidCallback? onBeforeToggle;
  final ValueChanged<ChatMode>? onModeChanged;
  final Future<bool> Function()? confirmPractice;
  final ChatMode? displayMode;

  @override
  ConsumerState<ModeToggle> createState() => _ModeToggleState();
}

class _ModeToggleState extends ConsumerState<ModeToggle> {
  bool _confirming = false;

  @override
  Widget build(BuildContext context) => BlabChatModeToggle.segmented(
    compact: widget.compact,
    practice:
        (widget.displayMode ?? ref.watch(chatModeProvider(widget.chatId))) ==
        ChatMode.practice,
    onChanged: widget.enabled ? (_) => _toggle() : null,
  );

  Future<void> _toggle() async {
    if (_confirming) return;
    final rawMode = chatModeProvider(widget.chatId);
    final current = widget.displayMode ?? ref.read(rawMode);
    final next = current == ChatMode.practice
        ? ChatMode.normal
        : ChatMode.practice;
    final confirm = widget.confirmPractice;
    if (next == ChatMode.practice && confirm != null) {
      _confirming = true;
      try {
        final allowed = await confirm();
        if (!mounted) return;
        if (!allowed) {
          // Clear a remembered Practice mode too, without triggering the
          // Normal-mode tip or changing the current conversation.
          if (ref.read(rawMode) != ChatMode.normal) {
            await ref.read(rawMode.notifier).set(ChatMode.normal);
          }
          return;
        }
      } finally {
        _confirming = false;
      }
    }
    widget.onBeforeToggle?.call();
    ref.read(chatModeResetSignalProvider(widget.chatId).notifier).bump();
    dismissWordPopup();
    final persistence = ref.read(rawMode.notifier).set(next);
    widget.onModeChanged?.call(next);
    await persistence;
  }
}
