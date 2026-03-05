import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/data/services/api_service.dart';
import 'package:skychat/app/data/services/settings_storage_service.dart';

class SettingsController extends GetxController {
  final _storage = SettingsStorageService.instance;

  // ── Conexão API ────────────────────────────────────────────────────────────
  final baseUrl      = SettingsStorageService.defaultBaseUrl.obs;
  final endpointPath = SettingsStorageService.defaultEndpoint.obs;
  final modelName    = SettingsStorageService.defaultModelName.obs;

  // ── Parâmetros do modelo ───────────────────────────────────────────────────
  final temperature   = SettingsStorageService.defaultTemperature.obs;
  final maxTokens     = SettingsStorageService.defaultMaxTokens.obs;
  final topP          = SettingsStorageService.defaultTopP.obs;
  final streamEnabled = SettingsStorageService.defaultStreamEnabled.obs;

  // ── System Prompt ──────────────────────────────────────────────────────────
  final systemPrompt = SettingsStorageService.defaultSystemPrompt.obs;

  // ── Estado de teste de conexão ─────────────────────────────────────────────
  final isTesting = false.obs;

  // ── TextEditingControllers (sincronizados com os Rx) ──────────────────────
  late final TextEditingController baseUrlController;
  late final TextEditingController endpointController;
  late final TextEditingController modelController;
  late final TextEditingController systemPromptController;

  @override
  void onInit() {
    super.onInit();
    // O storage já foi inicializado no main() — leitura síncrona segura
    _loadFromStorage();

    baseUrlController      = TextEditingController(text: baseUrl.value);
    endpointController     = TextEditingController(text: endpointPath.value);
    modelController        = TextEditingController(text: modelName.value);
    systemPromptController = TextEditingController(text: systemPrompt.value);
  }

  @override
  void onClose() {
    baseUrlController.dispose();
    endpointController.dispose();
    modelController.dispose();
    systemPromptController.dispose();
    super.onClose();
  }

  // ── Carrega do storage para os Rx ─────────────────────────────────────────
  void _loadFromStorage() {
    baseUrl.value       = _storage.baseUrl;
    endpointPath.value  = _storage.endpointPath;
    modelName.value     = _storage.modelName;
    temperature.value   = _storage.temperature;
    maxTokens.value     = _storage.maxTokens;
    topP.value          = _storage.topP;
    streamEnabled.value = _storage.streamEnabled;
    systemPrompt.value  = _storage.systemPrompt;
  }

  // ── Testar conexão ────────────────────────────────────────────────────────
  Future<void> testConnection() async {
    isTesting.value = true;

    final error = await ApiService.instance.testConnection(
      baseUrl: baseUrlController.text.trim(),
      endpoint: endpointController.text.trim(),
    );

    isTesting.value = false;

    if (error == null) {
      Get.snackbar(
        'CONEXÃO OK',
        'Endpoint ${baseUrlController.text.trim()} respondeu com sucesso.',
        backgroundColor: const Color(0xFF111722),
        colorText: SkyColors.terminalGreen,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      );
    } else {
      Get.snackbar(
        'FALHA NA CONEXÃO',
        error,
        backgroundColor: const Color(0xFF111722),
        colorText: SkyColors.destructive,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 5),
      );
    }
  }

  // ── Salvar configurações ───────────────────────────────────────────────────
  Future<void> saveSettings() async {
    // Sincroniza TextControllers → Rx
    baseUrl.value      = baseUrlController.text.trim();
    endpointPath.value = endpointController.text.trim();
    modelName.value    = modelController.text.trim();
    systemPrompt.value = systemPromptController.text.trim();

    // Persiste no SharedPreferences
    await _storage.save(
      baseUrl:       baseUrl.value,
      endpointPath:  endpointPath.value,
      modelName:     modelName.value,
      temperature:   temperature.value,
      maxTokens:     maxTokens.value,
      topP:          topP.value,
      streamEnabled: streamEnabled.value,
      systemPrompt:  systemPrompt.value,
    );

    debugPrint('[SkyChat] Configurações salvas e persistidas.');

    Get.back();
  }
}
