import 'package:flutter/material.dart';
import 'package:flutter_mdi_icons/flutter_mdi_icons.dart';
import 'package:get/get.dart';

import '../../../core/shared/widgets/grid_painter.dart';
import '../../../core/theme/app_theme.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller explícito compartilhado entre Scrollbar e ListView
    final scrollController = ScrollController();

    return Scaffold(
      backgroundColor: SkyColors.background,
      body: GridBackground(
        child: Column(
          children: [
            const _SettingsTopBar(),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: Scrollbar(
                    controller: scrollController,
                    child: ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 28),
                      children: const [
                        _SectionApiConnection(),
                        SizedBox(height: 28),
                        _SectionModelParams(),
                        SizedBox(height: 28),
                        _SectionSystemPrompt(),
                        SizedBox(height: 32),
                        _SaveButton(),
                        SizedBox(height: 20),
                        _SettingsFooter(),
                        SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// TOP BAR
// ══════════════════════════════════════════════════════════════════════════════
class _SettingsTopBar extends StatelessWidget {
  const _SettingsTopBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: SkyColors.border)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          // Botão voltar
          _BackButton(),
          const SizedBox(width: 16),
          Text(
            'CONFIGURAÇÕES',
            style: SkyTextStyles.orbitron(
              fontSize: 16,
              color: SkyColors.foreground,
              letterSpacing: 3,
            ),
          ),
        ],
      ),
    );
  }
}

class _BackButton extends StatefulWidget {
  @override
  State<_BackButton> createState() => _BackButtonState();
}

class _BackButtonState extends State<_BackButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => Get.back(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: _hovered
                ? SkyColors.primary.withValues(alpha: 0.08)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(
            Icons.arrow_back,
            color: _hovered ? SkyColors.primary : SkyColors.chrome,
            size: 20,
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// HELPERS COMPARTILHADOS
// ══════════════════════════════════════════════════════════════════════════════

/// Cabeçalho de seção — ícone vermelho + texto Orbitron uppercase
class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;

  const _SectionHeader({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: SkyColors.primary, size: 25),
        const SizedBox(width: 8),
        Text(
          title.toUpperCase(),
          style: SkyTextStyles.orbitron(
            fontSize: 16,
            color: SkyColors.primary,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}

/// Card escuro que agrupa os controles de uma seção
class _SectionCard extends StatelessWidget {
  final List<Widget> children;

  const _SectionCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: SkyColors.sectionCartd,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: SkyColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

/// Label de campo — ícone + texto mono
class _FieldLabel extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FieldLabel({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: SkyColors.mutedForeground),
        const SizedBox(width: 6),
        Text(
          label.toUpperCase(),
          style: SkyTextStyles.mono(
            letterSpacing: 0.5,
              fontSize: 16, color: SkyColors.mutedForeground, 
              ),
        ),
      ],
    );
  }
}

/// TextField estilizado no padrão SkyChat
class _SkyTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final int maxLines;

  const _SkyTextField({
    required this.controller,
    this.hintText,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: SkyTextStyles.body(fontSize: 13, color: SkyColors.foreground),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle:
            SkyTextStyles.body(fontSize: 13, color: SkyColors.mutedForeground),
        filled: true,
        fillColor: SkyColors.sectionCartd,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: SkyColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: SkyColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: SkyColors.primary, width: 1.5),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// SEÇÃO: CONEXÃO API
// ══════════════════════════════════════════════════════════════════════════════
class _SectionApiConnection extends GetView<SettingsController> {
  const _SectionApiConnection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(icon: Icons.power, title: 'Conexão API'),
        const SizedBox(height: 12),
        _SectionCard(
          children: [
            const _FieldLabel(
                icon: Icons.link, label: 'URL Base da API'),
            const SizedBox(height: 8),
            _SkyTextField(
              controller: controller.baseUrlController,
              hintText: 'http://localhost:1234',
            ),
            const SizedBox(height: 16),
            const _FieldLabel(
                icon: Icons.alt_route, label: 'Endpoint Path'),
            const SizedBox(height: 8),
            _SkyTextField(
              controller: controller.endpointController,
              hintText: '/v1/chat/completions',
            ),
            const SizedBox(height: 16),
            const _FieldLabel(
                icon: Icons.memory, label: 'Nome do Modelo'),
            const SizedBox(height: 8),
            _SkyTextField(
              controller: controller.modelController,
              hintText: 'deepseek-coder-v2',
            ),
            const SizedBox(height: 20),
            // Botão Testar Conexão
            Obx(() => _TestConnectionButton(
                  isTesting: controller.isTesting.value,
                  onTap: controller.testConnection,
                )),
            const SizedBox(height: 16),
            // Toggle Streaming
            Obx(() => _StreamToggle(
                  value: controller.streamEnabled.value,
                  onChanged: (v) => controller.streamEnabled.value = v,
                )),
          ],
        ),
      ],
    );
  }
}

