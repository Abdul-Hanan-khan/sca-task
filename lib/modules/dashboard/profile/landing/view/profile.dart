import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/routes/app_routes.dart';
import 'package:word_up/core/utills/app_assets.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/utills/app_fonts.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/widgets/custom_button.dart';

import 'package:word_up/core/widgets/custom_text.dart';

import 'package:word_up/core/widgets/image_viewer.dart';
import 'package:word_up/modules/dashboard/profile/landing/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class ProfileView extends StatelessWidget {
  ProfileView({super.key});

  ProfileController controller = Get.find();


  @override
  Widget build(BuildContext context) {
    // controller.fetchUserProfileInfo();
    return Column(
      children: [
        SizedBox(height: 75.h),
        _appbar(),

        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
            await  controller.fetchUserProfileInfo();
            },
            child: SingleChildScrollView(
              child: Column(
                children: [_userDetails(),  _bottomSection()],
              ).marginSymmetric(horizontal: 24.w),
            ),
          ),
        ),
      ],
    );
  }

  Widget _appbar() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: 20.sp, width: 20.sp),
            CustomText(
              text: AppStrings.profile,
              fontFamily: AppFonts.segoeUiSemiBold,
              fontSize: 20.sp,
            ),
           
            
            ImageViewer(
                height: 20.sp,
                width: 20.sp,
                url: AppAssets.iconSettings,
              ),
           
          ],
        ),
        SizedBox(height: 10.h),
      ],
    ).paddingSymmetric(horizontal: 24.w);
  }

  Widget _userDetails() {
    return Container(
      margin: EdgeInsets.only(top: 32.h),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      constraints: BoxConstraints(minHeight: 100.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(20.sp),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.grey.setOpacity(0.15)),
            ),
            child: ImageViewer(
              width: 40.sp,
              height: 40.sp,
              url: AppAssets.iconUser,
            ),
          ),

          Expanded(
            child: Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomText(
                        text: controller.sessionService.user.fullName.value,
                        fontSize: 20.sp,
                        letterSpacing: 0.6.sp,
                        fontFamily: AppFonts.segoeUiSemiBold,
                      ),
                    
                  
                    ],
                  ),
                  CustomText(
                    text: controller.sessionService.user.email.value,
                    fontSize: 12.sp,
                    fontFamily: AppFonts.inter,
                    color: AppColors.black.setOpacity(0.6),
                  ).marginOnly(top: 5.h, left: 1.w),
                ],
              ).marginOnly(left: 14.w),
            ),
          ),
        ],
      ),
    );
  }



  Widget _bottomSection() {
    return Column(
      children: [
CustomButton(
          onTap: () {
            controller.logout();
          },
          buttonColor: AppColors.white,
          text: AppStrings.logout,
          textColor: AppColors.error,
          height: 48.h,
        ).marginOnly(top: 16.h),

        FutureBuilder<Map<String, String>>(
          future: controller.getAppVersion(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const SizedBox();
            }

            final version = snapshot.data!['version'];
            final build = snapshot.data!['build'];

            return CustomText(
              text: "Version: $version • Build: $build© 2025 Bernie Games. All rights reserved.",
              maxLines: 3,
              fontFamily: AppFonts.inter,
              fontSize: 12.sp,
              lineSpacing: 1.3,
              color: AppColors.black.setOpacity(0.6),
              textAlign: TextAlign.center,
            );
          },
        ).marginOnly(top: 50.h),
      
      ],
    ).marginOnly(top: 16.w);
  }


}
