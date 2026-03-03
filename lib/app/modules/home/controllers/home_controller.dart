import 'package:get/get.dart';
import 'package:skychat/app/data/models/chat_message.dart';

class HomeController extends GetxController {
  // ── Lista reativa de mensagens da conversa ativa ──────────────────────────
  final messages = <ChatMessage>[].obs;

  // ── Estado de "IA pensando" ───────────────────────────────────────────────
  final isThinking = false.obs;

  // ── Envia mensagem do usuário e gera resposta mock ─────────────────────────
  Future<void> sendMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    // Adiciona a mensagem do usuário
    messages.add(ChatMessage(role: MessageRole.user, text: trimmed));

    // Adiciona placeholder "digitando" da IA
    isThinking.value = true;
    final thinkingMsg = ChatMessage(
      role: MessageRole.assistant,
      text: '',
      isLoading: true,
    );
    messages.add(thinkingMsg);

    // Simula delay de processamento (substituir pelo HTTP real)
    await Future.delayed(const Duration(seconds: 2));

    // Substitui o placeholder pela resposta mockada
    final idx = messages.indexWhere((m) => m.id == thinkingMsg.id);
    if (idx != -1) {
      messages[idx] = thinkingMsg.copyWith(
        text: _mockResponse(trimmed),
        isLoading: false,
      );
    }
    isThinking.value = false;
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

  // ── Limpa a conversa ativa ─────────────────────────────────────────────────
  void clearConversation() => messages.clear();
}

