import 'package:flutter_base/base/presentation/base_get_page.dart';
import 'package:get/get.dart';
import 'package:flutter_base/presentation/screen/sign_in/sign_in_screen.dart';
import 'package:flutter_base/presentation/screen/sign_in/signin_binding.dart';
import 'package:flutter_base/presentation/screen/sign_up/signup_binding.dart';
import 'package:flutter_base/presentation/screen/sign_up/signup_screen.dart';
import 'package:flutter_base/presentation/screen/splash/splash_binding.dart';
import 'package:flutter_base/presentation/screen/splash/splash_screen.dart';
import 'package:flutter_base/presentation/screen/welcome/welcome_binding.dart';
import 'package:flutter_base/presentation/screen/welcome/welcome_screen.dart';
import 'package:flutter_base/config/routes/app_routes.dart';

class AppPages {
  static final List<GetPage<dynamic>> features = <GetPage<dynamic>>[
    BaseGetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    BaseGetPage(
      name: AppRoutes.signUp,
      page: () => const SignUpScreen(),
      binding: SignUpBinding(),
    ),
    BaseGetPage(
      name: AppRoutes.welcome,
      page: () => const WelcomeScreen(),
      binding: WelcomeBinding(),
    ),
    BaseGetPage(
      name: AppRoutes.signIn,
      page: () => const SignInScreen(),
      binding: SignInBinding(),
    ),
  ];
}
