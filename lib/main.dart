
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:word_up/core/local_services/message_service.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/utills/size_config.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/routes/app_pages.dart';
import 'core/routes/app_routes.dart';
import 'modules/splash/initial_bindings.dart';
import 'package:firebase_core/firebase_core.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
  await MobileAds.instance.initialize();
  runApp(
    DevicePreview(
      // enabled: kDebugMode,
      enabled: false,
      builder: (context) => MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return GetMaterialApp(
      theme: ThemeData(
        primaryColor: AppColors.primary,
        

      ),

      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      initialBinding: InitialBinding(),
      getPages: AppPages.routes,
      scaffoldMessengerKey: MessageService.messengerKey,
    );
  }
}




