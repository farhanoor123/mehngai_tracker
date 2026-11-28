import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/bindings/initial_binding.dart';
import 'package:mehngai_tracker/app/routes/app_pages.dart';
import 'package:mehngai_tracker/app/routes/app_routes.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
  runApp(const MehngaiTrackerApp());
}

class MehngaiTrackerApp extends StatelessWidget {
  const MehngaiTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Mehngai Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialBinding: InitialBinding(),
      initialRoute: Routes.splash,
      getPages: AppPages.pages,
      defaultTransition: Transition.fadeIn,
    );
  }
}