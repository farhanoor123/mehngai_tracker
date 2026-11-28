import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/modules/home/home_view.dart';
import 'package:mehngai_tracker/modules/main/main_view_model.dart';
import 'package:mehngai_tracker/modules/search/search_view.dart';
import 'package:mehngai_tracker/shared/widgets/app_bottom_nav.dart';

/// Home + neeche ka bar. Tab badalne par screen badalti hai, bar wahi rehta hai.
class MainView extends GetView<MainViewModel> {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => PopScope(
        // Home par back dabane se app band hoti hai; doosre tab par pehle Home aata hai.
        canPop: controller.tab.value == 0,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) controller.setTab(0);
        },
        child: Scaffold(
          backgroundColor: AppColors.ground,
          body: IndexedStack(
            index: controller.tab.value,
            children: const [
              HomeView(),
              SearchView(),
              _SoonTab(
                title: 'Alerts',
                subtitle: 'Rate badle to sab se pehle aap ko pata chale',
                icon: Icons.notifications_none_rounded,
                step: 10,
              ),
              _SoonTab(
                title: 'Profile',
                subtitle: 'Aap ka trust score aur points yahan dikhenge',
                icon: Icons.person_outline_rounded,
                step: 12,
              ),
            ],
          ),
          bottomNavigationBar: AppBottomNav(
            currentIndex: controller.tab.value,
            onTab: controller.setTab,
            onAdd: controller.onAdd,
          ),
        ),
      ),
    );
  }
}

/// Jo tab abhi nahi bana, uski jagah yeh dikhta hai.
class _SoonTab extends StatelessWidget {
  const _SoonTab({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.step,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final int step;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppText.heading(size: 32, color: AppColors.deepGreen),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: AppText.body(size: 15, color: AppColors.muted),
            ),
            const Spacer(),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDDEFE6),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Icon(icon, size: 34, color: AppColors.deepGreen),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Jaldi aa raha hai',
                    style: AppText.heading(size: 20, color: AppColors.deepGreen),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Yeh screen Step $step mein banegi.',
                    style: AppText.body(size: 14, color: AppColors.muted),
                  ),
                ],
              ),
            ),
            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}