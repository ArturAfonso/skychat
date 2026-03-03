import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/data/models/conversation.dart';
import 'package:skychat/app/modules/home/controllers/home_controller.dart';

class ConversationItem extends StatefulWidget {
  const ConversationItem({super.key, required this.conversation});

  final Conversation conversation;

  @override
  State<ConversationItem> createState() => _ConversationItemState();
}

class _ConversationItemState extends State<ConversationItem> {
  bool _hovered = false;
  final _menuKey = GlobalKey();

  void _showMenu(HomeController ctrl) {
    final isPinned = widget.conversation.pinned.value;

    // Calcula a posição real do botão ⋮ na tela
    final renderBox =
        _menuKey.currentContext?.findRenderObject() as RenderBox?;
    final overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox?;

    RelativeRect position = RelativeRect.fill;
    if (renderBox != null && overlay != null) {
      final btnOffset = renderBox.localToGlobal(Offset.zero, ancestor: overlay);
      final btnSize = renderBox.size;
      position = RelativeRect.fromLTRB(
        btnOffset.dx,                          // alinha à esquerda do botão
        btnOffset.dy + btnSize.height,         // logo abaixo do botão
        overlay.size.width - btnOffset.dx - btnSize.width, // margem direita
        0,
      );
    }

    showMenu<String>(
      context: context,
      color: SkyColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: SkyColors.border),
      ),
      position: position,
      items: [
        PopupMenuItem(
          value: 'pin',
          child: Row(
            children: [
              Icon(
                isPinned ? Icons.push_pin : Icons.push_pin_outlined,
                size: 15,
                color: isPinned ? SkyColors.primary : SkyColors.chrome,
              ),
              const SizedBox(width: 10),
              Text(
                isPinned ? 'Desafixar' : 'Fixar no topo',
                style: SkyTextStyles.body(fontSize: 13, color: SkyColors.foreground),
              ),
            ],
          ),
        ),
        const PopupMenuDivider(height: 1),
        PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              const Icon(Icons.delete_outline, size: 15, color: SkyColors.destructive),
              const SizedBox(width: 10),
              Text(
                'Excluir',
                style: SkyTextStyles.body(fontSize: 13, color: SkyColors.destructive),
              ),
            ],
          ),
        ),
      ],
    ).then((value) {
      if (value == 'pin') ctrl.togglePin(widget.conversation);
      if (value == 'delete') ctrl.confirmDeleteConversation(widget.conversation);
    });
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<HomeController>();

    return Obx(() {
      final isActive = ctrl.activeConversation.value?.id == widget.conversation.id;
      final isPinned = widget.conversation.pinned.value;

      return MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () => ctrl.selectConversation(widget.conversation),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            margin: const EdgeInsets.only(bottom: 2),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: isActive
                  ? SkyColors.primary.withValues(alpha: 0.12)
                  : _hovered
                      ? SkyColors.secondary
                      : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: isActive
                    ? SkyColors.primary.withValues(alpha: 0.4)
                    : Colors.transparent,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                // Ícone de pin (quando fixada) ou ícone de chat
                Icon(
                  isPinned ? Icons.push_pin : Icons.chat_bubble_outline,
                  size: 13,
                  color: isPinned
                      ? SkyColors.primary.withValues(alpha: 0.8)
                      : isActive
                          ? SkyColors.primary
                          : SkyColors.mutedForeground,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Obx(
                    () => Text(
                      widget.conversation.title.value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: SkyTextStyles.body(
                        fontSize: 13,
                        color: isActive ? SkyColors.foreground : SkyColors.chrome,
                      ),
                    ),
                  ),
                ),
                // Botão ⋮ — visível apenas no hover ou item ativo
                AnimatedOpacity(
                  opacity: _hovered || isActive ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 150),
                  child: GestureDetector(
                    key: _menuKey,
                    onTap: () => _showMenu(ctrl),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: Icon(
                        Icons.more_vert,
                        size: 15,
                        color: SkyColors.mutedForeground,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

