import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/utills/app_assets.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/widgets/image_viewer.dart';
import 'package:flutter/material.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:get/get.dart';
// ignore: must_be_immutable
class AppBarButton extends StatelessWidget {
  String? iconUrl;
  VoidCallback? onPressed;

  AppBarButton({super.key, this.iconUrl, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed ??
          () {
            Get.back();
          },
      child: Container(
        height: 38.sp,
        width: 38.sp,
        padding: EdgeInsets.all( 11.sp),
        decoration: BoxDecoration(

            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.r)),
        child: ImageViewer(url: iconUrl ?? AppAssets.iconArrowBack),
      ),
    );
  }
}
