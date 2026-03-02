

import 'package:flutter/material.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

class InputIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor; // ← novo parâmetro opcional

  const InputIconButton({super.key, 
    required this.icon,
    required this.onTap,
    this.iconColor,
  });

  @override
  State<InputIconButton> createState() => _InputIconButtonState();
}

class _InputIconButtonState extends State<InputIconButton> {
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
          duration: const Duration(milliseconds: 150),
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: _hovered
                ? SkyColors.primary.withValues(alpha: 0.12)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(
            widget.icon,
            // prioridade: cor forçada → hover → padrão
            color: widget.iconColor ??
                (_hovered ? SkyColors.primary : SkyColors.chrome),
            size: 20,
          ),
        ),
      ),
    );
  }
}
