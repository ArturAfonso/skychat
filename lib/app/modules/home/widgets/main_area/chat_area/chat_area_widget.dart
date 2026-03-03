import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skychat/app/modules/home/controllers/home_controller.dart';
import 'package:skychat/app/modules/home/widgets/main_area/chat_area/message_list.dart';
import 'package:skychat/app/modules/home/widgets/main_area/welcome_screen_widget.dart';

class ChatArea extends GetView<HomeController> {
  const ChatArea({super.key});

  @override
  Widget build(BuildContext context) {
    // Observa a conversa ativa; quando nao ha nenhuma, exibe boas-vindas.
    return Obx(() {
      final conv = controller.activeConversation.value;
      if (conv == null) return const WelcomeScreen();
      return const MessageList();
    });
  }
}
