


import 'package:flutter/material.dart';
import 'package:skychat/app/core/shared/widgets/pulsing_text.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

class ConnectionInfo extends StatelessWidget {
  const ConnectionInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _infoRow(Icons.bolt, 'CONEXÃO: LLM LOCAL (LM STUDIO / OLLAMA)'),
        const SizedBox(height: 4),
        _infoRow(Icons.circle, '',widgetText: PulsingText(

          text:'STATUS: AGUARDANDO INSTRUÇÕES HUMANAS',
          style: SkyTextStyles.mono(
              fontSize: 14, color: SkyColors.mutedForeground),
        ) ,
            iconColor: SkyColors.primary),
      ],
    );
  }

  Widget _infoRow(IconData icon, String? label,
      {Color iconColor = SkyColors.mutedForeground, Widget? widgetText}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: iconColor),
        const SizedBox(width: 6),
       widgetText ?? Text(
          label ?? '-',
          style: SkyTextStyles.mono(
              fontSize: 14, color: SkyColors.mutedForeground),
        ),
      ],
    );
  }
}