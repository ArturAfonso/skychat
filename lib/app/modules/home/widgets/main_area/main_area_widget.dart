

import 'package:flutter/material.dart';
import 'package:skychat/app/modules/home/widgets/main_area/chat_area/chat_area_widget.dart';
import 'package:skychat/app/modules/home/widgets/main_area/input_widget.dart';
import 'package:skychat/app/modules/home/widgets/main_area/topbar_widget.dart';

class MainArea extends StatelessWidget {
  const MainArea({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        TopBar(),
        Expanded(child: ChatArea()),
        InputBar(),
      ],
    );
  }
}