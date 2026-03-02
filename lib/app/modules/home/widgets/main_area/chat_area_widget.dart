
import 'package:flutter/material.dart';
import 'package:skychat/app/modules/home/widgets/main_area/welcome_screen_widget.dart';

class ChatArea extends StatelessWidget {
  const ChatArea({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Obx(() => controller.messages.isEmpty ? _WelcomeScreen() : _MessageList())
    return const WelcomeScreen();
  }
}