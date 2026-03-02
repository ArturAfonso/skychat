



import 'package:flutter/material.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/core/shared/widgets/pulsing_text.dart';

class SidebarFooter extends StatelessWidget {
  const SidebarFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    
      child: PulsingText(
        text:'▲ SKYNET DEFENSE NETWORK v2.1',
        style: SkyTextStyles.mono(
          fontSize: 11,
          color: SkyColors.mutedForeground,
          
        ),
        minOpacity: 0.6,
      ),
    );
  }
}