

import 'package:flutter/material.dart';
import 'package:flutter_mdi_icons/flutter_mdi_icons.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

class Avatar extends StatelessWidget {
  final bool isUser;

  const Avatar({super.key, required this.isUser});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: isUser ? SkyColors.secondary : SkyColors.card,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isUser ? SkyColors.border : SkyColors.primary,
        ),
        boxShadow: isUser ? null : SkyShadows.glowSoft,
      ),
      child: Icon(
        isUser ? Icons.person_outline : Mdi.skullOutline,
        color: isUser ? SkyColors.chrome : SkyColors.primary,
        size: 20,
      ),
    );
  }
}