class _TestConnectionButton extends StatefulWidget {
  final bool isTesting;
  final VoidCallback onTap;

  const _TestConnectionButton(
      {required this.isTesting, required this.onTap});

  @override
  State<_TestConnectionButton> createState() => _TestConnectionButtonState();
}

class _TestConnectionButtonState extends State<_TestConnectionButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.isTesting ? null : widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: _hovered && !widget.isTesting
                ? SkyColors.primary.withValues(alpha: 0.12)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: _hovered && !widget.isTesting
                  ? SkyColors.primary
                  : SkyColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              widget.isTesting
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: SkyColors.primary,
                      ),
                    )
                  : const Icon(Mdi.connection,
                      color: SkyColors.primary, size: 16),
              const SizedBox(width: 8),
              Text(
                widget.isTesting ? 'Testando...' : 'Testar Conexão',
                style: SkyTextStyles.mono(
                  fontSize: 14,
                  color: _hovered && !widget.isTesting
                      ? SkyColors.primary
                      : SkyColors.chrome,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// TOGGLE STREAMING
// ══════════════════════════════════════════════════════════════════════════════
class _StreamToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const _StreamToggle({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.stream,
          size: 14,
          color: SkyColors.mutedForeground,
        ),
        const SizedBox(width: 6),
        Text(
          'STREAMING DE RESPOSTA',
          style: SkyTextStyles.mono(
            fontSize: 16,
            color: SkyColors.mutedForeground,
            letterSpacing: 0.5,
          ),
        ),
        const Spacer(),
        // Rótulo de estado
        Text(
          value ? 'ATIVADO' : 'DESATIVADO',
          style: SkyTextStyles.mono(
            fontSize: 12,
            color: value ? SkyColors.terminalGreen : SkyColors.mutedForeground,
          ),
        ),
        const SizedBox(width: 10),
        // Switch estilizado com as cores do tema
        Transform.scale(
          scale: 0.85,
          child: Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: SkyColors.primary,
            activeTrackColor: SkyColors.primary.withValues(alpha: 0.25),
            inactiveThumbColor: SkyColors.chrome,
            inactiveTrackColor: SkyColors.border,
          ),
        ),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// SEÇÃO: PARÂMETROS DO MODELO
// ══════════════════════════════════════════════════════════════════════════════
class _SectionModelParams extends GetView<SettingsController> {
  const _SectionModelParams();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(
            icon: Mdi.cpu64Bit, title: 'Parâmetros do Modelo'),
        const SizedBox(height: 12),
        _SectionCard(
          children: [
            // Temperature
            Obx(() => _SliderField(
                  prefixIcon: Mdi.thermometer,
                  label:
                      'TEMPERATURE: ${controller.temperature.value.toStringAsFixed(1)}',
                  value: controller.temperature.value,
                  min: 0.0,
                  max: 2.0,
                  minLabel: 'Preciso',
                  maxLabel: 'Criativo',
                  onChanged: (v) => controller.temperature.value =
                      double.parse(v.toStringAsFixed(1)),
                )),
            const SizedBox(height: 20),
            // Max Tokens
            Obx(() => _SliderField(
                  prefixIcon: Mdi.numeric,
                  label:
                      'MAX TOKENS: ${controller.maxTokens.value.toInt()}',
                  value: controller.maxTokens.value,
                  min: 256,
                  max: 32768,
                  divisions: 128,
                  minLabel: '256',
                  maxLabel: '32768',
                  onChanged: (v) => controller.maxTokens.value = v,
                )),
            const SizedBox(height: 20),
            // Top P
            Obx(() => _SliderField(
                  prefixIcon: Mdi.alpha,
                  label:
                      'TOP P: ${controller.topP.value.toStringAsFixed(2)}',
                  value: controller.topP.value,
                  min: 0.0,
                  max: 1.0,
                  onChanged: (v) => controller.topP.value =
                      double.parse(v.toStringAsFixed(2)),
                )),
          ],
        ),
      ],
    );
  }
}

