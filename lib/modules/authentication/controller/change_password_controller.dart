import 'package:word_up/core/local_services/message_service.dart';
import 'package:word_up/core/routes/app_routes.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/modules/authentication/service/auth_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ChangePasswordController extends GetxController {
  AuthService service;

  ChangePasswordController({required this.service});

  RxBool isLoading = false.obs;
  RxBool obscureOldPassword = true.obs;
  RxBool obscureNewPassword = true.obs;
  RxBool obscureRepeatPassword = true.obs;

  var oldPwdCtr = TextEditingController();
  var newPwdCtr = TextEditingController();
  var repeatPwdCtr = TextEditingController();

  RxString errorMessageOldPwd = "".obs;
  RxString errorMessageNewPwd = "".obs;
  RxString errorMessageRepeatPwd = "".obs;

  validateOldPassword() {
    if (oldPwdCtr.text.trim().isEmpty) {
      errorMessageOldPwd(AppStrings.enterCurrentPassword);
    } else {
      errorMessageOldPwd("");
    }
  }

  validateNewPassword() {
    if (newPwdCtr.text.trim().isEmpty) {
      errorMessageNewPwd(AppStrings.passwordIsRequired);
    } else if (newPwdCtr.text.trim().length < 8) {
      errorMessageNewPwd(AppStrings.passwordMustBe8character);
    } else if (!RegExp(r'[A-Z]').hasMatch(newPwdCtr.text.trim())) {
      errorMessageNewPwd(AppStrings.passwordMustContainUppercase);
    } else if (!RegExp(r'[a-z]').hasMatch(newPwdCtr.text.trim())) {
      errorMessageNewPwd(AppStrings.passwordMustContainLowercase);
    } else if (!RegExp(r'[0-9]').hasMatch(newPwdCtr.text.trim())) {
      errorMessageNewPwd(AppStrings.passwordMustContainDigit);
    } else if (!RegExp(
      r'[!@#$%^&*(),.?":{}|<>]',
    ).hasMatch(newPwdCtr.text.trim())) {
      errorMessageNewPwd(AppStrings.passwordMustContainSpecialChar);
    } else if (newPwdCtr.text.trim() == oldPwdCtr.text.trim()) {
      errorMessageNewPwd(AppStrings.chooseDifferentPassword);
    } else {
      errorMessageNewPwd("");
    }
  }

  validateRepeatPassword() {
    if (repeatPwdCtr.text.trim().isEmpty) {
      errorMessageRepeatPwd(AppStrings.pleaseConfirmPassword);
    } else if (repeatPwdCtr.text.trim() != newPwdCtr.text.trim()) {
      errorMessageRepeatPwd(AppStrings.passwordMisMatch);
    } else {
      errorMessageRepeatPwd("");
    }
  }

  toggleOldPasswordVisibility() {
    obscureOldPassword.value = !obscureOldPassword.value;
  }

  toggleNewPasswordVisibility() {
    obscureNewPassword.value = !obscureNewPassword.value;
  }

  toggleRepeatPasswordVisibility() {
    obscureRepeatPassword.value = !obscureRepeatPassword.value;
  }

  bool allValidated() {
    validateOldPassword();
    validateNewPassword();
    validateRepeatPassword();
    if (errorMessageNewPwd.value.isEmpty &&
        errorMessageNewPwd.value.isEmpty &&
        errorMessageRepeatPwd.value.isEmpty) {
      return true;
    }
    return false;
  }

  changePassword() async {
    validateOldPassword();
    validateNewPassword();
    validateRepeatPassword();

    if (oldPwdCtr.text.trim().isNotEmpty &&
        (errorMessageNewPwd.value == "" && errorMessageRepeatPwd.value == "")) {
      isLoading(true);

      var result = await service.changePassword(currentPassword: oldPwdCtr.text, newPassword: newPwdCtr.text

      );

      result.fold(
        (failure) {
          MessageService.showSnackBar(message: failure.message);
          isLoading(false);

        },
        (success) {
          isLoading(false);
          MessageService.showSimpleDialog(
            title: AppStrings.passwordChanged,
            message: AppStrings.yourPasswordChanged,
            isSuccess: true,
            positiveText: AppStrings.okay,
            barrierDismissible: false,
            positiveCallBack: (){
              Get.offAllNamed(AppRoutes.login);
            },
          );
        },
      );

      // isLoading(false);
      // MessageService.showSimpleDialog(
      //   title: AppStrings.changed,
      //   isSuccess: true,
      //   barrierDismissible: true,
      //   message: AppStrings.yourPasswordChanged,
      //   positiveText: AppStrings.backToLogin,
      //   positiveCallBack: () {
      //     Get.offAllNamed(AppRoutes.login);
      //   },
      // );
    }
  }

  clearControllers() {
    oldPwdCtr.clear();
    newPwdCtr.clear();
    repeatPwdCtr.clear();
  }
}
