

import 'package:flutter/material.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

class SendButton extends StatefulWidget {
  final VoidCallback onTap;

  const SendButton({super.key, required this.onTap});

  @override
  State<SendButton> createState() => _SendButtonState();
}

class _SendButtonState extends State<SendButton> {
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
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            gradient: SkyGradients.skynet,
            borderRadius: BorderRadius.circular(8),
            boxShadow: _hovered ? SkyShadows.glowSoft : null,
          ),
          child: const Icon(
            Icons.send_rounded,
            color: SkyColors.primaryForeground,
            size: 18,
          ),
        ),
      ),
    );
  }
}