class _SliderField extends StatelessWidget {
  final IconData prefixIcon;
  final String label;
  final double value;
  final double min;
  final double max;
  final int? divisions;
  final String? minLabel;
  final String? maxLabel;
  final ValueChanged<double> onChanged;

  const _SliderField({
    required this.prefixIcon,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.divisions,
    this.minLabel,
    this.maxLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              prefixIcon,
              color: SkyColors.mutedForeground,
              size: 16,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: SkyTextStyles.mono(
            letterSpacing: 0.5,
              fontSize: 16, color: SkyColors.mutedForeground, 
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: SkyColors.primary,
            inactiveTrackColor: SkyColors.border,
            thumbColor: SkyColors.primary,
            overlayColor: SkyColors.glowSoft,
            trackHeight: 3,
            thumbShape:
                const RoundSliderThumbShape(enabledThumbRadius: 7),
          ),
          child: Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ),
        if (minLabel != null && maxLabel != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(minLabel!,
                    style: SkyTextStyles.mono(
                        fontSize: 9,
                        color: SkyColors.mutedForeground)),
                Text(maxLabel!,
                    style: SkyTextStyles.mono(
                        fontSize: 9,
                        color: SkyColors.mutedForeground)),
              ],
            ),
          ),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// SEÇÃO: SYSTEM PROMPT
// ══════════════════════════════════════════════════════════════════════════════
class _SectionSystemPrompt extends GetView<SettingsController> {
  const _SectionSystemPrompt();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(
            icon: Mdi.skull, title: 'System Prompt'),
        const SizedBox(height: 12),
        _SectionCard(
          children: [
            _SkyTextField(
              controller: controller.systemPromptController,
              maxLines: 6,
              hintText: 'Defina a personalidade da IA...',
            ),
          ],
        ),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// BOTÃO SALVAR
// ══════════════════════════════════════════════════════════════════════════════
class _SaveButton extends GetView<SettingsController> {
  const _SaveButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: controller.saveSettings,
      child: Container(
        height: 52,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: SkyGradients.skynet,
          borderRadius: BorderRadius.circular(8),
          boxShadow: SkyShadows.glowSoft,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.save_outlined,
                color: SkyColors.primaryForeground, size: 18),
            const SizedBox(width: 10),
            Text(
              'SALVAR CONFIGURAÇÕES',
              style: SkyTextStyles.orbitron(
                fontSize: 13,
                color: SkyColors.primaryForeground,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// FOOTER
// ══════════════════════════════════════════════════════════════════════════════
class _SettingsFooter extends StatelessWidget {
  const _SettingsFooter();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'CYBERDYNE SYSTEMS — T-SERIES NEURAL NETWORK INTERFACE v2.1',
          style: SkyTextStyles.mono(
              fontSize: 14, color: SkyColors.mutedForeground),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          '"O futuro não está escrito. Não há destino senão o que fazemos para nós mesmos."',
          style: SkyTextStyles.body(
              fontSize: 12, color: SkyColors.mutedForeground),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

