
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

class CopyButton extends StatefulWidget {
  final String text;

  const CopyButton({super.key, required this.text});

  @override
  State<CopyButton> createState() => _CopyButtonState();
}

class _CopyButtonState extends State<CopyButton> {
  bool _copied = false;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.text));
    setState(() => _copied = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _copy,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Icon(
            _copied ? Icons.check : Icons.copy_outlined,
            key: ValueKey(_copied),
            color: _copied ? SkyColors.terminalGreen : SkyColors.mutedForeground,
            size: 13,
          ),
        ),
      ),
    );
  }
}