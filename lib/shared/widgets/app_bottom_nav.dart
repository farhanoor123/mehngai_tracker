import 'package:flutter/material.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';

/// Neeche ka bar: Home, Search, [+], Alerts, Profile.
/// Tab index: 0 Home, 1 Search, 2 Alerts, 3 Profile. Beech ka + alag button hai.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTab,
    required this.onAdd,
  });

  final int currentIndex;
  final ValueChanged<int> onTab;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SizedBox(
        height: 94,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 84,
              child: Container(
                padding: const EdgeInsets.fromLTRB(8, 0, 8, 14),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  border: Border(top: BorderSide(color: AppColors.border, width: 1.5)),
                ),
                child: Row(
                  children: [
                    Expanded(child: _item(0, 'Home', Icons.home_outlined, Icons.home_rounded)),
                    Expanded(child: _item(1, 'Search', Icons.search_rounded, Icons.search_rounded)),
                    const Expanded(child: SizedBox()),
                    Expanded(child: _item(2, 'Alerts', Icons.notifications_none_rounded, Icons.notifications_rounded)),
                    Expanded(child: _item(3, 'Profile', Icons.person_outline_rounded, Icons.person_rounded)),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 3,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: onAdd,
                  child: Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.green,
                      border: Border.all(color: AppColors.ground, width: 4),
                    ),
                    child: const Icon(Icons.add_rounded, size: 26, color: AppColors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(int index, String label, IconData icon, IconData activeIcon) {
    final selected = currentIndex == index;
    final color = selected ? AppColors.green : AppColors.muted;
    return InkWell(
      onTap: () => onTab(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(selected ? activeIcon : icon, size: 24, color: color),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppText.body(
              size: 12,
              weight: selected ? FontWeight.w700 : FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}