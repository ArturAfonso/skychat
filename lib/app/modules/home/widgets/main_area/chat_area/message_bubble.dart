import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mdi_icons/flutter_mdi_icons.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/data/models/chat_message.dart';
import 'package:skychat/app/modules/home/widgets/main_area/chat_area/avatar_messabe_bubble.dart';
import 'package:skychat/app/modules/home/widgets/main_area/chat_area/bubble_body.dart';
import 'package:skychat/app/modules/home/widgets/main_area/chat_area/bubble_head_chat.dart';

class MessageBubble extends StatefulWidget {
  final ChatMessage message;

  const MessageBubble({super.key, required this.message});

  @override
  State<MessageBubble> createState() => _MessageBubbleState();
}

class _MessageBubbleState extends State<MessageBubble> {
  bool _hovered = false;

  bool get _isUser => widget.message.role == MessageRole.user;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          // Mensagens do user ficam alinhadas à direita
          mainAxisAlignment:
              _isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            if (!_isUser) ...[
              Avatar(isUser: false),
              const SizedBox(width: 12),
            ],
            Flexible(
              child: Column(
                crossAxisAlignment: _isUser
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  // ── Cabeçalho: nome + timestamp + botão copiar ──
                  BubbleHeader(
                    isUser: _isUser,
                    timestamp: widget.message.timestamp,
                    showCopy: _hovered && !widget.message.isLoading,
                    text: widget.message.text,
                  ),
                  const SizedBox(height: 6),
                  // ── Corpo da mensagem ──
                  BubbleBody(message: widget.message, isUser: _isUser),
                ],
              ),
            ),
            if (_isUser) ...[
              const SizedBox(width: 12),
              Avatar(isUser: true),
            ],
          ],
        ),
      ),
    );
  }
}
