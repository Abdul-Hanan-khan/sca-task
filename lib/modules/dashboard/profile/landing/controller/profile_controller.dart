import 'dart:developer';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:word_up/core/local_services/message_service.dart';
import 'package:word_up/core/routes/app_routes.dart' show AppRoutes;
import 'package:word_up/core/utills/app_assets.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/widgets/custom_button.dart';
import 'package:word_up/core/widgets/image_viewer.dart';
import 'package:word_up/modules/authentication/model/auth_model.dart';
import 'package:word_up/modules/authentication/service/session_service.dart';
import 'package:word_up/modules/dashboard/profile/landing/services/profile_services_interface.dart';
import 'package:get/get.dart';

import '../../../../../core/widgets/custom_text_field.dart';

class ProfileController extends GetxController {
  ProfileServicesInterface service;

  ProfileController({required this.service});

  RxBool loadingProfile = false.obs;
  RxBool deletingAccount = false.obs;
  RxBool updateProcessing = false.obs;
  var sessionService = Get.find<SessionService>();

  var nameCtr = TextEditingController();
  var emailCtr = TextEditingController();

  @override
  void onInit() {
    nameCtr.text = sessionService.user.fullName.value;
    emailCtr.text = sessionService.user.email.value;
    // TODO: implement onInit
    super.onInit();
  }

  RxString errorName = ''.obs;
  RxString errorEmail = ''.obs;

  validateName() {
    if (nameCtr.text.trim().isEmpty) {
      errorName(AppStrings.required);
    } else {
      errorName("");
    }
  }

