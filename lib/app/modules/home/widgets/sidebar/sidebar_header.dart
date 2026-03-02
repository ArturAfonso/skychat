

import 'package:flutter/material.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

class SidebarHeader extends StatelessWidget {
  const SidebarHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(/* horizontal: 16, */ vertical: 14),
      child: Row(
        children: [
          Container(
           
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: SkyColors.card,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: SkyColors.border),
            ),
            child:  Padding(
              padding: const EdgeInsets.all(5.0),
              child: Image.asset('assets/logo.png',
                   width: 45, height: 40),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'SKY',
                      style: SkyTextStyles.orbitron(
                        fontSize: 20,
                        color: SkyColors.foreground,
                        letterSpacing: 2,
                      ),
                    ),
                    TextSpan(
                      text: 'CHAT',
                      style: SkyTextStyles.orbitron(
                        fontSize: 20,
                        color: SkyColors.primary,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'CYBERDYNE SYSTEMS',
                style: SkyTextStyles.mono(
                  fontSize: 14,
                  color: SkyColors.mutedForeground,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}