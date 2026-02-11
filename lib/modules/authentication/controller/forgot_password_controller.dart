import 'package:word_up/core/local_services/message_service.dart';
import 'package:word_up/core/routes/app_routes.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/modules/authentication/service/auth_service.dart';
import 'package:word_up/modules/authentication/service/session_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  AuthInterface authService;

  ForgotPasswordController({required this.authService});

  RxBool sendingEmail = false.obs;

  // RxBool resetPasswordProcessing = false.obs;

  var emailCtr = TextEditingController();

  RxString errorMessageEmail = "".obs;

  validateEmail(String value) {
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );

    if (value.isEmpty) {
      errorMessageEmail(AppStrings.emailRequired);
    } else if (!emailRegex.hasMatch(value)) {
      errorMessageEmail(AppStrings.enterAValidEmail);
    } else {
      errorMessageEmail("");
    }
  }

  sendResetEmail() async {
    validateEmail(emailCtr.text.trim());
    if (errorMessageEmail.value.isNotEmpty) {
      MessageService.showSnackBar(message: AppStrings.enterAValidEmail);
    } else {
      sendingEmail(true);
      var results = await authService.sendResetPasswordEmail(
        email: emailCtr.text.trim().toLowerCase(),
      );
      results.fold(
        (failure) {
          MessageService.showSnackBar(message: failure.message);
          sendingEmail(false);
        },
        (success) {
          sendingEmail(false);

          MessageService.showSimpleDialog(
            isSuccess: true,
            title: AppStrings.success,
            message: "${AppStrings.resetPasswordLinkIsSentToYourEmail} ${emailCtr.text.trim()}",
            barrierDismissible: false,
            positiveCallBack: (){
              Get.back();
            }
          );
        },
      );
    }
  }
}
