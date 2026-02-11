import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/utills/app_assets.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/utills/app_fonts.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/widgets/back_button.dart';
import 'package:word_up/core/widgets/base_scaffold.dart';
import 'package:word_up/core/widgets/constants.dart';
import 'package:word_up/core/widgets/custom_button.dart';
import 'package:word_up/core/widgets/custom_text.dart';
import 'package:word_up/core/widgets/custom_text_field.dart';
import 'package:word_up/core/widgets/image_viewer.dart';
import 'package:flutter/material.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:get/get.dart';
import 'package:word_up/modules/authentication/controller/change_password_controller.dart';

// ignore: must_be_immutable
class ChangePassword extends StatelessWidget {
  ChangePassword({super.key});

  ChangePasswordController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      top: true,
      backgroundColor: AppColors.primary,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                // Makes the column take the least height required
                child: Column(
                  children: [
                    topSection(),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.setOpacity(0.98),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(16.sp),
                            topRight: Radius.circular(16.sp),
                          ),
                        ),
                        child: inputSection(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget topSection() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: double.infinity),
        AppBarButton(),
        CustomText(
          text: AppStrings.changePassword,
          fontFamily: AppFonts.segeoUiBold,
          fontSize: 24.sp,
          color: Colors.white,
          lineSpacing: 1.4,
        ).marginOnly(top: 12.h),

        CustomText(
          text: AppStrings.yourNewPasswordMustBeDifferentFromOldPassword,
          fontFamily: AppFonts.inter,
          fontSize: 12.sp,
          lineSpacing: 1.4,
          color: AppColors.white.setOpacity(0.8),
        ).marginOnly(top: 10.h, bottom: 20.h),
      ],
    ).marginOnly(top: 10.h, left: 24.w, right: 24.w);
  }

  Widget inputSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HeightBox(height: 15.h),
        Obx(
          () => CustomTextField(
            errorMessage: controller.errorMessageOldPwd,
            border: true,
            bgcolor: Colors.transparent,
            radius: 30.r,
            hintText: AppStrings.enterOldPassword,
            controller: controller.oldPwdCtr,
            label: AppStrings.oldPassword,
            obsecureText: controller.obscureOldPassword.value,
            keyboardType: TextInputType.visiblePassword,
            suffixIcon: IconButton(
              onPressed: () {
                controller.toggleOldPasswordVisibility();
              },
              icon: ImageViewer(
                height: controller.obscureOldPassword.value ? 13.h : 10.h,
                width: 12.sp,
                url: controller.obscureOldPassword.value
                    ? AppAssets.iconVisibilityOff
                    : AppAssets.iconVisibility,
                color: AppColors.grey,
              ),
            ),
            onChange: (value) => controller.validateOldPassword(),
          ),
        ),
        HeightBox(height: 10.h),
        Obx(
          () => CustomTextField(
            errorMessage: controller.errorMessageNewPwd,
            border: true,
            bgcolor: Colors.transparent,
            radius: 30.r,
            hintText: AppStrings.enterNewPassword,
            controller: controller.newPwdCtr,
            label: AppStrings.createNewPassword,
            obsecureText: controller.obscureNewPassword.value,
            keyboardType: TextInputType.visiblePassword,
            suffixIcon: IconButton(
              onPressed: () {
                controller.toggleNewPasswordVisibility();
              },
              icon: ImageViewer(
                height: controller.obscureNewPassword.value ? 13.h : 10.h,
                width: 12.sp,
                url: controller.obscureNewPassword.value
                    ? AppAssets.iconVisibilityOff
                    : AppAssets.iconVisibility,
                color: AppColors.grey,
              ),
            ),
            onChange: (value) => controller.validateNewPassword(),
          ),
        ),
        HeightBox(height: 10.h),
        Obx(
          () => CustomTextField(
            errorMessage: controller.errorMessageRepeatPwd,
            border: true,
            bgcolor: Colors.transparent,
            radius: 30.r,
            hintText: AppStrings.enterPassword,
            controller: controller.repeatPwdCtr,
            obsecureText: controller.obscureRepeatPassword.value,
            label: AppStrings.repeatPassword,
            keyboardType: TextInputType.visiblePassword,

            suffixIcon: IconButton(
              onPressed: () {
                controller.toggleRepeatPasswordVisibility();
              },
              icon: ImageViewer(
                height: controller.obscureRepeatPassword.value ? 13.h : 10.h,
                width: 12.sp,
                url: controller.obscureRepeatPassword.value
                    ? AppAssets.iconVisibilityOff
                    : AppAssets.iconVisibility,
                color: AppColors.grey,
              ),
            ),
            onChange: (value) => controller.validateRepeatPassword(),
          ),
        ),
        CustomButton(
          text: AppStrings.update,
          processing: controller.isLoading,
          onTap: () {
            controller.changePassword();
          },
        ).marginOnly(top: 20.h),


      ],
    ).paddingSymmetric(horizontal: 24.w, vertical: 12.h);
  }
}
