import 'package:flutter/material.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

/// CustomPainter que desenha o grid de fundo estilo HUD/Skynet.
class GridPainter extends CustomPainter {
  const GridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 40.0;
    final paint = Paint()
      ..color = SkyColors.gridColor
      ..strokeWidth = 1.0;

    // Linhas verticais
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Linhas horizontais
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Widget wrapper que adiciona o grid de fundo a qualquer child.
class GridBackground extends StatelessWidget {
  final Widget child;

  const GridBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        CustomPaint(
          painter: const GridPainter(),
          size: Size.infinite,
        ),
        child,
      ],
    );
  }
}
