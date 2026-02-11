
import 'package:word_up/core/routes/app_routes.dart';
import 'package:word_up/modules/authentication/bindings/authentication_binding.dart';
import 'package:word_up/modules/authentication/view/forgot_password/change_password.dart';
import 'package:word_up/modules/authentication/view/forgot_password/forgot_password.dart';
import 'package:word_up/modules/authentication/view/login.dart';
import 'package:word_up/modules/authentication/view/register/register.dart';
import 'package:get/get.dart';
import 'package:word_up/modules/dashboard/Landing/binding/dashboard_bindings.dart';
import 'package:word_up/modules/dashboard/Landing/view/dashboard.dart';
import 'package:word_up/modules/splash/splash_screen.dart';


class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashScreen(),

    ),

    GetPage(
      name: AppRoutes.login,
      page: () => LoginView(),
      binding: AuthenticationBinding()
    ),

    GetPage(
      name: AppRoutes.register,
      page: () => RegisterView(),
      binding: AuthenticationBinding()
    ),

    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => ForgotPasswordView(),
        binding: AuthenticationBinding()
    ),

    GetPage(
      name: AppRoutes.changePassword,
      page: () => ChangePassword(),
        binding: AuthenticationBinding()
    ),

    GetPage(
      name: AppRoutes.dashboard,
      page: () => DashboardView(),
        binding: DashboardBindings()
    ),


  ];
}