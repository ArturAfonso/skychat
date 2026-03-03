


import 'package:flutter/material.dart';
import 'package:skychat/app/core/theme/app_theme.dart';

class TypingIndicator extends StatefulWidget {
  const TypingIndicator({super.key});

  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    // Intervalo de 500ms — igual ao cursor de terminal real
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        // Sem borda/fundo de card — fica "solto" como texto de terminal
        color: Colors.transparent,
      ),
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) {
          // Divide o ciclo em dois: primeira metade = cursor visível, segunda = invisível
          // Isso cria o efeito de "step" abrupto, diferente do fade suave
          final cursorVisible = _ctrl.value < 0.5;

          return RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Skynet está processando ',
                  style: SkyTextStyles.mono(
                    fontSize: 13,
                    color: SkyColors.mutedForeground,
                  ),
                ),
                TextSpan(
                  // Cursor de terminal — caractere █ (bloco sólido) como no Linux/CRT
                  text: cursorVisible ? '█' : ' ',
                  style: SkyTextStyles.mono(
                    fontSize: 13,
                    color: SkyColors.primary,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
