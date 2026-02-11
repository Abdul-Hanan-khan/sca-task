import 'package:word_up/modules/authentication/controller/change_password_controller.dart';
import 'package:word_up/modules/authentication/controller/forgot_password_controller.dart';
import 'package:word_up/modules/authentication/controller/login_controller.dart';
import 'package:word_up/modules/authentication/controller/register_controller.dart';

import 'package:get/get.dart';
import 'package:word_up/modules/authentication/service/auth_service.dart';


class AuthenticationBinding extends Bindings {
  @override
  void dependencies() {



    Get.lazyPut(() => LoginController(service: Get.find<AuthService>(),),fenix: true);
    Get.lazyPut(() => RegisterController(service: Get.find<AuthService>()),fenix: true);



    Get.lazyPut(() => ChangePasswordController(service: Get.find<AuthService>()), fenix: true);
    Get.lazyPut(() => ForgotPasswordController(authService: Get.find<AuthService>()), fenix: true);

  }
}
