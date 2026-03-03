
// ─── Divider de data/hora entre blocos — disponível para uso futuro ──────────
// ignore: unused_element
import 'package:flutter/material.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

class DateDivider extends StatelessWidget {
  final String label;

  const DateDivider({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      child: Row(
        children: [
          const Expanded(child: Divider(color: SkyColors.border)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              label,
              style: SkyTextStyles.mono(
                  fontSize: 15, color: SkyColors.mutedForeground),
            ),
          ),
          const Expanded(child: Divider(color: SkyColors.border)),
        ],
      ),
    );
  }
}