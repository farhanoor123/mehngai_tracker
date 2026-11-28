import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/core/utils/formatters.dart';
import 'package:mehngai_tracker/modules/hafta/hafta_view_model.dart';
import 'package:mehngai_tracker/shared/widgets/back_btn.dart';
import 'package:mehngai_tracker/shared/widgets/price_row.dart';

class HaftaView extends GetView<HaftaViewModel> {
  const HaftaView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BackBtn(),
              const SizedBox(height: 20),
              Text(
                'Is hafte kya badla?',
                style: AppText.heading(size: 32, color: AppColors.deepGreen)
                    .copyWith(height: 1.1, letterSpacing: -0.5),
              ),
              const SizedBox(height: 10),
              Obx(() {
                final week = controller.weekEnded;
                final label = week == null
                    ? 'Pichle hafte se muqabla'
                    : 'Pichle hafte se muqabla · PBS ${Fmt.dayMonth(week)}';
                return Text(
                  label,
                  style: AppText.body(size: 15, color: AppColors.muted).copyWith(height: 1.5),
                );
              }),
              const SizedBox(height: 20),
              Obx(
                () => Row(
                  children: [
                    _TabChip(
                      label: 'Mehnge hue (${controller.risers.length})',
                      selected: controller.tab.value == 0,
                      onTap: () => controller.setTab(0),
                    ),
                    const SizedBox(width: 8),
                    _TabChip(
                      label: 'Sasti hui (${controller.fallers.length})',
                      selected: controller.tab.value == 1,
                      onTap: () => controller.setTab(1),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Obx(() {
                final items = controller.visible;
                if (items.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Center(
                      child: Text(
                        'Is hafte koi tabdeeli nahi',
                        style: AppText.body(size: 14, color: AppColors.muted),
                      ),
                    ),
                  );
                }
                return Column(
                  children: [
                    for (final item in items) ...[
                      PriceRow(item: item, onTap: () => controller.onItemTap(item)),
                      const SizedBox(height: 8),
                    ],
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabChip extends StatelessWidget {
  const _TabChip({required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.green : AppColors.white,
          borderRadius: BorderRadius.circular(999),
          border: selected ? null : Border.all(color: AppColors.border, width: 1.5),
        ),
        child: Text(
          label,
          style: AppText.body(
            size: 14,
            weight: FontWeight.w600,
            color: selected ? AppColors.white : AppColors.ink,
          ),
        ),
      ),
    );
  }
}