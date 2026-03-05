import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/data/models/chat_message.dart';
import 'package:skychat/app/data/models/conversation.dart';
import 'package:skychat/app/data/services/api_service.dart';
import 'package:skychat/app/data/services/settings_storage_service.dart';

class HomeController extends GetxController {
  final _api = ApiService.instance;
  final _settings = SettingsStorageService.instance;

  // ── Histórico de conversas ────────────────────────────────────────────────
  final conversations = <Conversation>[].obs;

  // ── Conversa atualmente aberta (null = tela de boas-vindas) ──────────────
  final activeConversation = Rxn<Conversation>();

  // ── Estado de "IA transmitindo" ───────────────────────────────────────────
  final isThinking = false.obs;

  // ── Atalho: mensagens da conversa ativa ──────────────────────────────────
  RxList<ChatMessage> get messages =>
      activeConversation.value?.messages ?? <ChatMessage>[].obs;

  // ── Cria uma nova conversa em branco e a torna ativa ─────────────────────
  void newConversation() {
    activeConversation.value = null;
  }

  // ── Envia mensagem e recebe resposta via streaming ─────────────────────────
  Future<void> sendMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || isThinking.value) return;

    // Se não há conversa ativa, cria uma nova com o título gerado do texto
    if (activeConversation.value == null) {
      final conv = Conversation(title: Conversation.titleFrom(trimmed));
      final firstUnpinned = conversations.indexWhere((c) => !c.pinned.value);
      if (firstUnpinned == -1) {
        conversations.add(conv);
      } else {
        conversations.insert(firstUnpinned, conv);
      }
      activeConversation.value = conv;
    }

    final conv = activeConversation.value!;

    // 1. Adiciona a mensagem do usuário
    conv.messages.add(ChatMessage(role: MessageRole.user, text: trimmed));

    // 2. Monta o contexto: system prompt + histórico das últimas 10 msgs
    final context = <Map<String, dynamic>>[
      {'role': 'system', 'content': _settings.systemPrompt},
      ...conv.getContext(10),
    ];

    // 3. Cria a mensagem da IA como placeholder de loading
    final aiMessage = ChatMessage(
      role: MessageRole.assistant,
      text: '',
      isLoading: true,
      streamEnabled: _settings.streamEnabled,
    );
    conv.messages.add(aiMessage);
    final aiIndex = conv.messages.length - 1;

    isThinking.value = true;
    String accumulated = '';

    // 4. Consome o stream token por token
    final stream = _api.sendStreamingRequest(
      baseUrl: _settings.baseUrl,
      endpoint: _settings.endpointPath,
      modelName: _settings.modelName,
      messages: context,
      temperature: _settings.temperature,
      maxTokens: _settings.maxTokens.toInt(),
      topP: _settings.topP,
      stream: _settings.streamEnabled,
    );

    await for (final chunk in stream) {
      accumulated += chunk;
      conv.messages[aiIndex] = aiMessage.copyWith(
        text: accumulated,
        isLoading: false,
      );
    }

    // 5. Garante que o loading foi desativado mesmo se o stream vier vazio
    if (conv.messages[aiIndex].isLoading) {
      conv.messages[aiIndex] = aiMessage.copyWith(
        text: '[Sem resposta do servidor]',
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
  void reorderConversation(int oldIndex, int newIndex,
      {required bool inPinned}) {
    final section = inPinned
        ? conversations.where((c) => c.pinned.value).toList()
        : conversations.where((c) => !c.pinned.value).toList();

    if (oldIndex >= section.length || newIndex > section.length) return;
    if (newIndex > oldIndex) newIndex--;

    final item = section.removeAt(oldIndex);
    section.insert(newIndex, item);

    final pinned =
        conversations.where((c) => c.pinned.value && c.id != item.id).toList();
    final unpinned = conversations
        .where((c) => !c.pinned.value && c.id != item.id)
        .toList();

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
          style: SkyTextStyles.orbitron(
              fontSize: 15, color: SkyColors.foreground),
        ),
        content: Text(
          'Esta ação não pode ser desfeita.\n"${conv.title.value}"',
          style: SkyTextStyles.body(fontSize: 13, color: SkyColors.chrome),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancelar',
                style: SkyTextStyles.mono(
                    fontSize: 13, color: SkyColors.chrome)),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              _deleteConversation(conv);
            },
            child: Text('Excluir',
                style: SkyTextStyles.mono(
                    fontSize: 13, color: SkyColors.destructive)),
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
}

