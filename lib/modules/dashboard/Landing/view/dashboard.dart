import 'dart:math' as math;

import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/widgets/base_scaffold.dart';
import 'package:word_up/modules/dashboard/Landing/controller/dashhboard_controller.dart';
import 'package:word_up/modules/dashboard/Landing/view/bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class DashboardView extends StatelessWidget {
  DashboardView({super.key});

  DashboardController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      top: false,
        statusBarColor: Colors.transparent,
        body: Center(
            child: Obx(
              () {
                return controller.tabs[controller.selectedBottomBarIndex.value];
              },
            ),
          ),
        bottomNavBar: BottomBar());
  }
}
