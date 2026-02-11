import 'package:fluttertoast/fluttertoast.dart';
import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/local_services/message_service.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/utills/app_fonts.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/utills/enums.dart';
import 'package:word_up/core/widgets/custom_text.dart';
import 'package:word_up/core/widgets/image_viewer.dart';
import 'package:word_up/modules/dashboard/Landing/controller/dashhboard_controller.dart';

import 'package:flutter/material.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';

import 'package:get/get.dart';
import 'package:word_up/modules/dashboard/cart/controller/cart_controller.dart';
import '../../../../core/utills/app_assets.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    DashboardController controller = Get.find();
    // ProfileController profileController = Get.find();

    return Container(
      height: 75.h,
      margin: EdgeInsets.only(bottom: 20.h),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 20.w),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(30.r),
              border: Border.all(color: AppColors.grey.setOpacity(0.3)),
              boxShadow: [
                BoxShadow(
                  color: AppColors.grey.setOpacity(0.1),
                  blurRadius: 3,
                  spreadRadius: 2,
                  offset: Offset(0, 0),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                bottomBarOption(
                  context: context,
                  index: 0,
                  iconPath: AppAssets.iconHome,
                  title: AppStrings.home,
                  onTap: () {
                    if (controller.selectedBottomBarIndex.value != 0)
                      // homeController.loadServices();
                      controller.changeScreen(0);
                  },
                ),
                bottomBarOption(
                  context: context,
                  index: 1,
                  title: AppStrings.cart,
                  iconPath: AppAssets.iconCart,
                  onTap: () {
                                     controller.changeScreen(1);

                  },
                ),
             
                bottomBarOption(
                  context: context,
                  index: 2,
                  title: AppStrings.order,
                  iconPath: AppAssets.iconOrder,
                  onTap: () {
                                     controller.changeScreen(2);

                  },
                ),

                bottomBarOption(
                  context: context,
                  index: 3,
                  iconPath: AppAssets.iconProfile,
                  title: AppStrings.profile,
                  onTap: () {
                   controller.changeScreen(3);
                    // profileController.fetchUserProfileInfo();
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget bottomBarOption({
    required BuildContext context,

    required String iconPath,
    required int index,
    required VoidCallback onTap,
    required String title
  }) {
    DashboardController controller = Get.find();

    return Obx(() {
      return InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.only(bottom: 10.h),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 2.sp,
                width: 30.w,
                margin: EdgeInsets.symmetric(horizontal: 5.w),
                color: controller.selectedBottomBarIndex.value == index
                    ? AppColors.primary
                    : Colors.transparent,
                // width: 50,
              ),
              Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ImageViewer(
                    url: iconPath,
                    height: 23.sp,
                    width: 23.sp,
                    color: controller.selectedBottomBarIndex.value == index
                        ? AppColors.primary
                        : AppColors.black,
                  ),
                  SizedBox(height: 4.h),
                  CustomText(text: title,fontSize: 13.sp,color: controller.selectedBottomBarIndex.value == index
                        ? AppColors.primary
                        : AppColors.black,),
                ],
              ).paddingOnly(top: 7),
              Container(),
            ],
          ),
        ),
      );
    });
  }
}
