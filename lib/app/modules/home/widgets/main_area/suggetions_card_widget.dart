

import 'package:flutter/material.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

class SuggestionCard extends StatefulWidget {
  final IconData icon;
  final String text;

  const SuggestionCard({super.key, required this.icon, required this.text});

  @override
  State<SuggestionCard> createState() => _SuggestionCardState();
}

class _SuggestionCardState extends State<SuggestionCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () {}, // TODO: preencher campo de input
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: _hovered ? SkyColors.secondary : SkyColors.card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _hovered ? SkyColors.primary : SkyColors.border,
            ),
            boxShadow: _hovered ? SkyShadows.glowSoft : null,
          ),
          child: Row(
            children: [
              Icon(widget.icon, color: SkyColors.primary, size: 18),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.text,
                  style: SkyTextStyles.body(
                    fontSize: 13,
                    color: _hovered ? SkyColors.foreground : SkyColors.chrome,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}