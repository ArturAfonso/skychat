

// ─── Cabeçalho da bolha ───────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:skychat/app/core/shared/widgets/copy_buttom_widget.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

class BubbleHeader extends StatelessWidget {
  final bool isUser;
  final DateTime timestamp;
  final bool showCopy;
  final String text;

  const BubbleHeader({super.key, 
    required this.isUser,
    required this.timestamp,
    required this.showCopy,
    required this.text,
  });

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    final name = isUser ? 'VOCÊ' : 'SKYNET';
    final nameColor = isUser ? SkyColors.chrome : SkyColors.primary;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Em mensagens do user, timestamp vem antes do nome
        if (isUser) ...[
          AnimatedOpacity(
            opacity: showCopy ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 150),
            child: CopyButton(text: text),
          ),
          const SizedBox(width: 8),
          Text(
            _formatTime(timestamp),
            style: SkyTextStyles.mono(
                fontSize: 14, color: SkyColors.mutedForeground),
          ),
          const SizedBox(width: 8),
          Text(
            name,
            style: SkyTextStyles.mono(fontSize: 14, color: nameColor),
          ),
        ] else ...[
          Text(
            name,
            style: SkyTextStyles.mono(fontSize: 14, color: nameColor),
          ),
          const SizedBox(width: 8),
          Text(
            _formatTime(timestamp),
            style: SkyTextStyles.mono(
                fontSize: 14, color: SkyColors.mutedForeground),
          ),
          const SizedBox(width: 8),
          AnimatedOpacity(
            opacity: showCopy ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 150),
            child: CopyButton(text: text),
          ),
        ],
      ],
    );
  }
}