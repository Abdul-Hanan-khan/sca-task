
import 'package:word_up/modules/authentication/service/session_service.dart';
import 'package:word_up/modules/dashboard/cart/view/cart_screen.dart';

import 'package:word_up/modules/dashboard/home/view/home_screen.dart';
import 'package:word_up/modules/dashboard/order/view/order_screen.dart';
import 'package:word_up/modules/dashboard/profile/landing/view/profile.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class DashboardController extends GetxController {
  RxInt selectedBottomBarIndex = RxInt(0);
  SessionService sessionService = Get.find();
  RxInt selectedRoleIndex = 0.obs;
 
  RxBool loadingLastPlayed = true.obs;

  List<Widget> get tabs => [
        HomeScreen(),
       CartScreen(),
       OrderScreen(),
        ProfileView(),
      ];

  void changeScreen(int index) {
    selectedBottomBarIndex.value = index;
  }
}
