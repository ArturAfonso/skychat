import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Serviço de comunicação com o LM Studio / Ollama.
///
/// Usa o endpoint OpenAI-compatível `/v1/chat/completions` (POST) para inferência
/// e `/v1/models` (GET) para verificação de saúde — ambos expostos pelo LM Studio
/// na porta padrão 1234.
class ApiService {
  ApiService._();
  static final ApiService instance = ApiService._();

  final Dio _dio = Dio();

  // ── Streaming (principal) ──────────────────────────────────────────────────
  /// Envia o histórico de mensagens e emite os chunks de texto conforme chegam.
  /// Yields: fragmentos de texto (tokens) da resposta da IA.
  ///
  /// Endpoint esperado: POST `$baseUrl$endpoint`
  /// Ex: POST http://localhost:1234/v1/chat/completions
  Stream<String> sendStreamingRequest({
    required String baseUrl,
    required String endpoint,
    required String modelName,
    required List<Map<String, dynamic>> messages,
    required double temperature,
    required int maxTokens,
    double topP = 1.0,
    bool stream = true,
  }) async* {
    final url = '$baseUrl$endpoint';

    try {
      if (stream) {
        // ── Modo streaming: SSE token por token ─────────────────────────
        final response = await _dio.post<ResponseBody>(
          url,
          data: {
            'model': modelName,
            'messages': messages,
            'temperature': temperature,
            'max_tokens': maxTokens,
            'top_p': topP,
            'stream': true,
          },
          options: Options(
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'text/event-stream',
            },
            responseType: ResponseType.stream,
            receiveTimeout: const Duration(seconds: 120),
            sendTimeout: const Duration(seconds: 30),
            validateStatus: (status) => status != null && status < 500,
          ),
        );

        final statusCode = response.statusCode ?? 0;
        if (statusCode < 200 || statusCode >= 300) {
          yield '[Erro $statusCode: verifique o modelo e o endpoint nas configurações]';
          return;
        }

        final lineStream = response.data!.stream
            .transform(_uint8ListToString)
            .transform(const LineSplitter());

        await for (final line in lineStream) {
          if (line.isEmpty || line == 'data: [DONE]') continue;
          if (!line.startsWith('data: ')) continue;
          try {
            final json =
                jsonDecode(line.substring(6)) as Map<String, dynamic>;
            final delta = (json['choices'] as List?)
                ?.firstOrNull?['delta']?['content'] as String?;
            if (delta != null && delta.isNotEmpty) yield delta;
          } catch (_) {
            continue;
          }
        }
      } else {
        // ── Modo não-streaming: aguarda JSON completo ────────────────────
        // receiveTimeout desativado (null) pois o servidor só responde
        // após gerar todos os tokens — pode levar muitos segundos.
        final response = await _dio.post<Map<String, dynamic>>(
          url,
          data: {
            'model': modelName,
            'messages': messages,
            'temperature': temperature,
            'max_tokens': maxTokens,
            'top_p': topP,
            'stream': false,
          },
          options: Options(
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            responseType: ResponseType.json,
            receiveTimeout: null, // sem timeout — geração pode ser lenta
            sendTimeout: const Duration(seconds: 30),
            validateStatus: (status) => status != null && status < 500,
          ),
        );

        final statusCode = response.statusCode ?? 0;
        if (statusCode < 200 || statusCode >= 300) {
          yield '[Erro $statusCode: verifique o modelo e o endpoint nas configurações]';
          return;
        }

        final body = response.data;
        final content = (body?['choices'] as List?)
            ?.firstOrNull?['message']?['content'] as String?;
        if (content != null && content.isNotEmpty) yield content;
      }
    } on DioException catch (e) {
      yield _friendlyError(e);
    } catch (e) {
      yield '\n\n[Erro inesperado: $e]';
    }
  }

  // ── Teste de conexão ──────────────────────────────────────────────────────
  /// Verifica se o servidor está respondendo via GET /v1/models (OpenAI-compat).
  /// Retorna null se ok, mensagem de erro se falhar.
  ///
  /// Tenta primeiro `/v1/models` (OpenAI-compat, LM Studio porta 1234).
  /// Se receber 404, tenta `/api/v1/models` (API nativa LM Studio 0.4+).
  Future<String?> testConnection({
    required String baseUrl,
    required String endpoint,
  }) async {
    // Tenta o endpoint OpenAI-compat primeiro
    final errorOpenAI = await _getModels('$baseUrl/v1/models');
    if (errorOpenAI == null) return null;

    // Fallback para a API nativa do LM Studio 0.4+
    final errorNative = await _getModels('$baseUrl/api/v1/models');
    if (errorNative == null) return null;

    // Ambos falharam — retorna o erro mais informativo
    return errorOpenAI;
  }

  Future<String?> _getModels(String url) async {
    try {
      final response = await _dio.get<dynamic>(
        url,
        options: Options(
          headers: {'Accept': 'application/json'},
          receiveTimeout: const Duration(seconds: 5),
          sendTimeout: const Duration(seconds: 5),
          validateStatus: (status) => status != null && status >= 200 && status < 300,
        ),
      );
      if ((response.statusCode ?? 0) < 200 || (response.statusCode ?? 0) >= 300) {
        return 'Servidor retornou status ${response.statusCode}';
      }
      return null; // sucesso
    } on DioException catch (e) {
      return _friendlyTestError(e);
    } catch (e) {
      return 'Erro inesperado: $e';
    }
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  /// Erro amigável para o snackbar de teste de conexão (sem prefixo de chat).
  String _friendlyTestError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        return 'Não foi possível conectar. O LM Studio está rodando?';
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.connectionTimeout:
        return 'Timeout: o servidor não respondeu em 5 segundos.';
      case DioExceptionType.badResponse:
        return 'Servidor retornou status ${e.response?.statusCode}.';
      default:
        return 'Erro na requisição: ${e.message}';
    }
  }

  /// Erro amigável para dentro do chat (streaming).
  String _friendlyError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        return '\n\n[Conexão com a Skynet falhou. O LM Studio está rodando?]';
      case DioExceptionType.receiveTimeout:
        return '\n\n[Timeout: a IA demorou demais para responder.]';
      case DioExceptionType.badResponse:
        return '\n\n[Erro do servidor: ${e.response?.statusCode}]';
      default:
        return '\n\n[Erro na requisição: ${e.message}]';
    }
  }

  static final _uint8ListToString =
      StreamTransformer<Uint8List, String>.fromHandlers(
    handleData: (data, sink) => sink.add(utf8.decode(data, allowMalformed: true)),
  );
}
