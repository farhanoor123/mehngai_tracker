import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/modules/splash/splash_view_model.dart';
import 'package:mehngai_tracker/shared/widgets/app_logo.dart';

class SplashView extends GetView<SplashViewModel> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    // controller ko zinda karne ke liye ek dafa access zaroori hai
    controller;
    return Scaffold(
      backgroundColor: AppColors.deepGreen,
      body: SafeArea(
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: 1),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeOutCubic,
            builder: (context, t, child) => Opacity(
              opacity: t,
              child: Transform.translate(offset: Offset(0, (1 - t) * 16), child: child),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppLogo(size: 92, dark: true),
                const SizedBox(height: 22),
                Text(
                  'Mehngai Tracker',
                  style: AppText.heading(size: 30, color: AppColors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  'Pakistan ke asli rate, awam ke liye',
                  style: AppText.body(size: 14, color: AppColors.mint),
                ),
                const SizedBox(height: 36),
                const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.4,
                    color: AppColors.amber,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
