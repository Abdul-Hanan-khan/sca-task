import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';

import 'package:word_up/core/utills/app_assets.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/utills/app_fonts.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/widgets/base_scaffold.dart';

import 'package:word_up/core/widgets/custom_text.dart';
import 'package:word_up/core/widgets/image_viewer.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:word_up/modules/splash/splash_controller.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  final SplashController controller = Get.find();

  late AnimationController _firstTextController;
  late AnimationController _secondTextController;

  late Animation<Offset> _firstTextAnimation;
  late Animation<Offset> _secondTextAnimation;

  bool isExiting = false;

  @override
  void initState() {
    super.initState();

    _firstTextController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _secondTextController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _firstTextAnimation = Tween<Offset>(
      begin: const Offset(-1.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _firstTextController,
      curve: Curves.easeOut,
    ));

    _secondTextAnimation = Tween<Offset>(
      begin: const Offset(1.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _secondTextController,
      curve: Curves.easeOut,
    ));

    _firstTextController.forward();
    _secondTextController.forward();

    Future.delayed(const Duration(milliseconds: 3700), () {
      setState(() {
        isExiting = true;


        _firstTextAnimation = Tween<Offset>(
          begin: Offset.zero,
          end: const Offset(1.5, 0),
        ).animate(CurvedAnimation(
          parent: _firstTextController,
          curve: Curves.easeIn,
        ));


        _secondTextAnimation = Tween<Offset>(
          begin: Offset.zero,
          end: const Offset(-1.5, 0),
        ).animate(CurvedAnimation(
          parent: _secondTextController,
          curve: Curves.easeIn,
        ));

        _firstTextController.reset();
        _secondTextController.reset();

        _firstTextController.forward();
        _secondTextController.forward();
      });
    });

  }

  @override
  void dispose() {
    _firstTextController.dispose();
    _secondTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      backgroundColor: AppColors.appBackground,
      statusBarColor: Colors.transparent,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ImageViewer(url: AppAssets.appIcon,height: 100.sp,width:  100.sp,fit: BoxFit.fill,),
            // const SizedBox(height: 20),
            SlideTransition(
              position: _firstTextAnimation,
                child: CustomText(
                  text: AppStrings.sca.toUpperCase(),
                  textAlign: TextAlign.center,
                  fontSize: 32.sp,
                  color: AppColors.black,
                  fontFamily: AppFonts.segeoUiBold,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              //),
            ),
            const SizedBox(height: 10),
            SlideTransition(
              position: _secondTextAnimation,

                child:
                CustomText(
                  text: AppStrings.sourceCodeAcadmia.toUpperCase(),
                  textAlign: TextAlign.center,
                  fontSize: 13.sp,
                  color: AppColors.black.setOpacity(0.7),
                  fontFamily: AppFonts.segoeUiSemiBold,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),


              // ),
            ),
          ],
        ),
      ),
    );
  }

}
