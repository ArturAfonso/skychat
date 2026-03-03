import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/modules/home/controllers/home_controller.dart';
import 'package:skychat/app/modules/home/widgets/main_area/input_buttom.dart';
import 'package:skychat/app/modules/home/widgets/main_area/send_buttom.dart';
import 'package:speech_to_text/speech_to_text.dart';

class InputBar extends StatefulWidget {
  const InputBar({super.key});

  @override
  State<InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> {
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
    // Dispara o sendMessage no controller via GetX
    Get.find<HomeController>().sendMessage(text);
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
                InputIconButton(
                  icon: Icons.attach_file_outlined,
                  onTap: _pickFiles,
                ),
                InputIconButton(
                  icon: Icons.image_outlined,
                  onTap: _pickImages,
                ),
                InputIconButton(
                  icon: Icons.videocam_outlined,
                  onTap: _openCamera,
                ),
                // ── Ícone de mic muda quando está gravando ──
                InputIconButton(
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
                  child: SendButton(onTap: _submit),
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