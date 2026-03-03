import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skychat/app/core/shared/widgets/vertical_divider_widget.dart';
import 'package:skychat/app/modules/home/widgets/main_area/main_area_widget.dart';
import 'package:skychat/app/modules/home/widgets/sidebar/sidebar_widget.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/shared/widgets/grid_painter.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SkyColors.background,
      body: GridBackground(
        child: Row(
          children: const [
            Sidebar(),
            CustomVerticalDivider(),
            Expanded(child: MainArea()),
          ],
        ),
      ),
    );
  }
}

