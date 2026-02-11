import 'package:fluttertoast/fluttertoast.dart';
import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/utills/app_assets.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/utills/app_fonts.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/utills/utilities.dart';
import 'package:word_up/core/widgets/constants.dart';
import 'package:word_up/core/widgets/custom_button.dart';
import 'package:word_up/core/widgets/custom_text.dart';
import 'package:word_up/core/widgets/image_viewer.dart';
import 'package:flutter/material.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:get/get.dart';

class MessageService {
  static GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  static final DeBouncer _deBouncer = DeBouncer(milliseconds: 200);

  static void showSnackBar({
    required String message,
    bool? isSuccess,
    Duration? snackBarDuration,
  }) {
    _deBouncer.run(
      () => Get.snackbar(
        "",
        message.tr,
        titleText: const SizedBox(),
        // Hide default title
        messageText: Row(
          children: [
            Icon(
              isSuccess ?? false ? Icons.check_circle : Icons.error,
              color: Colors.white,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message.tr,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: isSuccess ?? false ? Colors.green : Colors.red,
        snackPosition: SnackPosition.TOP,
        // Show at top
        dismissDirection: DismissDirection.up,
        // Dismiss upwards
        borderRadius: 10,
        margin: const EdgeInsets.only(top: 20, left: 10, right: 10),
        duration: snackBarDuration ?? const Duration(seconds: 3),
        animationDuration: const Duration(milliseconds: 300),
        isDismissible: true,
        forwardAnimationCurve: Curves.easeOut,
        reverseAnimationCurve: Curves.easeIn,
      ),
    );
  }

  static void showToast({
    required String message,
    Toast toastLength = Toast.LENGTH_SHORT,
    ToastGravity gravity = ToastGravity.BOTTOM,
    Color backgroundColor = Colors.red,
    Color textColor = Colors.white,
    double fontSize = 15,
    String? fontAsset,
    int timeInSecForIosWeb = 2,
  }) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: toastLength,
      gravity: gravity,
      timeInSecForIosWeb: timeInSecForIosWeb,
      backgroundColor: backgroundColor,
      textColor: textColor,
      fontSize: fontSize.sp,
      fontAsset: fontAsset,
    );
  }

  static void showAlertDialog({
    String title = "Alert",
    String content = "Are you sure?",
    String confirmText = "OK",
    String cancelText = "Cancel",
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    bool barrierDismissible = true,
    Color? cancelTextColor,
    Color? confirmTextColor,
    Color? backgroundColor,
  }) {
    Get.dialog(
      AlertDialog(
        title: CustomText(text: title,fontFamily: AppFonts.segeoUiBold,),
        content: CustomText(text: content,maxLines: 5,lineSpacing: 1.2,),
        backgroundColor: backgroundColor ?? Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
        actions: [
          if (onCancel != null)
            TextButton(
              onPressed: () {
                onCancel();
              },
              child: CustomText(
                text: cancelText,
                fontSize: 12.sp,
                color: cancelTextColor ?? AppColors.primary,
              ),
            ),
          TextButton(
            onPressed: () {
              if (onConfirm != null) onConfirm();
            },
            child: CustomText(
              text: confirmText,
              fontSize: 12.sp,
              color: confirmTextColor ?? AppColors.primary,
            ),
          ),
        ],
      ),
      barrierDismissible: barrierDismissible,
    );
  }

  static void showSimpleDialog({
    String? title,
    String? message,
    String? positiveText,
    String? iconPath,
    Widget? content,
    VoidCallback? positiveCallBack,
    bool showCancelIcon = false,
    bool barrierDismissible = true,
    double? spacingBetweenIconAndContent,
    Color? backgroundColor,
    bool? isSuccess,
  }) async {
    await Future.delayed(Duration(milliseconds: 500), () {
      Get.dialog(
        Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: Get.width * 0.9),
            child: Material(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20.r),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 24.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(width: Get.width,height: 10.h,),
                    isSuccess == true
                        ? Container(
                            height: 57.sp,
                            width: 57.sp,
                            margin: EdgeInsets.only(bottom: 16.h, ),
                            decoration: BoxDecoration(
                              color: AppColors.green.setOpacity(0.85),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Icon(
                                Icons.check_rounded,
                                color: AppColors.white,
                                size: 35.sp,
                              ),
                            ),
                          )
                        : ImageViewer(
                            url: iconPath?? AppAssets.iconWarning,
                          ).marginOnly(bottom: 16.h,),
                    if (title != null)
                      CustomText(
                        text: title,
                        fontSize: 24.sp,
                        fontFamily: AppFonts.segoeUiSemiBold,
                      ),
                    if (message != null)
                      SizedBox(
                        width: Get.width * .65,
                        child: CustomText(
                          text: message,
                          fontSize: 12.sp,
                          textAlign: TextAlign.center,
                          fontWeight: FontWeight.normal,
                          fontFamily: AppFonts.inter,
                          color: AppColors.black.setOpacity(0.5),
                          lineSpacing: 1.3,
                          maxLines: 5,
                        ),
                      ).marginOnly(top: 14.h),
                    HeightBox(height: spacingBetweenIconAndContent ?? 24.h),
                    if (content != null)
                      content
                    else
                      CustomButton(
                        text: positiveText ?? AppStrings.okay,
                        onTap: () {
                          Get.back();
                          if (positiveCallBack != null) positiveCallBack();
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        transitionCurve: Curves.bounceOut,
        transitionDuration: const Duration(milliseconds: 500),
        barrierDismissible: barrierDismissible,
      );
    });
  }

  static void showWarningDialog({
    required String title,
    required String message,
    bool barrierDismissible = true,
    required String iconPath,
    Color? backgroundColor,
    VoidCallback? onYes,
  }) async {
    Get.dialog(
      AlertDialog(
        // surfaceTintColor: AppColors.white,
        content: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.grey.setOpacity(0.3),
                spreadRadius: 3.r,
                blurRadius: 7.r,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 64.sp,
                width: 64.sp,
                margin: EdgeInsets.only(top: 24.h),
                decoration: BoxDecoration(
                  // color: AppColors.primary.setOpacity(0.07),
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary.setOpacity(0.2)),

                  // borderRadius: BorderRadius.circular(10.r),
                ),
                child: Center(
                  child: ImageViewer(
                    url: iconPath,
                    color: AppColors.error,
                    height: 20.sp,
                    width: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              CustomText(
                text: title,
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ).marginOnly(bottom: 12.h),
              SizedBox(
                width: Get.width * .85,
                child: CustomText(
                  text: message,
                  fontSize: 12.sp,
                  textAlign: TextAlign.center,
                  color: AppColors.grey,
                  fontFamily: AppFonts.inter,
                  maxLines: 5,
                ).marginSymmetric(horizontal: 10.w),
              ).marginOnly(top: 5.h),

              HeightBox(height: 20.h),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Get.back();
                    },
                    child: CustomText(
                      text: AppStrings.no,
                      fontSize: 16.sp,
                      color: AppColors.primary,
                      fontFamily: AppFonts.interMedium,
                    ),
                  ),
                  TextButton(
                    onPressed: onYes,
                    child: CustomText(
                      text: AppStrings.yes,
                      fontSize: 16.sp,
                      fontFamily: AppFonts.interMedium,
                    ),
                  ),
                ],
              ),
              HeightBox(height: 10.h),
            ],
          ),
        ),
        backgroundColor: backgroundColor ?? Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      transitionCurve: Curves.bounceOut,
      transitionDuration: const Duration(milliseconds: 500),
      barrierDismissible: barrierDismissible,
      barrierColor: AppColors.white.setOpacity(0.5),
    );
  }
}
