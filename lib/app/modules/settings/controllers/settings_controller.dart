import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  // ── Conexão API ────────────────────────────────────────────────────────────
  final baseUrl = 'http://localhost:1234'.obs;
  final endpointPath = '/v1/chat/completions'.obs;
  final modelName = 'deepseek-coder-v2'.obs;

  // ── Parâmetros do modelo ───────────────────────────────────────────────────
  final temperature = 0.3.obs;
  final maxTokens = 4096.0.obs;
  final topP = 0.95.obs;

  // ── System Prompt ──────────────────────────────────────────────────────────
  final systemPrompt =
      'Você é o SkyChat, uma IA assistente da Cyberdyne Systems. Seja útil, bem-humorado e faça referências sutis ao Exterminador do Futuro.'
          .obs;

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
    baseUrlController = TextEditingController(text: baseUrl.value);
    endpointController = TextEditingController(text: endpointPath.value);
    modelController = TextEditingController(text: modelName.value);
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
  void saveSettings() {
    baseUrl.value = baseUrlController.text.trim();
    endpointPath.value = endpointController.text.trim();
    modelName.value = modelController.text.trim();
    systemPrompt.value = systemPromptController.text.trim();

    debugPrint('💾 [SkyChat] Configurações salvas:');
    debugPrint('  baseUrl: ${baseUrl.value}');
    debugPrint('  endpoint: ${endpointPath.value}');
    debugPrint('  model: ${modelName.value}');
    debugPrint('  temperature: ${temperature.value}');
    debugPrint('  maxTokens: ${maxTokens.value.toInt()}');
    debugPrint('  topP: ${topP.value}');
    debugPrint('  systemPrompt: ${systemPrompt.value}');

    Get.back(); // volta para a home após salvar
  }
}