  validateEmail() {
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );
    if (emailCtr.text.trim().isEmpty) {
      errorEmail(AppStrings.required);
    } else if (!emailRegex.hasMatch(emailCtr.text.trim())) {
      errorEmail(AppStrings.enterAValidEmail);
    } else {
      errorEmail("");
    }
  }

  Future fetchUserProfileInfo() async {
    loadingProfile(true);
    var results = await service.getProfileInformation(userId: sessionService.user.userId);
    results.fold((failure){
      MessageService.showSnackBar(message: failure.message);
      loadingProfile(false);

    }, (success){
      sessionService.user = success;
      sessionService.userId = success.userId;
      loadingProfile(false);

    });
    return;
  }

  updateProfileInfo() async {
    validateName();
    validateEmail();
    if (errorName.value.isEmpty && errorEmail.value.isEmpty) {
      // bool isEmailUpdated =
      //     emailCtr.text.trim() != sessionService.user.email.value;
      bool isNameUpdated =
          nameCtr.text.trim() != sessionService.user.fullName.value;
      if (!isNameUpdated) {
        MessageService.showSnackBar(message: AppStrings.nothingChanged);
        return;
      }
      // if (isEmailUpdated) {
      //   MessageService.showAlertDialog(
      //     title: AppStrings.areYouSure,
      //     content: AppStrings.weWillSendAVerificationEmailToYourNewEmailAddress,
      //     cancelText: AppStrings.cancel,
      //     cancelTextColor: AppColors.black,
      //     confirmText: AppStrings.proceed,
      //     onCancel: () {
      //       Get.back();
      //     },
      //     onConfirm: () async {
      //       Get.back();
      //       performUpdate(isEmailUpdated);
      //     },
      //   );
      // } else
      //
      // {
        performUpdate();
      // }
    }
  }

  performUpdate() async {
    updateProcessing(true);
    var results = await service.updateUserProfile(
      userId: sessionService.userId,
      email: emailCtr.text.trim(),
      fullName: nameCtr.text.trim(),
    );
    results.fold(
      (failure) {
        updateProcessing(false);
        MessageService.showSnackBar(message: failure.message);
      },
      (bool success) {
        updateProcessing(false);
        // if (isEmailUpdated) {
        //   FirebaseAuth.instance.signOut();
        //   sessionService.removeSession();
        //   Get.offAllNamed(AppRoutes.login);
        // } else {

          Get.back();
          sessionService.user.fullName.value = nameCtr.text.trim();
          MessageService.showSnackBar(
            message: AppStrings.updated,
            isSuccess: true,
          );

        // }

        // sessionService.user.fullName(nameCtr.text.trim());
        // sessionService.user.email(emailCtr.text.trim());
      },
    );
  }

  RxString errorMessagePwd = ''.obs;
  var passwordCtr = TextEditingController();
  RxBool obscurePassword = false.obs;

  validatePassword(){
    if(passwordCtr.text.trim().isEmpty){
      errorMessagePwd(AppStrings.required);
    }else{
      errorMessagePwd('');
    }
  }

  _deleteAccountPermanently() async {
    validatePassword();
    if(errorMessagePwd.value.isNotEmpty){
      return;
    }
    deletingAccount.value = true;
    var result = await service.deleteAccountCompletely(currentPassword: passwordCtr.text.trim(), userId: sessionService.user.userId);
    result.fold((failure){
      MessageService.showSnackBar(message: failure.message);
      deletingAccount.value = false;

    }, (success) async {
      await sessionService.removeSession();
      Get.offAllNamed(AppRoutes.login);
      deletingAccount.value = false;
    });
  }

  deleteAccount() async {
    deletingAccount(true);
    MessageService.showSimpleDialog(
      title: AppStrings.areYouSure,
      barrierDismissible: true,
      message: AppStrings.thisOperationCannotBeReversed,
      iconPath: AppAssets.iconDelete,
      content: Column(
        children: [

          Obx(
                () => CustomTextField(
              errorMessage: errorMessagePwd,
              border: true,
              bgcolor: Colors.transparent,
              radius: 30.r,
              hintText: AppStrings.enterPassword,
              controller: passwordCtr,
              obsecureText: obscurePassword.value,
              label: AppStrings.enterCurrentPassword,
              keyboardType: TextInputType.visiblePassword,

              suffixIcon: IconButton(
                onPressed: () {
                  obscurePassword(!obscurePassword.value);
                },
                icon: ImageViewer(
                  height: obscurePassword.value ? 13.h : 10.h,
                  width: 12.sp,
                  url: obscurePassword.value
                      ? AppAssets.iconVisibilityOff
                      : AppAssets.iconVisibility,
                  color: AppColors.grey,
                ),
              ),
              onChange: (value) => validatePassword(),
            ),
          ).marginOnly(top: 20.h),

           CustomButton(
              text: AppStrings.delete,
              textColor: AppColors.error,
              showBorder: true,
              processing: deletingAccount,
              borderColor: AppColors.error.setOpacity(0.5),
              buttonColor: AppColors.white,
              onTap: ()  {
                _deleteAccountPermanently();

                // await userService.removeSession();
              },
            ).marginOnly(top: 10.h),

        ],
      ),
    );
    deletingAccount(false);
  }

  logout() async {
    MessageService.showSimpleDialog(
      title: AppStrings.areYouSure,
      barrierDismissible: true,
      message: AppStrings.areYouSureToLogout,
      iconPath: AppAssets.iconLogout,
      content: Row(
        children: [
          Expanded(
            child: CustomButton(
              text: AppStrings.no,
              onTap: () {
                Get.back();
              },
            ),
          ),
          SizedBox(width: 9.w),
          Expanded(
            child: CustomButton(
              text: AppStrings.yes,
              textColor: AppColors.error,
              showBorder: true,
              borderColor: AppColors.grey.setOpacity(0.2),
              buttonColor: AppColors.white,
              onTap: () async {
                Get.offAllNamed(AppRoutes.login);
                await sessionService.removeSession();
                Purchases.logOut();
              },
            ),
          ),
        ],
      ),
    );
  }



  Future<Map<String, String>> getAppVersion() async {
    final info = await PackageInfo.fromPlatform();
    return {
      'version': info.version,       // e.g. 1.2.3
      'build': info.buildNumber,     // e.g. 45
    };
  }

}
