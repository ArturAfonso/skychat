import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/core/utils/content_parser.dart';
import 'package:skychat/app/data/models/chat_message.dart';
import 'package:skychat/app/modules/home/widgets/main_area/chat_area/indicator_typing_widget.dart';

class BubbleBody extends StatefulWidget {
  final ChatMessage message;
  final bool isUser;

  const BubbleBody({super.key, required this.message, required this.isUser});

  @override
  State<BubbleBody> createState() => _BubbleBodyState();
}

class _BubbleBodyState extends State<BubbleBody> {
  // Controla se o bloco de raciocínio está expandido ou colapsado.
  // Começa expandido durante o streaming; colapsa automaticamente ao finalizar.
  bool _thoughtExpanded = true;

  @override
  void didUpdateWidget(BubbleBody oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Quando a mensagem termina de carregar (stream finalizou),
    // colapsa automaticamente o bloco <think>.
    final wasLoading = oldWidget.message.isLoading;
    final isNowDone = !widget.message.isLoading;
    final hadThink = ContentParser.isThinking(oldWidget.message.text) ||
        ContentParser.parse(oldWidget.message.text).thought.isNotEmpty;

    if (wasLoading && isNowDone && hadThink) {
      setState(() => _thoughtExpanded = false);
    }

    // Se o stream acabou de fechar a tag </think> (era aberta, agora fechou),
    // também colapsa.
    final wasThinking = ContentParser.isThinking(oldWidget.message.text);
    final isNowClosed = !ContentParser.isThinking(widget.message.text);
    if (wasThinking && isNowClosed) {
      setState(() => _thoughtExpanded = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final message = widget.message;
    final isUser = widget.isUser;

    if (message.isLoading) return const TypingIndicator();

    final (:thought, :response) = isUser
        ? (thought: '', response: message.text)
        : ContentParser.parse(message.text);

    final isCurrentlyThinking = !isUser && ContentParser.isThinking(message.text);

    // Se stream estava desativado, suprime completamente o <think>
    final showThinkBlock = !isUser && message.streamEnabled &&
        (thought.isNotEmpty || isCurrentlyThinking);

    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * 0.60,
      ),
      decoration: BoxDecoration(
        color: isUser ? SkyColors.secondary : SkyColors.card,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(12),
          topRight: const Radius.circular(12),
          bottomLeft: Radius.circular(isUser ? 12 : 2),
          bottomRight: Radius.circular(isUser ? 2 : 12),
        ),
        border: Border.all(
          color: isUser
              ? SkyColors.border
              : SkyColors.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Bloco <think> ──────────────────────────────────────────────
          if (showThinkBlock)
            _ThoughtBlock(
              thought: thought,
              isThinking: isCurrentlyThinking,
              expanded: _thoughtExpanded,
              onToggle: () => setState(() => _thoughtExpanded = !_thoughtExpanded),
            ),

          // ── Resposta final ─────────────────────────────────────────────
          if (response.isNotEmpty || (!isCurrentlyThinking && !isUser))
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: SelectableText(
                response,
                style: SkyTextStyles.body(
                  fontSize: 14,
                  color: SkyColors.foreground,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Bloco colapsável de raciocínio interno
// ══════════════════════════════════════════════════════════════════════════════
class _ThoughtBlock extends StatelessWidget {
  final String thought;
  final bool isThinking;  // stream ainda dentro de <think>
  final bool expanded;
  final VoidCallback onToggle;

  const _ThoughtBlock({
    required this.thought,
    required this.isThinking,
    required this.expanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: expanded ? SkyColors.border : Colors.transparent,
          ),
          left: const BorderSide(color: SkyColors.primary, width: 2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Cabeçalho sempre visível ───────────────────────────────────
          _ThoughtHeader(
            isThinking: isThinking,
            expanded: expanded,
            thought: thought,
            onToggle: onToggle,
          ),

          // ── Conteúdo expandido ─────────────────────────────────────────
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            child: expanded && thought.isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
                    child: SelectableText(
                      thought,
                      style: SkyTextStyles.mono(
                        fontSize: 12,
                        color: SkyColors.mutedForeground,
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

// ── Cabeçalho do bloco: label + botão copiar + chevron ───────────────────────
class _ThoughtHeader extends StatefulWidget {
  final bool isThinking;
  final bool expanded;
  final String thought;
  final VoidCallback onToggle;

  const _ThoughtHeader({
    required this.isThinking,
    required this.expanded,
    required this.thought,
    required this.onToggle,
  });

  @override
  State<_ThoughtHeader> createState() => _ThoughtHeaderState();
}

class _ThoughtHeaderState extends State<_ThoughtHeader> {
  bool _copyHovered = false;
  bool _toggleHovered = false;

  Future<void> _copyThought() async {
    await Clipboard.setData(ClipboardData(text: widget.thought));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Raciocínio copiado',
          style: SkyTextStyles.mono(fontSize: 12, color: SkyColors.foreground),
        ),
        backgroundColor: SkyColors.card,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: SkyColors.border),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final label = widget.isThinking ? 'PROCESSANDO RACIOCÍNIO...' : 'RACIOCÍNIO INTERNO';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Row(
        children: [
          Icon(
            Icons.psychology_outlined,
            size: 12,
            color: SkyColors.mutedForeground,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: SkyTextStyles.mono(
              fontSize: 10,
              color: SkyColors.mutedForeground,
            ),
          ),
          const Spacer(),

          // Botão copiar raciocínio — só visível quando finalizado e expandido
          if (!widget.isThinking && widget.thought.isNotEmpty) ...[
            MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => setState(() => _copyHovered = true),
              onExit: (_) => setState(() => _copyHovered = false),
              child: GestureDetector(
                onTap: _copyThought,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: _copyHovered
                        ? SkyColors.mutedForeground.withValues(alpha: 0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Icon(
                    Icons.copy_outlined,
                    size: 12,
                    color: _copyHovered
                        ? SkyColors.chrome
                        : SkyColors.mutedForeground,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 4),
          ],

          // Chevron expand/colapsar — só quando há conteúdo e não está gerando
          if (!widget.isThinking && widget.thought.isNotEmpty)
            MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => setState(() => _toggleHovered = true),
              onExit: (_) => setState(() => _toggleHovered = false),
              child: GestureDetector(
                onTap: widget.onToggle,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: _toggleHovered
                        ? SkyColors.mutedForeground.withValues(alpha: 0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: AnimatedRotation(
                    turns: widget.expanded ? 0.0 : -0.25,
                    duration: const Duration(milliseconds: 220),
                    child: Icon(
                      Icons.expand_less,
                      size: 14,
                      color: _toggleHovered
                          ? SkyColors.chrome
                          : SkyColors.mutedForeground,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

