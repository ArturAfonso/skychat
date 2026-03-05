import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'package:skychat/app/data/models/chat_message.dart';

class Conversation {
  final String id;

  /// Título gerado a partir do primeiro texto do usuário (máx. 40 chars).
  final RxString title;

  /// Lista reativa de mensagens desta conversa.
  final RxList<ChatMessage> messages;

  /// Indica se a conversa está fixada no topo da lista.
  final RxBool pinned;

  Conversation({
    String? id,
    required String title,
    List<ChatMessage>? messages,
    bool pinned = false,
  })  : id = id ?? const Uuid().v4(),
        title = title.obs,
        messages = (messages ?? []).obs,
        pinned = pinned.obs;

  /// Gera um título a partir do texto inicial do usuário.
  static String titleFrom(String text) {
    final trimmed = text.trim().replaceAll('\n', ' ');
    return trimmed.length <= 40 ? trimmed : '${trimmed.substring(0, 40)}…';
  }

  /// Retorna as últimas [limit] mensagens finalizadas no formato OpenAI.
  /// Filtra mensagens ainda em carregamento para não enviar dados incompletos.
  List<Map<String, dynamic>> getContext(int limit) {
    final finished = messages.where((m) => !m.isLoading).toList();
    final start = finished.length > limit ? finished.length - limit : 0;
    return finished.sublist(start).map((m) => {
          'role': m.role == MessageRole.user ? 'user' : 'assistant',
          'content': m.text,
        }).toList();
  }
}
