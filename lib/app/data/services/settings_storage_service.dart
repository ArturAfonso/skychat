import 'package:shared_preferences/shared_preferences.dart';

/// Serviço responsável por ler e gravar as configurações do SkyChat
/// usando SharedPreferences (chave-valor nativo de cada plataforma).
class SettingsStorageService {
  SettingsStorageService._();
  static final SettingsStorageService instance = SettingsStorageService._();

  // ── Chaves ────────────────────────────────────────────────────────────────
  static const _kBaseUrl       = 'settings_base_url';
  static const _kEndpointPath  = 'settings_endpoint_path';
  static const _kModelName     = 'settings_model_name';
  static const _kTemperature   = 'settings_temperature';
  static const _kMaxTokens     = 'settings_max_tokens';
  static const _kTopP          = 'settings_top_p';
  static const _kSystemPrompt  = 'settings_system_prompt';
  static const _kStreamEnabled = 'settings_stream_enabled';

  // ── Valores padrão ────────────────────────────────────────────────────────
  static const defaultBaseUrl      = 'http://localhost:1234';
  static const defaultEndpoint     = '/v1/chat/completions';
  static const defaultModelName    = 'deepseek-coder-v2';
  static const defaultTemperature  = 0.3;
  static const defaultMaxTokens    = 4096.0;
  static const defaultTopP         = 0.95;
  static const defaultStreamEnabled = true;
  static const defaultSystemPrompt =
      'Você é o SkyChat, uma IA assistente da Cyberdyne Systems. '
      'Seja útil, bem-humorado e faça referências sutis ao Exterminador do Futuro.';

  late SharedPreferences _prefs;

  /// Inicializa o SharedPreferences. Deve ser chamado no main() antes do runApp.
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ── Leituras ──────────────────────────────────────────────────────────────
  String get baseUrl       => _prefs.getString(_kBaseUrl)      ?? defaultBaseUrl;
  String get endpointPath  => _prefs.getString(_kEndpointPath) ?? defaultEndpoint;
  String get modelName     => _prefs.getString(_kModelName)    ?? defaultModelName;
  double get temperature   => _prefs.getDouble(_kTemperature)  ?? defaultTemperature;
  double get maxTokens     => _prefs.getDouble(_kMaxTokens)    ?? defaultMaxTokens;
  double get topP          => _prefs.getDouble(_kTopP)         ?? defaultTopP;
  bool   get streamEnabled => _prefs.getBool(_kStreamEnabled)  ?? defaultStreamEnabled;
  String get systemPrompt  => _prefs.getString(_kSystemPrompt) ?? defaultSystemPrompt;

  // ── Escrita (salva todos de uma vez) ──────────────────────────────────────
  Future<void> save({
    required String baseUrl,
    required String endpointPath,
    required String modelName,
    required double temperature,
    required double maxTokens,
    required double topP,
    required bool streamEnabled,
    required String systemPrompt,
  }) async {
    await Future.wait([
      _prefs.setString(_kBaseUrl,      baseUrl),
      _prefs.setString(_kEndpointPath, endpointPath),
      _prefs.setString(_kModelName,    modelName),
      _prefs.setDouble(_kTemperature,  temperature),
      _prefs.setDouble(_kMaxTokens,    maxTokens),
      _prefs.setDouble(_kTopP,         topP),
      _prefs.setBool(_kStreamEnabled,  streamEnabled),
      _prefs.setString(_kSystemPrompt, systemPrompt),
    ]);
  }
}
