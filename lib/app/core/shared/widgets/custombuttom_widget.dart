import 'package:flutter/material.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({super.key, required this.label, this.icon, this.onTap});

  final String label;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 44,

          decoration: _hovered
              ? BoxDecoration(
                  // Hover: cor de fundo com alpha + borda primária
                  color: SkyColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: SkyColors.primary),
                  boxShadow: SkyShadows.glowSoft,
                )
              : BoxDecoration(
                  // Normal: fundo secundário e borda padrão
                  color: SkyColors.secondary,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: SkyColors.border),
                ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, color: SkyColors.primary, size: 18),
                const SizedBox(width: 8),
              ],
              Text(
                widget.label,
                style: SkyTextStyles.mono(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: _hovered ? SkyColors.primaryForeground : SkyColors.foreground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
