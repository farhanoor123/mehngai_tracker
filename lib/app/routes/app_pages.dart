import 'package:get/get.dart';

import 'package:mehngai_tracker/app/routes/app_routes.dart';
import 'package:mehngai_tracker/modules/api_check/api_check_binding.dart';
import 'package:mehngai_tracker/modules/api_check/api_check_view.dart';
import 'package:mehngai_tracker/modules/area/area_binding.dart';
import 'package:mehngai_tracker/modules/area/area_view.dart';
import 'package:mehngai_tracker/modules/login/login_binding.dart';
import 'package:mehngai_tracker/modules/login/login_view.dart';
import 'package:mehngai_tracker/modules/main/main_binding.dart';
import 'package:mehngai_tracker/modules/main/main_view.dart';
import 'package:mehngai_tracker/modules/splash/splash_binding.dart';
import 'package:mehngai_tracker/modules/splash/splash_view.dart';
import 'package:mehngai_tracker/modules/welcome/welcome_binding.dart';
import 'package:mehngai_tracker/modules/welcome/welcome_view.dart';

/// Har route ke saath uski View aur Binding (ViewModel ka intezam) jura hota hai.
abstract final class AppPages {
  static final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage<dynamic>(
      name: Routes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage<dynamic>(
      name: Routes.welcome,
      page: () => const WelcomeView(),
      binding: WelcomeBinding(),
    ),
    GetPage<dynamic>(
      name: Routes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage<dynamic>(
      name: Routes.area,
      page: () => const AreaView(),
      binding: AreaBinding(),
    ),
    GetPage<dynamic>(
      name: Routes.main,
      page: () => const MainView(),
      binding: MainBinding(),
    ),
    GetPage<dynamic>(
      name: Routes.apiCheck,
      page: () => const ApiCheckView(),
      binding: ApiCheckBinding(),
    ),
  ];
}