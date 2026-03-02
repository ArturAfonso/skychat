import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mdi_icons/flutter_mdi_icons.dart';
import 'package:get/get.dart';
import 'package:skychat/app/core/widgets/pulsing_text.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/grid_painter.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SkyColors.background,
      body: GridBackground(
        child: Row(
          children: const [
            _Sidebar(),
            _VerticalDivider(),
            Expanded(child: _MainArea()),
          ],
        ),
      ),
    );
  }
}

// ─── Divisor vertical entre sidebar e área principal ─────────────────────────
class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, color: SkyColors.border);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// SIDEBAR
// ══════════════════════════════════════════════════════════════════════════════
class _Sidebar extends StatelessWidget {
  const _Sidebar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal:12 ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          
          children: [
            const _SidebarHeader(),
            const Divider(height: 1, color: SkyColors.border),
            const SizedBox(height: 12),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 0),
              child: _NewChatButton(),
            ),
            const SizedBox(height: 16),
            const Expanded(child: _ConversationList()),
            const Divider(height: 1, color: SkyColors.border),
            Padding(
               padding: EdgeInsets.symmetric(vertical: 12),
              child: const _SettingsButton(),
            ),
            const _SidebarFooter(),
          ],
        ),
      ),
    );
  }
}

// ─── Header da sidebar ────────────────────────────────────────────────────────
class _SidebarHeader extends StatelessWidget {
  const _SidebarHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(/* horizontal: 16, */ vertical: 14),
      child: Row(
        children: [
          Container(
           
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: SkyColors.card,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: SkyColors.border),
            ),
            child:  Padding(
              padding: const EdgeInsets.all(5.0),
              child: Image.asset('assets/logo.png',
                   width: 45, height: 40),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'SKY',
                      style: SkyTextStyles.orbitron(
                        fontSize: 20,
                        color: SkyColors.foreground,
                        letterSpacing: 2,
                      ),
                    ),
                    TextSpan(
                      text: 'CHAT',
                      style: SkyTextStyles.orbitron(
                        fontSize: 20,
                        color: SkyColors.primary,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'CYBERDYNE SYSTEMS',
                style: SkyTextStyles.mono(
                  fontSize: 14,
                  color: SkyColors.mutedForeground,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Botão Nova Conversa ──────────────────────────────────────────────────────
class _NewChatButton extends StatefulWidget {
  const _NewChatButton();

  @override
  State<_NewChatButton> createState() => _NewChatButtonState();
}

class _NewChatButtonState extends State<_NewChatButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () {}, // TODO: nova conversa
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
              Icon(
                Icons.add,
                color:  SkyColors.primary,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                'Nova Conversa',
                style: SkyTextStyles.mono(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: _hovered
                      ? SkyColors.primaryForeground
                      : SkyColors.foreground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Lista de conversas (vazia por hora) ──────────────────────────────────────
class _ConversationList extends StatelessWidget {
  const _ConversationList();

  @override
  Widget build(BuildContext context) {
    // TODO: usar Obx para alternar entre lista e estado vazio
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const SizedBox(height: 32),
        Icon(Icons.chat_bubble_outline,
            color: SkyColors.mutedForeground.withValues(alpha: 0.4), size: 36),
        const SizedBox(height: 10),
        Text(
          'NENHUMA CONVERSA',
          style: SkyTextStyles.mono(
            fontSize: 15,
            color: SkyColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Inicie uma nova conversa',
          style: SkyTextStyles.body(
            fontSize: 15,
            color: SkyColors.mutedForeground,
          ),
        ),
      ],
    );
  }
}

// ─── Botão Configurações ──────────────────────────────────────────────────────
class _SettingsButton extends StatefulWidget {
  const _SettingsButton();

  @override
  State<_SettingsButton> createState() => _SettingsButtonState();
}

class _SettingsButtonState extends State<_SettingsButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () {}, // TODO: Get.toNamed(Routes.SETTINGS)
        child: AnimatedContainer(
         
            decoration: BoxDecoration(
            //gradient: _hovered ? SkyGradients.skynet : null,
            color:  _hovered  ? SkyColors.secondary : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            /* border: Border.all(
              color: _hovered ? SkyColors.primary : Colors.transparent,
            ), */
           // boxShadow: _hovered ? SkyShadows.glowSoft : null,
          ), 
          duration: const Duration(milliseconds: 180),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
         
            /*   ? SkyColors.primary.withValues(alpha: 0.08)
              : Colors.transparent, */
          child: Row(
            children: [
              Icon(
                Icons.settings_outlined,
                color: _hovered ?  SkyColors.foreground : SkyColors.chrome,
                size: 18,
              ),
              const SizedBox(width: 15),
              Text(
                'Configurações',
                style: SkyTextStyles.mono(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: _hovered ? SkyColors.foreground : SkyColors.chrome,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Rodapé da sidebar ────────────────────────────────────────────────────────
class _SidebarFooter extends StatelessWidget {
  const _SidebarFooter();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    
      child: PulsingText(
        text:'▲ SKYNET DEFENSE NETWORK v2.1',
        style: SkyTextStyles.mono(
          fontSize: 11,
          color: SkyColors.mutedForeground,
          
        ),
        minOpacity: 0.6,
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// ÁREA PRINCIPAL
// ══════════════════════════════════════════════════════════════════════════════
class _MainArea extends StatelessWidget {
  const _MainArea();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _TopBar(),
        Expanded(child: _ChatArea()),
        _InputBar(),
      ],
    );
  }
}

// ─── Barra superior ───────────────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: SkyColors.border)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'SKYCHAT',
                  style: SkyTextStyles.orbitron(
                    fontSize: 13,
                    color: SkyColors.chrome,
                    letterSpacing: 3,
                  ),
                ),
                TextSpan(
                  text: ' — ',
                  style: SkyTextStyles.orbitron(
                    fontSize: 13,
                    color: SkyColors.chrome,
                    letterSpacing: 1,
                  ),
                ),
                 WidgetSpan(
        alignment: PlaceholderAlignment.middle,
        child: PulsingText(
          text: 'ONLINE',
          style: SkyTextStyles.orbitron(
            fontSize: 13,
            color: SkyColors.primary,
            letterSpacing: 3,
          ),
        ),
      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Área de chat ─────────────────────────────────────────────────────────────
class _ChatArea extends StatelessWidget {
  const _ChatArea();

  @override
  Widget build(BuildContext context) {
    // TODO: Obx(() => controller.messages.isEmpty ? _WelcomeScreen() : _MessageList())
    return const _WelcomeScreen();
  }
}

// ─── Tela de boas-vindas ──────────────────────────────────────────────────────
class _WelcomeScreen extends StatelessWidget {
  const _WelcomeScreen();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Logo central
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: SkyColors.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: SkyColors.border),
                boxShadow: SkyShadows.glowSoft,
              ),
              child:  Padding(
                padding: const EdgeInsets.all(10.0),
                child: Image.asset('assets/logo.png',
                     width: 45, height: 40),
              ),
                 
            ),
            const SizedBox(height: 24),

            // Título
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'SKY',
                    style: SkyTextStyles.orbitron(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: SkyColors.foreground,
                      letterSpacing: 4,
                    ),
                  ),
                  TextSpan(
                    text: 'CHAT',
                    style: SkyTextStyles.orbitron(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: SkyColors.primary,
                      letterSpacing: 4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            Text(
              'CYBERDYNE SYSTEMS — MODELO 101',
              style: SkyTextStyles.mono(
                  fontSize: 14, color: SkyColors.mutedForeground),
            ),
            const SizedBox(height: 10),

            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text:
                        'Interface de comunicação com inteligência artificial local. ',
                    style:
                        SkyTextStyles.body(fontSize: 13, color: SkyColors.chrome),
                  ),
                   WidgetSpan(
        alignment: PlaceholderAlignment.middle,
                    child: PulsingText(
                      minOpacity: 0.6,
                      text: 'Não se preocupe, eu sou amigável... por enquanto.',
                      style: SkyTextStyles.body(
                          fontSize: 14, color: SkyColors.primary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),

            const _SuggestionGrid(),
            const SizedBox(height: 32),

            const _ConnectionInfo(),
          ],
        ),
      ),
    );
  }
}

// ─── Grade de sugestões ───────────────────────────────────────────────────────
class _SuggestionGrid extends StatelessWidget {
  const _SuggestionGrid();

  static const _suggestions = [
    (Mdi.consoleLine, 'Explique como funciona uma rede neural'),
    (Mdi.flashOutline, 'Crie um script Python para automação'),
    (Icons.shield_outlined, 'Quais são as leis da robótica de Asimov?'),
    (Mdi.robotAngryOutline, 'Quando é o Dia do Julgamento?'),
  ];

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 700),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 3.2,
        children: _suggestions
            .map((s) => _SuggestionCard(icon: s.$1, text: s.$2))
            .toList(),
      ),
    );
  }
}

