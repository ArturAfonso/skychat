import 'package:flutter/material.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/data/models/chat_message.dart';
import 'package:skychat/app/modules/home/widgets/main_area/chat_area/indicator_typing_widget.dart';

class BubbleBody extends StatelessWidget {
  final ChatMessage message;
  final bool isUser;

  const BubbleBody({super.key, required this.message, required this.isUser});
  @override
  Widget build(BuildContext context) {
    if (message.isLoading) return const TypingIndicator();

    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * 0.60,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isUser ? SkyColors.secondary : SkyColors.card,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(12),
          topRight: const Radius.circular(12),
          bottomLeft: Radius.circular(isUser ? 12 : 2),
          bottomRight: Radius.circular(isUser ? 2 : 12),
        ),
        border: Border.all(
          color: isUser ? SkyColors.border : SkyColors.primary.withValues(alpha: 0.3),
        ),
      ),
      child: SelectableText(
        message.text,
        style: SkyTextStyles.body(
          fontSize: 14,
          color: SkyColors.foreground,
        ),
      ),
    );
  }
}