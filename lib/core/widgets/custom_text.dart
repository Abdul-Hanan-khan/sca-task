import 'package:word_up/core/utills/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:get/get.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double ?fontSize;
  final Color? color;
  final String? fontFamily;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final bool? lineThrough;
  final bool? underLined;
  final double? lineSpacing;
  final double? letterSpacing;
  final int? maxLines;
  final TextOverflow? overflow;

  //  TextStyle? textStyle;

  // Constructor with optional parameters
  const CustomText(
      {super.key,
      required this.text,
      this.overflow,
      //    this.textStyle,
      this.fontSize,
      this.color,
      this.fontFamily,
      this.maxLines,
      this.fontWeight,
      this.underLined,
      this.textAlign,
      this.lineThrough,
      this.lineSpacing,
      this.letterSpacing
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text.tr,
      overflow: overflow ?? TextOverflow.ellipsis,
      style: TextStyle(
          fontSize: fontSize??16.sp,
          color: color ?? Colors.black,
          fontFamily: fontFamily,
          fontWeight: fontWeight,
          decoration: (lineThrough == true)
              ? TextDecoration.lineThrough
              : (underLined == true)
                  ? TextDecoration.underline
                  : TextDecoration.none,
          height: lineSpacing ?? 1,
        decorationThickness: underLined == true ? 1.2 : null,
        decorationColor: color ?? Colors.black,
        letterSpacing: letterSpacing
      ),
      maxLines: maxLines ?? 2,
      textAlign: textAlign,
    );
  }
}
