import 'package:word_up/core/error/exceptions.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:word_up/core/local_services/message_service.dart';
import 'package:word_up/core/routes/app_routes.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/utills/app_fonts.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/widgets/constants.dart';
import 'package:word_up/core/widgets/custom_button.dart';
import 'package:word_up/modules/authentication/model/auth_model.dart';
import 'package:word_up/modules/authentication/service/auth_service.dart';
import 'package:word_up/modules/authentication/service/session_service.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';



class RegisterController extends GetxController {
  AuthInterface service;

  RegisterController({required this.service});

  var sessionService = Get.find<SessionService>();
  var fullNameCtr = TextEditingController();
  var emailCtr = TextEditingController();
  var createPasswordCtr = TextEditingController();
  var repeatPasswordCtr = TextEditingController();

  RxBool termsAccepted = false.obs;
  RxBool obscurePassword = true.obs;
  RxBool obscureRepeatPassword = true.obs;
  RxBool registerProcessing = false.obs;


  RxString errorEmail = "".obs;
  RxString errorFullName = "".obs;
  RxString errorPassword = "".obs;
  RxString errorRepeatPassword = "".obs;


  validateFullName() {
    if (fullNameCtr.text.trim().isEmpty) {
      errorFullName(AppStrings.fullNameRequired);
    } else {
      errorFullName("");
    }
  }

  validateEmail() {
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );

    if (emailCtr.text.trim().isEmpty) {
      errorEmail(AppStrings.emailRequired);
    } else if (!emailRegex.hasMatch(emailCtr.text.trim())) {
      errorEmail(AppStrings.enterAValidEmail);
    } else {
      errorEmail("");
    }
  }

  validatePassword() {
    if (createPasswordCtr.text.trim().isEmpty) {
      errorPassword(AppStrings.passwordIsRequired);
    } else if (createPasswordCtr.text.trim().length < 8) {
      errorPassword(AppStrings.passwordMustBe8character);
    } else if (!RegExp(r'[A-Z]').hasMatch(createPasswordCtr.text.trim())) {
      errorPassword(AppStrings.passwordMustContainUppercase);
    } else if (!RegExp(r'[a-z]').hasMatch(createPasswordCtr.text.trim())) {
      errorPassword(AppStrings.passwordMustContainLowercase);
    } else if (!RegExp(r'[0-9]').hasMatch(createPasswordCtr.text.trim())) {
      errorPassword(AppStrings.passwordMustContainDigit);
    } else if (!RegExp(
      r'[!@#$%^&*(),.?":{}|<>]',
    ).hasMatch(createPasswordCtr.text.trim())) {
      errorPassword(AppStrings.passwordMustContainSpecialChar);
    } else {
      errorPassword("");
    }
  }

  validateRepeatPassword() {
    if (repeatPasswordCtr.text.trim().isEmpty) {
      errorRepeatPassword(AppStrings.pleaseConfirmPassword);
    } else if (repeatPasswordCtr.text.trim() != createPasswordCtr.text.trim()) {
      errorRepeatPassword(AppStrings.passwordMisMatch);
    } else {
      errorRepeatPassword("");
    }
  }

  bool allValidated() {
    validateFullName();
    validateEmail();
    validatePassword();
    validateRepeatPassword();
    if (errorFullName.value == "" &&
        errorEmail.value == "" &&
        errorPassword.value == "" &&
        errorRepeatPassword.value == "") {
      return true;
    }
    return false;
  }

  toggleTermAndConditions() {
    termsAccepted.value = !termsAccepted.value;
  }

  togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  toggleRepeatPasswordVisibility() {
    obscureRepeatPassword.value = !obscureRepeatPassword.value;
  }

  Future<void> register() async {
    registerProcessing(true);
    var result = await service.performSignup(
      fullName: fullNameCtr.text.trim(),
      email: emailCtr.text.trim().toLowerCase(),
      password: createPasswordCtr.text,
    );

    result.fold((failure){
      MessageService.showSnackBar(message: failure.message);
      registerProcessing(false);
    }, (success){
      sessionService.user = success;
      registerProcessing(false);
      clearControllers();
      Get.offNamed(AppRoutes.login);
      MessageService.showSnackBar(message: AppStrings.accountCreatedSuccessfully,isSuccess: true,snackBarDuration: Duration(seconds: 6));
    });
    registerProcessing(false);
  }

  clearControllers(){
    fullNameCtr.clear();
    emailCtr.clear();
    createPasswordCtr.clear();
    repeatPasswordCtr.clear();
    registerProcessing(false);
    termsAccepted(false);
  }
}
