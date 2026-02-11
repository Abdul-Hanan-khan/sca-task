import 'package:get/get.dart';
import 'package:word_up/modules/dashboard/Landing/controller/dashhboard_controller.dart';
import 'package:word_up/modules/dashboard/Landing/controller/deck_details_controller.dart';
import 'package:word_up/modules/dashboard/Landing/service/cart_service.dart';
import 'package:word_up/modules/dashboard/Landing/service/deck_details_service.dart';
import 'package:word_up/modules/dashboard/cart/controller/cart_controller.dart';
import 'package:word_up/modules/dashboard/home/controller/home_controller.dart';
import 'package:word_up/modules/dashboard/home/service/home_service.dart';
import 'package:word_up/modules/dashboard/order/controller/order_controller.dart';
import 'package:word_up/modules/dashboard/order/service/order_service.dart';
import 'package:word_up/modules/dashboard/profile/landing/controller/profile_controller.dart';
import 'package:word_up/modules/dashboard/profile/landing/services/profile_services_interface.dart';

class DashboardBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeService(), fenix: true);
    Get.lazyPut(() => DeckDetailsService(), fenix: true);
    Get.lazyPut(() => CartService(), fenix: true);
    Get.lazyPut(() => OrderService(), fenix: true);
    Get.lazyPut(() => ProfileService(), fenix: true);

    Get.lazyPut(() => HomeController(homeService: Get.find<HomeService>()), fenix: true);
    Get.lazyPut(() => CartController(service: Get.find<CartService>(), homeController: Get.find<HomeController>()), fenix: true);
    Get.lazyPut(() => OrderController(service: Get.find<OrderService>()), fenix: true);
    Get.lazyPut(() => ProfileController(service: Get.find<ProfileService>()), fenix: true);
    Get.lazyPut(() => DeckDetailsController(service: Get.find<DeckDetailsService>()), fenix: true);

    Get.put(DashboardController());
  }
}