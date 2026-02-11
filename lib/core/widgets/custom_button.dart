
import 'package:get/get.dart';
import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/utills/app_fonts.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';




class CustomButton extends StatelessWidget {
  final Color? buttonColor;
  final Color? textColor;
  final String ?text;
  final double? height;
  final double? width;
  final double? borderRadius;
  final VoidCallback onTap;
  final bool? showBorder;
  final bool? avoidDuplication;
  final Color? borderColor;
  final double? textSize;
  final Widget? trailing;
  final Widget? leading;
  final RxBool processing;

   CustomButton(
      {super.key,
        this.buttonColor,
        this.text,
        this.textColor,
        this.textSize,
        this.height,
        this.showBorder,
        this.borderColor,
        this.borderRadius,
        this.width,
        this.avoidDuplication,
       required this.onTap,
        this.trailing,
        this.leading,
        RxBool? processing

      }):processing = processing??false.obs;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // avoidDuplication: avoidDuplication,
      onTap: () {
        if(!processing.value){

          onTap();
        }
      }
          ,
      child: Obx(
        ()=> Container(
          height: height ?? 48.0.h, // Default height if not provided
          width: width ?? double.infinity,
          decoration: BoxDecoration(
              border: Border.all(
                  color: showBorder ?? false
                      ? borderColor ?? AppColors.primary
                      : Colors.transparent),
              color: (buttonColor??AppColors.primary).setOpacity(processing.value? 0.2:1),
              borderRadius: BorderRadius.circular(borderRadius ?? 30.r)),
          child: Center(
            child: processing.value?CircularProgressIndicator(color: AppColors.primary,): Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if(leading!= null) leading!,

                CustomText(
                  text: text??AppStrings.continueText,
                  color: textColor ?? AppColors.white,
                  fontSize: textSize ?? 16.sp,
                  fontFamily: AppFonts.segoeUiSemiBold,
                ),
                if(trailing!= null) trailing!
              ],
            ),
          ),
        ),
      ),
    );
  }
}