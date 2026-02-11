import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ignore: must_be_immutable
class BaseScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget? drawer;
  final Widget body;
  final Widget? bottomNavBar;
  final Widget? fab;
  bool? top;
  bool? bottom;
  bool? resizeToAvoidBottomInset;
  Color? backgroundColor;
  Color? statusBarColor;
  Brightness? statusBarIconBrightness;
  DeviceOrientation? deviceOrientation;

  BaseScaffold({
    required this.body,
    this.appBar,
    this.drawer,
    this.bottomNavBar,
    this.fab,
    this.top,
    this.bottom,
    this.backgroundColor,
    this.statusBarColor,
    this.statusBarIconBrightness,
    this.resizeToAvoidBottomInset,
    this.deviceOrientation,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Ensuring the correct status bar style is applied after the screen is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarColor:
              statusBarColor?? AppColors.primary,
          statusBarIconBrightness: statusBarIconBrightness ?? Brightness.dark,
        ),
      );
    });

    return Scaffold(
      backgroundColor: backgroundColor ?? AppColors.appBackground,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset ?? true,
      appBar: appBar,
      drawer: drawer,
      body: SafeArea(
        top: top ?? false,
        bottom: bottom ?? false,
        child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: ()=> FocusScope.of(context).unfocus(),
              child: body),
      ),
      floatingActionButton: fab,
      bottomNavigationBar: bottomNavBar,
    );
  }
}
