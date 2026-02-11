import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';

import 'package:word_up/core/routes/app_routes.dart';
import 'package:word_up/core/utills/app_assets.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/utills/app_fonts.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/widgets/base_scaffold.dart';
import 'package:word_up/core/widgets/constants.dart';
import 'package:word_up/core/widgets/custom_button.dart';

import 'package:word_up/core/widgets/custom_text.dart';
import 'package:word_up/core/widgets/custom_text_field.dart';
import 'package:word_up/core/widgets/gesture.dart';
import 'package:word_up/core/widgets/image_viewer.dart';

import 'package:word_up/core/widgets/shimmer/simple_container_shimmer.dart';
import 'package:word_up/modules/authentication/controller/register_controller.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

// ignore: must_be_immutable
class RegisterView extends StatelessWidget {
  RegisterView({super.key});

  RegisterController controller = Get.find();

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
                    HeightBox(height: 10.h),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.setOpacity(0.98),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(16.sp),
                            topRight: Radius.circular(16.sp),
                          ),
                        ),
                        child: Column(
                          children: [
                            inputAndSubmissionSection(
                              controller: controller,
                              context: context,
                            ),
                            bottomSection(),
                          ],
                        ),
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
        CustomText(
          text: AppStrings.registerYourAccount,
          fontFamily: AppFonts.segeoUiBold,
          fontSize: 24.sp,
          color: Colors.white,
          lineSpacing: 1.4,
        ),

        CustomText(
          text: AppStrings.signupToPlayGameAndEnjoyMore,
          fontFamily: AppFonts.inter,
          fontSize: 12.sp,
          color: AppColors.white.setOpacity(0.8),
        ).marginOnly(top: 10.h, bottom: 20.h),
      ],
    ).marginOnly(top: 30.h, left: 24.w, right: 24.w);
  }

  Widget inputAndSubmissionSection({
    required RegisterController controller,
    required BuildContext context,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextField(
          label: AppStrings.fullName,
          errorMessage: controller.errorFullName,
          border: true,
          bgcolor: Colors.transparent,
          radius: 30.r,
          hintText: AppStrings.enterName,
          controller: controller.fullNameCtr,
          keyboardType: TextInputType.text,
          onChange: (value) => controller.validateFullName(),
          // suffixIcon: ImageViewer(url: AppAssets.iconUser).paddingAll(14.sp),
        ),
        CustomTextField(
          label: AppStrings.email,
          errorMessage: controller.errorEmail,
          border: true,
          bgcolor: Colors.transparent,
          radius: 30.r,
          hintText: AppStrings.enterEmail,
          controller: controller.emailCtr,
          keyboardType: TextInputType.emailAddress,
          onChange: (value) => controller.validateEmail(),
          // suffixIcon: ImageViewer(url: AppAssets.iconEmail).paddingAll(14.sp),
        ).marginOnly(top: 10.h),
        Obx(
          () => CustomTextField(
            errorMessage: controller.errorPassword,
            border: true,
            bgcolor: Colors.transparent,
            radius: 30.r,
            hintText: AppStrings.enterPassword,
            controller: controller.createPasswordCtr,
            label: AppStrings.createPassword,
            obsecureText: controller.obscurePassword.value,
            keyboardType: TextInputType.visiblePassword,
            suffixIcon: IconButton(
              onPressed: () {
                controller.togglePasswordVisibility();
              },
              icon: ImageViewer(
                height:controller.obscurePassword.value?13.h: 10.h,
                width: 12.sp,
                url: controller.obscurePassword.value
                    ? AppAssets.iconVisibilityOff
                    : AppAssets.iconVisibility,
                color: AppColors.black.setOpacity(0.7),
              ),
            ),
            onChange: (value) => controller.validatePassword(),
          ),
        ).marginOnly(top: 10.h),
        Obx(
          () => CustomTextField(
            errorMessage: controller.errorRepeatPassword,
            border: true,
            bgcolor: Colors.transparent,
            radius: 30.r,
            hintText: AppStrings.enterPasswordAgain,
            controller: controller.repeatPasswordCtr,
            obsecureText: controller.obscureRepeatPassword.value,
            label: AppStrings.repeatPassword,
            keyboardType: TextInputType.visiblePassword,
            suffixIcon: IconButton(
              onPressed: () {
                controller.toggleRepeatPasswordVisibility();
              },
              icon: ImageViewer(
                height: controller.obscureRepeatPassword.value?13.h: 10.h,
                width: 12.sp,
                url: controller.obscureRepeatPassword.value
                    ? AppAssets.iconVisibilityOff
                    : AppAssets.iconVisibility,
                color: AppColors.black.setOpacity(0.7),
              ),

            ),
            onChange: (value) => controller.validateRepeatPassword(),
          ),
        ).marginOnly(top: 10.h),
        // HeightBox(height: 10.h),
        Row(
          children: [
            Obx(
              () => GestureDetector(
                onTap: () {
                  controller.termsAccepted.value =
                      !controller.termsAccepted.value;
                },
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  height: 13.sp,
                  width: 13.sp,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3.r),
                    color: controller.termsAccepted.value
                        ? AppColors.primary
                        : Colors.transparent,
                    border: Border.all(
                      color: controller.termsAccepted.value
                          ? Colors.transparent
                          : AppColors.black,
                      width: 1.5,
                    ),
                  ),
                  child: Center(
                    child: controller.termsAccepted.value
                        ? Icon(
                            Icons.check_rounded,
                            color: AppColors.white,
                            size: 10.sp,
                          )
                        : SizedBox.shrink(),
                  ),
                ),
              ),
            ),
            CustomText(
              text: AppStrings.iAgreeTo,
              fontSize: 12.sp,
              fontFamily: AppFonts.inter,
              color: AppColors.black.setOpacity(0.75),
            ).marginOnly(left: 10.w),
            GestureDetector(
              onTap: () {},
              child: CustomText(
                text: AppStrings.termsAndConditions,
                underLined: true,
                fontSize: 12.sp,
                color: AppColors.primary,
                fontFamily: AppFonts.interSemiBold,
              ).marginOnly(left: 5.w),
            ),
          ],
        ).marginOnly(top: 6.h),

        HeightBox(height: 25.h),
        Obx(
          () => controller.registerProcessing.value
              ? Center(child: CircularProgressIndicator())
              : CustomButton(
                  text: AppStrings.register,
                  onTap: () {
                    controller.register();
                  },
                ),
        ),
      ],
    ).paddingSymmetric(horizontal: 23.w).marginOnly(top: 25.h);
  }

  Widget bottomSection() {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CustomText(
          text: AppStrings.alreadyHaveAnAccount,
          fontSize: 12.sp,
          fontFamily: AppFonts.interSemiBold,
          color: AppColors.black.setOpacity(0.5),
        ),
        Gesture(
          onPressed: () {
            Get.offNamed(AppRoutes.login);
          },
          child: CustomText(
            text: AppStrings.login,
            lineSpacing: 2,
            fontSize: 14.sp,
            fontFamily: AppFonts.interBold,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ).paddingAll(4.sp),
        ),
      ],
    ).marginOnly(top: 28.5.h);
  }
}
