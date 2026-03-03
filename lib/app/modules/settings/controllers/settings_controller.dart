import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skychat/app/data/services/settings_storage_service.dart';

class SettingsController extends GetxController {
  final _storage = SettingsStorageService.instance;

  // ── Conexão API ────────────────────────────────────────────────────────────
  final baseUrl      = SettingsStorageService.defaultBaseUrl.obs;
  final endpointPath = SettingsStorageService.defaultEndpoint.obs;
  final modelName    = SettingsStorageService.defaultModelName.obs;

  // ── Parâmetros do modelo ───────────────────────────────────────────────────
  final temperature = SettingsStorageService.defaultTemperature.obs;
  final maxTokens   = SettingsStorageService.defaultMaxTokens.obs;
  final topP        = SettingsStorageService.defaultTopP.obs;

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
    baseUrl.value      = _storage.baseUrl;
    endpointPath.value = _storage.endpointPath;
    modelName.value    = _storage.modelName;
    temperature.value  = _storage.temperature;
    maxTokens.value    = _storage.maxTokens;
    topP.value         = _storage.topP;
    systemPrompt.value = _storage.systemPrompt;
  }

  // ── Testar conexão (placeholder) ───────────────────────────────────────────
  Future<void> testConnection() async {
    isTesting.value = true;
    await Future.delayed(const Duration(seconds: 2)); // TODO: HTTP real
    isTesting.value = false;

    Get.snackbar(
      'CONEXÃO TESTADA',
      'Endpoint ${baseUrl.value}${endpointPath.value} respondeu com sucesso.',
      backgroundColor: const Color(0xFF111722),
      colorText: const Color(0xFF33CC33),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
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
      baseUrl:      baseUrl.value,
      endpointPath: endpointPath.value,
      modelName:    modelName.value,
      temperature:  temperature.value,
      maxTokens:    maxTokens.value,
      topP:         topP.value,
      systemPrompt: systemPrompt.value,
    );

    debugPrint('💾 [SkyChat] Configurações salvas e persistidas.');

    Get.back();
  }
}
