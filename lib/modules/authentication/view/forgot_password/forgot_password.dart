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
import 'package:word_up/core/widgets/gesture.dart';
import 'package:word_up/core/widgets/image_viewer.dart';
import 'package:word_up/modules/authentication/controller/forgot_password_controller.dart';
import 'package:flutter/material.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class ForgotPasswordView extends StatelessWidget {
  ForgotPasswordView({super.key});

  ForgotPasswordController controller = Get.find();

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

                    // HeightBox(height: 10.h),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.setOpacity(0.98),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(16.sp),
                            topRight: Radius.circular(16.sp),
                          ),
                        ),
                        child: getEmailSection(context),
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
          text: AppStrings.forgotPassword,
          fontFamily: AppFonts.segeoUiBold,
          fontSize: 24.sp,
          color: Colors.white,
          lineSpacing: 1.4,
        ).marginOnly(top: 12.h),

        CustomText(
          text: AppStrings.enterYourEmailAndWeWillSendCode,
          fontFamily: AppFonts.inter,
          fontSize: 12.sp,
          lineSpacing: 1.3,
          color: AppColors.white.setOpacity(0.8),
        ).marginOnly(top: 10.h, bottom: 20.h),
      ],
    ).marginOnly(top: 10.h, left: 24.w, right: 24.w);
  }

  Widget getEmailSection(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          errorMessage: controller.errorMessageEmail,
          border: true,
          bgcolor: Colors.transparent,
          radius: 30.r,
          hintText: AppStrings.enterEmail,
          controller: controller.emailCtr,
          label: AppStrings.email,
          keyboardType: TextInputType.emailAddress,
          spacingIfPrefixIsNull: 5.w,
          // suffixIcon: ImageViewer(url: AppAssets.iconEmail).paddingAll(14.sp),
          onChange: (value) => controller.validateEmail(value),
        ),
        HeightBox(height: 20.h),
        CustomButton(
          text: AppStrings.reset,
          processing: controller.sendingEmail,
          onTap: () {
            controller.sendResetEmail();
          },
        ),
      ],
    ).paddingSymmetric(horizontal: 24.w).marginOnly(top: 25.h);
  }
}
