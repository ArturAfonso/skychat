import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/modules/home/controllers/home_controller.dart';
import 'package:skychat/app/modules/home/widgets/main_area/chat_area/message_bubble.dart';

class MessageList extends GetView<HomeController> {
  const MessageList({super.key});

  @override
  Widget build(BuildContext context) {
    // ScrollController para rolar automaticamente ao final quando chega mensagem nova
    final scrollController = ScrollController();

    return Obx(() {
      // Sempre que a lista muda, agenda scroll para o final no próximo frame
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (scrollController.hasClients) {
          scrollController.animateTo(
            scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });

      return Scrollbar(
        controller: scrollController,
        child: ListView.builder(
          controller: scrollController,
          // Centraliza o conteúdo e limita a largura máxima da coluna de chat
          padding: const EdgeInsets.symmetric(vertical: 16),
          itemCount: controller.messages.length,
          itemBuilder: (_, i) => Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 860),
              child: MessageBubble(message: controller.messages[i]),
            ),
          ),
        ),
      );
    });
  }
}

