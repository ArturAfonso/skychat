

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/data/models/conversation.dart';
import 'package:skychat/app/modules/home/controllers/home_controller.dart';
import 'package:skychat/app/modules/home/widgets/sidebar/conversation_item.dart';

class ConversationList extends GetView<HomeController> {
  const ConversationList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.conversations.isEmpty) {
        return _EmptyState();
      }

      final pinned =
          controller.conversations.where((c) => c.pinned.value).toList();
      final unpinned =
          controller.conversations.where((c) => !c.pinned.value).toList();

      return ListView(
        padding: EdgeInsets.zero,
        children: [
          // ── Seção: Fixadas ──────────────────────────────────────────────
          if (pinned.isNotEmpty) ...[
            _SectionLabel(label: 'FIXADAS'),
            ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              buildDefaultDragHandles: false,
              itemCount: pinned.length,
              itemBuilder: (_, i) => _DraggableItem(
                key: ValueKey(pinned[i].id),
                index: i,
                conversation: pinned[i],
              ),
              onReorder: (oldIndex, newIndex) => controller.reorderConversation(
                oldIndex,
                newIndex,
                inPinned: true,
              ),
            ),
            if (unpinned.isNotEmpty)
              const Divider(height: 16, color: SkyColors.border),
          ],

          // ── Seção: Recentes ─────────────────────────────────────────────
          if (unpinned.isNotEmpty) ...[
            if (pinned.isNotEmpty) _SectionLabel(label: 'RECENTES'),
            ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              buildDefaultDragHandles: false,
              itemCount: unpinned.length,
              itemBuilder: (_, i) => _DraggableItem(
                key: ValueKey(unpinned[i].id),
                index: i,
                conversation: unpinned[i],
              ),
              onReorder: (oldIndex, newIndex) => controller.reorderConversation(
                oldIndex,
                newIndex,
                inPinned: false,
              ),
            ),
          ],
        ],
      );
    });
  }
}

// ── Item arrastável (handle lateral) ─────────────────────────────────────────
class _DraggableItem extends StatelessWidget {
  const _DraggableItem({
    super.key,
    required this.index,
    required this.conversation,
  });

  final int index;
  final Conversation conversation;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: ConversationItem(conversation: conversation)),
        ReorderableDragStartListener(
          index: index,
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Icon(Icons.drag_indicator, size: 14, color: SkyColors.mutedForeground),
          ),
        ),
      ],
    );
  }
}

// ── Label de seção ─────────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 4, top: 2),
      child: Text(
        label,
        style: SkyTextStyles.mono(
          fontSize: 10,
          color: SkyColors.mutedForeground,
        ),
      ),
    );
  }
}

// ── Estado vazio ───────────────────────────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const SizedBox(height: 32),
        Icon(
          Icons.chat_bubble_outline,
          color: SkyColors.mutedForeground.withValues(alpha: 0.4),
          size: 36,
        ),
        const SizedBox(height: 10),
        Text(
          'NENHUMA CONVERSA',
          style: SkyTextStyles.mono(
            fontSize: 15,
            color: SkyColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Inicie uma nova conversa',
          style: SkyTextStyles.body(
            fontSize: 15,
            color: SkyColors.mutedForeground,
          ),
        ),
      ],
    );
  }
}
