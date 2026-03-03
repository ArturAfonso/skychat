import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skychat/app/modules/home/controllers/home_controller.dart';
import 'package:skychat/app/modules/home/widgets/main_area/chat_area/message_list.dart';
import 'package:skychat/app/modules/home/widgets/main_area/welcome_screen_widget.dart';

class ChatArea extends GetView<HomeController> {
  const ChatArea({super.key});

  @override
  Widget build(BuildContext context) {
   
    return Obx(() => controller.messages.isEmpty
        ? const WelcomeScreen()
        : const MessageList());
  }
}