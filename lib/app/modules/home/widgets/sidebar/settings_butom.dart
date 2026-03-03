import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/routes/app_pages.dart';

class SettingsButton extends StatefulWidget {
  const SettingsButton({super.key});

  @override
  State<SettingsButton> createState() => _SettingsButtonState();
}

class _SettingsButtonState extends State<SettingsButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => Get.toNamed(Routes.SETTINGS),
        child: AnimatedContainer(
         
            decoration: BoxDecoration(
            //gradient: _hovered ? SkyGradients.skynet : null,
            color:  _hovered  ? SkyColors.secondary : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            /* border: Border.all(
              color: _hovered ? SkyColors.primary : Colors.transparent,
            ), */
           // boxShadow: _hovered ? SkyShadows.glowSoft : null,
          ), 
          duration: const Duration(milliseconds: 180),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
         
            /*   ? SkyColors.primary.withValues(alpha: 0.08)
              : Colors.transparent, */
          child: Row(
            children: [
              Icon(
                Icons.settings_outlined,
                color: _hovered ?  SkyColors.foreground : SkyColors.chrome,
                size: 18,
              ),
              const SizedBox(width: 15),
              Text(
                'Configurações',
                style: SkyTextStyles.mono(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: _hovered ? SkyColors.foreground : SkyColors.chrome,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}