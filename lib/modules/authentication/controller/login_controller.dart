import 'package:flutter/foundation.dart';
import 'package:word_up/core/local_services/message_service.dart';

import 'package:word_up/core/routes/app_routes.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/utills/utilities.dart';
import 'package:word_up/modules/authentication/model/auth_model.dart';
import 'package:word_up/modules/authentication/service/auth_service.dart';
import 'package:word_up/modules/authentication/service/session_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  AuthService service;
  LoginController({required this.service,});


  var sessionService = Get.find<SessionService>();

  RxBool isLoading = false.obs;
  RxBool rememberMe = false.obs;

  var emailCtr = TextEditingController();
  var passwordCtr = TextEditingController();

  RxString errorMessageEmail = "".obs;
  RxString errorMessagePassword = "".obs;

  RxBool passwordVisibility = true.obs;
  RxBool processingGoogleLogin = true.obs;
  RxBool processingAppleLogin = true.obs;


  validateEmail() {
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );
    if (emailCtr.text.trim().isEmpty) {
      errorMessageEmail(AppStrings.emailRequired);
    } else if (!emailRegex.hasMatch(emailCtr.text.trim())) {
      errorMessageEmail(AppStrings.enterAValidEmail);
    } else {
      errorMessageEmail("");
    }
  }

  validatePassword() {
    if (passwordCtr.text.trim().isEmpty) {
      errorMessagePassword(AppStrings.passwordIsRequired);
    } else {
      errorMessagePassword("");
    }
  }

  bool validateAll() {
    validateEmail();
    validatePassword();
    if (errorMessageEmail.value == "" && errorMessagePassword.value == "") {
      return true;
    } else {
      return false;
    }
  }

  togglePasswordVisibility() {
    passwordVisibility.value = !passwordVisibility.value;
  }

  Future<void> performLogin() async {
    if(kDebugMode && emailCtr.text.trim().isEmpty){
      emailCtr.text = "abdulhanan.qmh@gmail.com";
      passwordCtr.text = "Test@1234";
    }
    if (validateAll()) {
      isLoading(true);
      var results = await service.performLogin(
        email: emailCtr.text.trim(),
        password: passwordCtr.text,
      );
      results.fold(
        (failure) {
          MessageService.showSnackBar(message: failure.message,isSuccess: false,snackBarDuration: Duration(seconds: 6));
          isLoading.value = false;
        },
        (AppUser user) async {
          sessionService.user = user;
          sessionService.userId = user.userId;
   

          if(rememberMe.value){
            saveUser();
          }
          isLoading.value = false;
          Get.offNamed(AppRoutes.dashboard);
        },
      );
    }
  }


  loginWithGoogle() async {
    processingGoogleLogin(true);
    var results = await service.signInWithGoogle();
    results.fold((failure){
      processingGoogleLogin(false);
      // MessageService.showSnackBar(message: failure.message);
    }, (AppUser user) async {
      sessionService.user = user;
      sessionService.userId = user.userId;
      // if(rememberMe.value){
        saveUser();
      // }
      Get.offNamed(AppRoutes.dashboard);

      processingGoogleLogin(false);
    });
  }




  saveUser() {
    sessionService.createSession();
  }

  clearControllers() {
    emailCtr.clear();
    passwordCtr.clear();
    isLoading(false);
  }
}
