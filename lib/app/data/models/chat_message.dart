import 'package:uuid/uuid.dart';

enum MessageRole { user, assistant }

class ChatMessage {
  final String id;
  final MessageRole role;
  final String text;
  final DateTime timestamp;

  /// true enquanto a IA ainda está "digitando" (streaming futuro)
  final bool isLoading;

  /// true se a mensagem foi gerada com streaming ativo.
  /// Quando false, o bloco <think> deve ser suprimido completamente na UI.
  final bool streamEnabled;

  ChatMessage({
    String? id,
    required this.role,
    required this.text,
    DateTime? timestamp,
    this.isLoading = false,
    this.streamEnabled = true,
  })  : id = id ?? const Uuid().v4(),
        timestamp = timestamp ?? DateTime.now();

  ChatMessage copyWith({String? text, bool? isLoading, bool? streamEnabled}) =>
      ChatMessage(
        id: id,
        role: role,
        text: text ?? this.text,
        timestamp: timestamp,
        isLoading: isLoading ?? this.isLoading,
        streamEnabled: streamEnabled ?? this.streamEnabled,
      );
}
