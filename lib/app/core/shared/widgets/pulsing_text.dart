
import 'package:flutter/material.dart';

/// Texto que pulsa (fade in/out) continuamente — efeito retro-futurista.
/// 
/// Uso:
/// ```dart
/// PulsingText(
///   text: 'ONLINE',
///   style: SkyTextStyles.orbitron(fontSize: 14, color: SkyColors.primary),
/// )
/// ```
class PulsingText extends StatefulWidget {
  final String text;
  final TextStyle style;

  /// Opacidade mínima do pulso (0.0 a 1.0). Default: 0.3
  final double minOpacity;

  /// Opacidade máxima do pulso (0.0 a 1.0). Default: 1.0
  final double maxOpacity;

  /// Duração de um ciclo completo. Default: 1800ms
  final Duration duration;

  const PulsingText({
    super.key,
    required this.text,
    required this.style,
    this.minOpacity = 0.3,
    this.maxOpacity = 1.0,
    this.duration = const Duration(milliseconds: 1800),
  });

  @override
  State<PulsingText> createState() => _PulsingTextState();
}

class _PulsingTextState extends State<PulsingText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat(reverse: true); // vai e volta infinitamente

    _opacity = Tween<double>(
      begin: widget.minOpacity,
      end: widget.maxOpacity,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut, // suaviza o pulso — parece "batimento cardíaco"
    ));
  }

  @override
  void dispose() {
    _controller.dispose(); // sempre dispose para evitar memory leak
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _opacity,
      builder: (context, _) {
        return Text(
          widget.text,
          style: widget.style.copyWith(
            color: widget.style.color?.withValues(alpha: _opacity.value),
          ),
        );
      },
    );
  }
}