class _SuggestionCard extends StatefulWidget {
  final IconData icon;
  final String text;

  const _SuggestionCard({required this.icon, required this.text});

  @override
  State<_SuggestionCard> createState() => _SuggestionCardState();
}

class _SuggestionCardState extends State<_SuggestionCard> {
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

// ─── Info de conexão ──────────────────────────────────────────────────────────
class _ConnectionInfo extends StatelessWidget {
  const _ConnectionInfo();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _infoRow(Icons.bolt, 'CONEXÃO: LLM LOCAL (LM STUDIO / OLLAMA)'),
        const SizedBox(height: 4),
        _infoRow(Icons.circle, '',widgetText: PulsingText(

          text:'STATUS: AGUARDANDO INSTRUÇÕES HUMANAS',
          style: SkyTextStyles.mono(
              fontSize: 14, color: SkyColors.mutedForeground),
        ) ,
            iconColor: SkyColors.primary),
      ],
    );
  }

  Widget _infoRow(IconData icon, String? label,
      {Color iconColor = SkyColors.mutedForeground, Widget? widgetText}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: iconColor),
        const SizedBox(width: 6),
       widgetText ?? Text(
          label ?? '-',
          style: SkyTextStyles.mono(
              fontSize: 14, color: SkyColors.mutedForeground),
        ),
      ],
    );
  }
}

