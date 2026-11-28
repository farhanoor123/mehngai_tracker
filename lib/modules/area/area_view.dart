import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/data/models/area.dart';
import 'package:mehngai_tracker/modules/area/area_view_model.dart';
import 'package:mehngai_tracker/shared/widgets/back_btn.dart';

class AreaView extends GetView<AreaViewModel> {
  const AreaView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ground,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BackBtn(),
                    const SizedBox(height: 20),
                    Text(
                      'Aap kahan rehte hain?',
                      style: AppText.heading(size: 32, color: AppColors.deepGreen)
                          .copyWith(height: 1.1, letterSpacing: -0.5),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Apna area chunein, taake aap ko apne mohalle ke sahi rate milein.',
                      style: AppText.body(size: 15, color: AppColors.muted).copyWith(height: 1.5),
                    ),
                    const SizedBox(height: 22),
                    _LocationButton(onTap: controller.useMyLocation),
                    const SizedBox(height: 14),
                    _SearchField(controller: controller),
                    const SizedBox(height: 18),
                    _CityChips(controller: controller),
                    const SizedBox(height: 16),
                    Obx(
                      () => Text(
                        '${controller.city.value} ke areas'.toUpperCase(),
                        style: AppText.body(size: 12.5, weight: FontWeight.w700, color: AppColors.muted)
                            .copyWith(letterSpacing: 1.2),
                      ),
                    ),
                    const SizedBox(height: 10),
                    _AreaList(controller: controller),
                  ],
                ),
              ),
            ),
            _BottomBar(controller: controller),
          ],
        ),
      ),
    );
  }
}

class _LocationButton extends StatelessWidget {
  const _LocationButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.paleGreen,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: CustomPaint(
          painter: _DashedBorderPainter(color: AppColors.green, radius: 16),
          child: SizedBox(
            height: 56,
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.my_location_rounded, size: 20, color: AppColors.downText),
                const SizedBox(width: 10),
                Text(
                  'Meri location se dhoondein',
                  style: AppText.body(size: 16, weight: FontWeight.w600, color: AppColors.downText),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Flutter mein dashed border nahi hota, is liye khud banaya.
class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)));
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        canvas.drawPath(metric.extractPath(distance, distance + 6), paint);
        distance += 10;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter old) =>
      old.color != color || old.radius != radius;
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller});
  final AreaViewModel controller;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color c) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: c, width: 1.5),
        );
    return SizedBox(
      height: 54,
      child: TextField(
        controller: controller.searchController,
        onChanged: controller.onSearchChanged,
        textInputAction: TextInputAction.search,
        cursorColor: AppColors.green,
        style: AppText.body(size: 16),
        decoration: InputDecoration(
          hintText: 'Area ya mohalla likhein',
          hintStyle: AppText.body(size: 16, color: AppColors.muted),
          prefixIcon: const Icon(Icons.search_rounded, size: 20, color: AppColors.muted),
          filled: true,
          fillColor: AppColors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
          enabledBorder: border(AppColors.border),
          focusedBorder: border(AppColors.green),
        ),
      ),
    );
  }
}

class _CityChips extends StatelessWidget {
  const _CityChips({required this.controller});
  final AreaViewModel controller;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Obx(
        () => Row(
          children: [
            for (final c in controller.cities) ...[
              _CityChip(
                label: c.name,
                selected: controller.city.value == c.name,
                onTap: () => controller.selectCity(c.name),
              ),
              const SizedBox(width: 8),
            ],
          ],
        ),
      ),
    );
  }
}

class _CityChip extends StatelessWidget {
  const _CityChip({required this.label, required this.selected, required this.onTap});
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

class _AreaList extends StatelessWidget {
  const _AreaList({required this.controller});
  final AreaViewModel controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final areas = controller.visibleAreas;
      final selected = controller.area.value;
      if (areas.isEmpty) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Center(
            child: Text(
              'Is naam ka koi area nahi mila',
              style: AppText.body(size: 14, color: AppColors.muted),
            ),
          ),
        );
      }
      return Column(
        children: [
          for (final a in areas) ...[
            _AreaTile(
              area: a,
              selected: a.name == selected,
              onTap: () => controller.selectArea(a.name),
            ),
            const SizedBox(height: 10),
          ],
        ],
      );
    });
  }
}

class _AreaTile extends StatelessWidget {
  const _AreaTile({required this.area, required this.selected, required this.onTap});
  final Area area;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 60),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.green : AppColors.border,
            width: selected ? 2 : 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(area.name, style: AppText.body(size: 16, weight: FontWeight.w600)),
                  if (area.note != null) ...[
                    const SizedBox(height: 1),
                    Text(area.note!, style: AppText.body(size: 12.5, color: AppColors.muted)),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? AppColors.green : Colors.transparent,
                border: selected ? null : Border.all(color: const Color(0xFFC9CFC9), width: 2),
              ),
              child: selected
                  ? const Icon(Icons.check_rounded, size: 16, color: AppColors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.controller});
  final AreaViewModel controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      decoration: const BoxDecoration(
        color: AppColors.ground,
        border: Border(top: BorderSide(color: AppColors.border, width: 1.5)),
      ),
      child: SizedBox(
        height: 58,
        child: Obx(
          () => FilledButton(
            onPressed: controller.confirm,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.green,
              foregroundColor: AppColors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            ),
            child: Text(
              '${controller.area.value} ke saath shuru karein',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.body(size: 17, weight: FontWeight.w600, color: AppColors.white),
            ),
          ),
        ),
      ),
    );
  }
}