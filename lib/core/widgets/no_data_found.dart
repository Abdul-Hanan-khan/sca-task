
import 'package:word_up/core/utills/app_assets.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:flutter_svg/svg.dart';

// ignore: must_be_immutable
class NoDataFound extends StatelessWidget {
  String ? message;
   NoDataFound({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
              height: 200.sp,
              width: 400.sp,
              child: SvgPicture.asset(AppAssets.noDataFound)),
          CustomText(text: message?? AppStrings.noDataFound)
      
      
        ],
      ),
    );
  }
}