// ─── Barra de input inferior ──────────────────────────────────────────────────
class _InputBar extends StatefulWidget {
  const _InputBar();

  @override
  State<_InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<_InputBar> {
  final TextEditingController _textController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  // ── Submete o texto ──────────────────────────────────────────────────────
  void _submit() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    debugPrint('📤 [SkyChat] Prompt enviado:\n$text');
    _textController.clear();
    _focusNode.requestFocus();
  }

  // ── Abre explorador de arquivos genérico ────────────────────────────────
  Future<void> _pickFiles() async {
    final result = await FilePicker.platform.pickFiles(allowMultiple: true);
    if (result != null) {
      for (final f in result.files) {
        debugPrint('📎 [SkyChat] Arquivo selecionado: ${f.path}');
      }
    }
  }

  // ── Abre explorador apenas para imagens ─────────────────────────────────
  Future<void> _pickImages() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.image,
    );
    if (result != null) {
      for (final f in result.files) {
        debugPrint('🖼️ [SkyChat] Imagem selecionada: ${f.path}');
      }
    }
  }

  // ── Abre câmera / webcam ─────────────────────────────────────────────────
  Future<void> _openCamera() async {
    // TODO: implementar com camera ou webcam_capture
    debugPrint('🎥 [SkyChat] Câmera aberta (não implementado ainda)');
    Get.snackbar(
      'Câmera',
      'Funcionalidade em desenvolvimento',
      backgroundColor: SkyColors.card,
      colorText: SkyColors.foreground,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // ── Gravação de áudio → texto (STT) ─────────────────────────────────────
  final SpeechToText _speech = SpeechToText();
  bool _isListening = false;

  Future<void> _toggleMic() async {
    if (_isListening) {
      await _speech.stop();
      setState(() => _isListening = false);
      return;
    }

    final available = await _speech.initialize(
      onError: (e) {
        debugPrint('🎙️ [SkyChat] Erro STT: $e');
        setState(() => _isListening = false);
      },
      onStatus: (status) {
        debugPrint('🎙️ [SkyChat] STT status: $status');
        if (status == 'done' || status == 'notListening') {
          setState(() => _isListening = false);
        }
      },
    );

    if (available) {
      setState(() => _isListening = true);
      _speech.listen(
        onResult: (result) {
          if (result.finalResult) {
            final recognized = result.recognizedWords;
            debugPrint('🎙️ [SkyChat] Texto reconhecido: $recognized');
            _textController.text =
                '${_textController.text} $recognized'.trim();
            // posiciona cursor no final
            _textController.selection = TextSelection.fromPosition(
              TextPosition(offset: _textController.text.length),
            );
            setState(() => _isListening = false);
          }
        },
        localeId: 'pt_BR',
      );
    } else {
      debugPrint('🎙️ [SkyChat] STT não disponível neste dispositivo');
      Get.snackbar(
        'Microfone',
        'Reconhecimento de voz não disponível',
        backgroundColor: SkyColors.card,
        colorText: SkyColors.foreground,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: SkyColors.border)),
        color: SkyColors.background,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: SkyColors.secondary,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: SkyColors.border),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end, // alinha com textarea
              children: [
                const SizedBox(width: 4),
                _InputIconButton(
                  icon: Icons.attach_file_outlined,
                  onTap: _pickFiles,
                ),
                _InputIconButton(
                  icon: Icons.image_outlined,
                  onTap: _pickImages,
                ),
                _InputIconButton(
                  icon: Icons.videocam_outlined,
                  onTap: _openCamera,
                ),
                // ── Ícone de mic muda quando está gravando ──
                _InputIconButton(
                  icon: _isListening ? Icons.mic : Icons.mic_none_outlined,
                  iconColor: _isListening ? SkyColors.primary : null,
                  onTap: _toggleMic,
                ),
                const SizedBox(width: 4),
                // ── Campo de texto com suporte a multiline ──
                Expanded(
                  child: ConstrainedBox(
                    // Altura máxima de 40% da tela; abaixo disso cresce livremente
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.sizeOf(context).height * 0.40,
                    ),
                    child: Scrollbar(
                      child: SingleChildScrollView(
                        // Mantém o scroll na parte mais recente conforme o texto cresce
                        reverse: true,
                        child: Focus(
                          // onKeyEvent permite CONSUMIR o evento, impedindo que o
                          // TextField o processe em seguida.
                          onKeyEvent: (node, event) {
                            if (event is! KeyDownEvent) return KeyEventResult.ignored;

                            final isEnter =
                                event.logicalKey == LogicalKeyboardKey.enter ||
                                event.logicalKey == LogicalKeyboardKey.numpadEnter;
                            final isShift = HardwareKeyboard.instance.isShiftPressed;

                            if (isEnter && isShift) {
                              // Shift+Enter → insere \n manualmente e CONSOME o evento
                              final text = _textController.text;
                              final sel = _textController.selection;
                              final newText =
                                  text.replaceRange(sel.start, sel.end, '\n');
                              _textController.value = TextEditingValue(
                                text: newText,
                                selection: TextSelection.collapsed(
                                  offset: sel.start + 1,
                                ),
                              );
                              return KeyEventResult.handled; // ← consome: TextField não vê
                            }

                            if (isEnter && !isShift) {
                              // Enter puro → submete e CONSOME o evento
                              _submit();
                              return KeyEventResult.handled; // ← consome: TextField não insere \n
                            }

                            return KeyEventResult.ignored; // qualquer outra tecla: passa adiante
                          },
                          child: TextField(
                            controller: _textController,
                            focusNode: _focusNode,
                            maxLines: null, // sem limite de linhas — a altura é controlada pelo ConstrainedBox
                            minLines: 1,
                            keyboardType: TextInputType.multiline,
                            textInputAction: TextInputAction.newline,
                            style: SkyTextStyles.body(
                              fontSize: 14,
                              color: SkyColors.foreground,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Envie uma mensagem para o SkyNet...',
                              hintStyle: SkyTextStyles.body(
                                fontSize: 14,
                                color: SkyColors.mutedForeground,
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(6),
                  child: _SendButton(onTap: _submit),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'SkyChat pode gerar respostas incorretas. Você não deveria confiar cegamente nas máquinas. 🤖',
            style: SkyTextStyles.body(
              fontSize: 14,
              color: SkyColors.mutedForeground,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _InputIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor; // ← novo parâmetro opcional

  const _InputIconButton({
    required this.icon,
    required this.onTap,
    this.iconColor,
  });

  @override
  State<_InputIconButton> createState() => _InputIconButtonState();
}

class _InputIconButtonState extends State<_InputIconButton> {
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

class _SendButton extends StatefulWidget {
  final VoidCallback onTap;

  const _SendButton({required this.onTap});

  @override
  State<_SendButton> createState() => _SendButtonState();
}

class _SendButtonState extends State<_SendButton> {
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
