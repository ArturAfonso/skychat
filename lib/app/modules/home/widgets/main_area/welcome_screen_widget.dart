

import 'package:flutter/material.dart';
import 'package:skychat/app/core/shared/widgets/pulsing_text.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/modules/home/widgets/main_area/connection_info_widget.dart';
import 'package:skychat/app/modules/home/widgets/main_area/suggestions_gride_widget.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Logo central
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: SkyColors.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: SkyColors.border),
                boxShadow: SkyShadows.glowSoft,
              ),
              child:  Padding(
                padding: const EdgeInsets.all(10.0),
                child: Image.asset('assets/logo.png',
                     width: 45, height: 40),
              ),
                 
            ),
            const SizedBox(height: 24),

            // Título
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'SKY',
                    style: SkyTextStyles.orbitron(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: SkyColors.foreground,
                      letterSpacing: 4,
                    ),
                  ),
                  TextSpan(
                    text: 'CHAT',
                    style: SkyTextStyles.orbitron(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: SkyColors.primary,
                      letterSpacing: 4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            Text(
              'CYBERDYNE SYSTEMS — MODELO 101',
              style: SkyTextStyles.mono(
                  fontSize: 14, color: SkyColors.mutedForeground),
            ),
            const SizedBox(height: 10),

            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text:
                        'Interface de comunicação com inteligência artificial local. ',
                    style:
                        SkyTextStyles.body(fontSize: 13, color: SkyColors.chrome),
                  ),
                   WidgetSpan(
        alignment: PlaceholderAlignment.middle,
                    child: PulsingText(
                      minOpacity: 0.6,
                      text: 'Não se preocupe, eu sou amigável... por enquanto.',
                      style: SkyTextStyles.body(
                          fontSize: 14, color: SkyColors.primary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),

            const SuggestionGrid(),
            const SizedBox(height: 32),

            const ConnectionInfo(),
          ],
        ),
      ),
    );
  }
}