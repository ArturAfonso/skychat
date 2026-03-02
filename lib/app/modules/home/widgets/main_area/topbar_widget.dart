

import 'package:flutter/material.dart';
import 'package:skychat/app/core/shared/widgets/pulsing_text.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: SkyColors.border)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'SKYCHAT',
                  style: SkyTextStyles.orbitron(
                    fontSize: 13,
                    color: SkyColors.chrome,
                    letterSpacing: 3,
                  ),
                ),
                TextSpan(
                  text: ' — ',
                  style: SkyTextStyles.orbitron(
                    fontSize: 13,
                    color: SkyColors.chrome,
                    letterSpacing: 1,
                  ),
                ),
                 WidgetSpan(
        alignment: PlaceholderAlignment.middle,
        child: PulsingText(
          text: 'ONLINE',
          style: SkyTextStyles.orbitron(
            fontSize: 13,
            color: SkyColors.primary,
            letterSpacing: 3,
          ),
        ),
      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}