/// Utilitário para separar o raciocínio interno `<think>...</think>`
/// do DeepSeek-R1 da resposta final visível ao usuário.
class ContentParser {
  ContentParser._();

  static final _thinkRegExp =
      RegExp(r'<think>(.*?)(?:</think>|$)', dotAll: true);

  /// Divide o texto completo em duas partes:
  /// - [thought]: conteúdo dentro de `<think>` (pode ser vazio)
  /// - [response]: texto restante após a tag (resposta final)
  static ({String thought, String response}) parse(String fullText) {
    final match = _thinkRegExp.firstMatch(fullText);
    if (match == null) return (thought: '', response: fullText.trim());

    final thought = match.group(1)?.trim() ?? '';
    final response = fullText.replaceFirst(_thinkRegExp, '').trim();
    return (thought: thought, response: response);
  }

  /// Retorna true se o texto ainda contém uma tag `<think>` aberta (streaming).
  static bool isThinking(String text) =>
      text.contains('<think>') && !text.contains('</think>');
}
