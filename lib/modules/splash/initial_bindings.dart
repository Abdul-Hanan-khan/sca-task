import 'package:get/get.dart';
import 'package:word_up/modules/authentication/service/auth_service.dart';
import 'package:word_up/modules/authentication/service/session_service.dart';
import 'package:word_up/modules/splash/splash_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put( SessionService(), permanent: true);
    Get.put( AuthService(), permanent: true);

    Get.lazyPut(() => SplashController(authService: Get.find<AuthService>()), fenix: true);
  }
}