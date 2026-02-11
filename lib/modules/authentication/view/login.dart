import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:word_up/core/extensions/opacity_color_extension.dart';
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
import 'package:word_up/modules/authentication/controller/login_controller.dart';

import 'package:flutter/material.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:get/get.dart';

import '../../../core/widgets/social_login_button.dart';

// ignore: must_be_immutable
class LoginView extends StatelessWidget {
  LoginView({super.key});

  LoginController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    // addDeck();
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

                    // HeightBox(height: 10.h),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.setOpacity(0.98),
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(16.sp),topRight: Radius.circular(16.sp))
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
            text: AppStrings.signInToYourAccount,
            fontFamily: AppFonts.segeoUiBold,
            fontSize: 24.sp,
            color: Colors.white,
            lineSpacing: 1.4,
          ),

        CustomText(
          text: AppStrings.enterYourUsernameAndPasswordToLogin,
          fontFamily: AppFonts.inter,
          fontSize: 12.sp,
          color: AppColors.white.setOpacity(0.8),
        ).marginOnly(top: 10.h,bottom: 20.h),
      ],
    ).marginOnly(top: 30.h,left: 24.w,right: 24.w);
  }

  Widget inputAndSubmissionSection({
    required LoginController controller,
    required BuildContext context,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CustomTextField(
          errorMessage: controller.errorMessageEmail,
          border: true,
          bgcolor: Colors.transparent,
          radius: 40.r,
          hintText: AppStrings.enterEmail,
          controller: controller.emailCtr,
          label: AppStrings.email,
          keyboardType: TextInputType.emailAddress,
          onChange: (value) => controller.validateEmail(),
          // suffixIcon: ImageViewer(
          //     height: 16.sp,
          //     width: 16.sp,
          //     url: AppAssets.iconEmail).paddingAll(14.sp),
        ),
        Obx(
          () => CustomTextField(
            errorMessage: controller.errorMessagePassword,
            border: true,
            bgcolor: Colors.transparent,
            radius: 40.r,
            hintText: AppStrings.passwordHint,
            controller: controller.passwordCtr,
            label: AppStrings.password,
            obsecureText: controller.passwordVisibility.value,
            keyboardType: TextInputType.visiblePassword,
            onChange: (value) => controller.validatePassword(),
            suffixIcon: GestureDetector(
              onTap: () {
                controller.togglePasswordVisibility();
              },
              child: Stack(
                alignment: Alignment.center,
                children: [
                  ImageViewer(
                      height: 12.sp,
                      width: 12.sp,
                      url: AppAssets.iconVisibility).paddingAll(14.sp),
                  if (!controller.passwordVisibility.value)
                    Transform.rotate(
                      angle: -45 * (3.14159265359 / 180),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 22.h,
                            width: 1.3.w,
                            color: AppColors.black,
                          ),
                          Container(
                            height: 22.h,
                            width: 1.5.w,
                            color: AppColors.white,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ).marginOnly(top: 10.h),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Obx(
                  () => GestureDetector(
                    onTap: () {
                      controller.rememberMe.value =
                          !controller.rememberMe.value;
                    },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 200),
                      height: 13.sp,
                      width: 13.sp,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3.r),
                        color: controller.rememberMe.value
                            ? AppColors.primary
                            : Colors.transparent,
                        border: Border.all(
                          color: controller.rememberMe.value?Colors.transparent: AppColors.black,
                          width: 1.5
                        ),
                      ),
                      child: Center(
                        child: controller.rememberMe.value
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
                  text: AppStrings.rememberMe,
                  fontSize: 12.sp,
                  fontFamily: AppFonts.interMedium,
                  color: AppColors.black.setOpacity(0.75),
                ).marginOnly(left: 8.w),
              ],
            ),
            Gesture(
              onPressed: () {
                Get.toNamed(AppRoutes.forgotPassword);
              },
              child: CustomText(
                text: "${AppStrings.forgotPassword}?",
                color: AppColors.primary,
                fontFamily: AppFonts.interMedium,
                fontSize: 12.sp,
              ).paddingSymmetric(horizontal: 5.w, vertical: 5.h),
            ),
          ],
        ),
        HeightBox(height: 23.h),
        Obx(
          () => controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : CustomButton(
                  text: AppStrings.login,
                  onTap: () {
                    controller.performLogin();
                  },

                ),
        ),
      ],
    ).paddingSymmetric(horizontal: 24.w).marginOnly(top: 25.h);
  }

  Widget bottomSection() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [


        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container( margin: EdgeInsets.only(right: 16.w),height: 1.h,width: 80.w,color: AppColors.grey.setOpacity(0.2),),
            CustomText(text: AppStrings.orLoginWith,fontFamily: AppFonts.inter,fontSize: 12.sp,color: AppColors.black.setOpacity(0.55),),
            Container( margin: EdgeInsets.only(left: 16.w),height: 1.h,width: 80.w,color: AppColors.grey.setOpacity(0.2),),

          ],
        ).marginOnly(top: 24.h,),


        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: (){
                controller.loginWithGoogle();
              },
              child: SocialLoginButton(

                  url: AppAssets.iconGoogle),
            ),
      
          ],
        ).marginOnly(top: 24.h,),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomText(text: AppStrings.dontHaveAnAccount, fontSize: 12.sp,fontFamily: AppFonts.interMedium,color: AppColors.black.setOpacity(0.5),),
            Gesture(
              onPressed: () {
                Get.offNamed(AppRoutes.register);
              },
              child: CustomText(
                text: AppStrings.signUp,
                lineSpacing: 2,
                fontSize: 14.sp,
                fontFamily: AppFonts.interSemiBold,
                color: AppColors.primary,
              ).paddingAll(4.sp),
            ),
          ],
        ).marginOnly(top: 32.h),
      ],
    ).paddingSymmetric(horizontal: 24.w);
  }


}
