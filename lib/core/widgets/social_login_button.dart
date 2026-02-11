import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/widgets/image_viewer.dart';
import 'package:flutter/material.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';

class SocialLoginButton extends StatelessWidget {
   const SocialLoginButton({super.key,required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.h,
      width: 150.w,

      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [BoxShadow(color: AppColors.grey.setOpacity(0.15),blurRadius: 3,spreadRadius: 1)]
      ),
      child: Center(child: ImageViewer(
          height: 18.sp,
          width: 18.sp,
          url: url),),
    );
  }
}