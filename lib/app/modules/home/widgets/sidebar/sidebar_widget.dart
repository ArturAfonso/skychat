

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skychat/app/core/theme/app_theme.dart';
import 'package:skychat/app/core/shared/widgets/custombuttom_widget.dart';
import 'package:skychat/app/modules/home/controllers/home_controller.dart';
import 'package:skychat/app/modules/home/widgets/sidebar/settings_butom.dart';
import 'package:skychat/app/modules/home/widgets/sidebar/sidebar_conversations_list.dart';
import 'package:skychat/app/modules/home/widgets/sidebar/sidebar_footer.dart';
import 'package:skychat/app/modules/home/widgets/sidebar/sidebar_header.dart';

class Sidebar extends GetView<HomeController> {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SidebarHeader(),
            const Divider(height: 1, color: SkyColors.border),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: CustomButton(
                label: 'Nova Conversa',
                onTap: controller.newConversation,
              ),
            ),
            const SizedBox(height: 16),
            const Expanded(child: ConversationList()),
            const Divider(height: 1, color: SkyColors.border),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: const SettingsButton(),
            ),
            const SidebarFooter(),
          ],
        ),
      ),
    );
  }
}






