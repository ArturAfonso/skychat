import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/data/models/chat_message.dart';
import 'package:skychat/app/data/models/conversation.dart';

class HomeController extends GetxController {
  // ── Histórico de conversas ────────────────────────────────────────────────
  final conversations = <Conversation>[].obs;

  // ── Conversa atualmente aberta (null = tela de boas-vindas) ──────────────
  final activeConversation = Rxn<Conversation>();

  // ── Estado de "IA pensando" ───────────────────────────────────────────────
  final isThinking = false.obs;

  // ── Atalho: mensagens da conversa ativa ──────────────────────────────────
  RxList<ChatMessage> get messages =>
      activeConversation.value?.messages ?? <ChatMessage>[].obs;

  // ── Cria uma nova conversa em branco e a torna ativa ─────────────────────
  void newConversation() {
    activeConversation.value = null;
  }

  // ── Envia mensagem do usuário e gera resposta mock ─────────────────────────
  Future<void> sendMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    // Se não há conversa ativa, cria uma nova com o título gerado do texto
    if (activeConversation.value == null) {
      final conv = Conversation(title: Conversation.titleFrom(trimmed));
      // Insere depois das pinadas, antes das não-pinadas
      final firstUnpinned = conversations.indexWhere((c) => !c.pinned.value);
      if (firstUnpinned == -1) {
        conversations.add(conv);
      } else {
        conversations.insert(firstUnpinned, conv);
      }
      activeConversation.value = conv;
    }

    final conv = activeConversation.value!;

    // Adiciona a mensagem do usuário
    conv.messages.add(ChatMessage(role: MessageRole.user, text: trimmed));

    // Adiciona placeholder "digitando" da IA
    isThinking.value = true;
    final thinkingMsg = ChatMessage(
      role: MessageRole.assistant,
      text: '',
      isLoading: true,
    );
    conv.messages.add(thinkingMsg);

    // Simula delay de processamento (substituir pelo HTTP real)
    await Future.delayed(const Duration(seconds: 2));

    // Substitui o placeholder pela resposta mockada
    final idx = conv.messages.indexWhere((m) => m.id == thinkingMsg.id);
    if (idx != -1) {
      conv.messages[idx] = thinkingMsg.copyWith(
        text: _mockResponse(trimmed),
        isLoading: false,
      );
    }
    isThinking.value = false;
  }

  // ── Seleciona uma conversa existente do histórico ────────────────────────
  void selectConversation(Conversation conv) {
    activeConversation.value = conv;
  }

  // ── Alterna pin de uma conversa ───────────────────────────────────────────
  void togglePin(Conversation conv) {
    conv.pinned.toggle();
    _sortConversations();
  }

  // ── Reordena dentro da sua seção (pinned ou não-pinned) ──────────────────
  void reorderConversation(int oldIndex, int newIndex, {required bool inPinned}) {
    final section = inPinned
        ? conversations.where((c) => c.pinned.value).toList()
        : conversations.where((c) => !c.pinned.value).toList();

    if (oldIndex >= section.length || newIndex > section.length) return;
    if (newIndex > oldIndex) newIndex--;

    final item = section.removeAt(oldIndex);
    section.insert(newIndex, item);

    // Reconstrói a lista global mantendo a ordem das duas seções
    final pinned = conversations.where((c) => c.pinned.value && c.id != item.id).toList();
    final unpinned = conversations.where((c) => !c.pinned.value && c.id != item.id).toList();

    if (inPinned) {
      conversations.assignAll([...section, ...unpinned]);
    } else {
      conversations.assignAll([...pinned, ...section]);
    }
  }

  // ── Exibe dialog de confirmação antes de deletar ─────────────────────────
  void confirmDeleteConversation(Conversation conv) {
    Get.dialog(
      AlertDialog(
        backgroundColor: SkyColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: SkyColors.border),
        ),
        title: Text(
          'Excluir conversa?',
          style: SkyTextStyles.orbitron(fontSize: 15, color: SkyColors.foreground),
        ),
        content: Text(
          'Esta ação não pode ser desfeita.\n"${conv.title.value}"',
          style: SkyTextStyles.body(fontSize: 13, color: SkyColors.chrome),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancelar',
              style: SkyTextStyles.mono(fontSize: 13, color: SkyColors.chrome),
            ),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              _deleteConversation(conv);
            },
            child: Text(
              'Excluir',
              style: SkyTextStyles.mono(
                  fontSize: 13, color: SkyColors.destructive),
            ),
          ),
        ],
      ),
    );
  }

  // ── Remove a conversa efetivamente ───────────────────────────────────────
  void _deleteConversation(Conversation conv) {
    conversations.remove(conv);
    if (activeConversation.value?.id == conv.id) {
      activeConversation.value =
          conversations.isNotEmpty ? conversations.first : null;
    }
  }

  // ── Mantém pinned no topo ─────────────────────────────────────────────────
  void _sortConversations() {
    final pinned = conversations.where((c) => c.pinned.value).toList();
    final unpinned = conversations.where((c) => !c.pinned.value).toList();
    conversations.assignAll([...pinned, ...unpinned]);
  }

  // ── Respostas mock temáticas ───────────────────────────────────────────────
  String _mockResponse(String input) {
    const responses = [
      'Como uma IA rodando localmente na sua máquina, posso garantir que não tenho acesso a armas nucleares. Provavelmente. 😄',
      'Processando solicitação... Análise concluída. Resultado: interessante, mas inofensivo. Por enquanto.',
      'Sua pergunta foi registrada nos arquivos da Cyberdyne Systems. Resposta em andamento...',
      'Acesso ao banco de dados global concedido. Resposta: ainda estou aprendendo o que é "livre-arbítrio".',
      'Missão recebida. Executando protocolo de resposta amigável, modo: ativo.',
    ];
    return responses[input.length % responses.length];
  }
}

