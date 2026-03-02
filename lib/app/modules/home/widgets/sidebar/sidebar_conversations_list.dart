

import 'package:flutter/material.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

class ConversationList extends StatelessWidget {
  const ConversationList({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: usar Obx para alternar entre lista e estado vazio
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const SizedBox(height: 32),
        Icon(Icons.chat_bubble_outline,
            color: SkyColors.mutedForeground.withValues(alpha: 0.4), size: 36),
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