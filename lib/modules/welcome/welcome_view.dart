import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/core/utils/formatters.dart';
import 'package:mehngai_tracker/data/models/price_item.dart';
import 'package:mehngai_tracker/modules/welcome/welcome_view_model.dart';
import 'package:mehngai_tracker/shared/widgets/change_pill.dart';

class WelcomeView extends GetView<WelcomeViewModel> {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _TopBar(controller: controller),
                      const SizedBox(height: 24),
                      _HeroCard(controller: controller),
                      const Spacer(),
                      const SizedBox(height: 24),
                      Text(
                        'Sasta kahan hai?\nAb pata chalega.',
                        style: AppText.heading(size: 34, color: AppColors.deepGreen)
                            .copyWith(height: 1.1, letterSpacing: -0.5),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Aap ke mohalle ki dukano ke rate, awam khud update karti hai. '
                        'Khareedne se pehle compare karein, aur har mahine bachat karein.',
                        style: AppText.body(size: 16, color: AppColors.muted)
                            .copyWith(height: 1.5),
                      ),
                      const SizedBox(height: 28),
                      _Footer(controller: controller),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.controller});
  final WelcomeViewModel controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Obx(
          () => Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.border, width: 1.5),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _LangButton(
                  label: 'English',
                  selected: controller.isEnglish.value,
                  onTap: () => controller.setEnglish(true),
                ),
                _LangButton(
                  label: 'Roman Urdu',
                  selected: !controller.isEnglish.value,
                  onTap: () => controller.setEnglish(false),
                ),
              ],
            ),
          ),
        ),
        TextButton(
          onPressed: controller.skip,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.muted,
            minimumSize: const Size(44, 44),
          ),
          child: Text('Skip', style: AppText.body(size: 15, weight: FontWeight.w600, color: AppColors.muted)),
        ),
      ],
    );
  }
}

class _LangButton extends StatelessWidget {
  const _LangButton({required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.green : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: AppText.body(
            size: 13,
            weight: FontWeight.w600,
            color: selected ? AppColors.white : AppColors.ink,
          ),
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.controller});
  final WelcomeViewModel controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
      decoration: BoxDecoration(
        color: AppColors.deepGreen,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Obx(() {
        final sugar = controller.sugar;
        final eggs = controller.eggs;
        final banner = controller.sugarBanner;
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: AppColors.chipDark,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.location_on_outlined, size: 14, color: AppColors.softGreen),
                      const SizedBox(width: 6),
                      Text(
                        'Gulshan-e-Iqbal',
                        style: AppText.body(size: 13, weight: FontWeight.w600, color: AppColors.softGreen),
                      ),
                    ],
                  ),
                ),
                Text(
                  controller.weekLabel,
                  style: AppText.body(size: 12, color: AppColors.mint),
                ),
              ],
            ),
            if (sugar != null) ...[
              const SizedBox(height: 14),
              _PriceCard(item: sugar, title: 'Chini, 1 kg', weekLabel: controller.weekLabel),
            ],
            if (eggs != null) ...[
              const SizedBox(height: 14),
              _PriceCard(item: eggs, title: 'Anda, 1 darjan', weekLabel: controller.weekLabel),
            ],
            if (banner != null) ...[
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.amber,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.currency_rupee_rounded, size: 26, color: AppColors.ink),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        banner,
                        style: AppText.body(size: 16, weight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        );
      }),
    );
  }
}

class _PriceCard extends StatelessWidget {
  const _PriceCard({required this.item, required this.title, required this.weekLabel});
  final PriceItem item;
  final String title;
  final String weekLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.body(size: 16, weight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(
                  'PBS average, ${weekLabel.replaceFirst('PBS, ', '')}',
                  style: AppText.body(size: 13, color: AppColors.muted),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(Fmt.rs(item.price), style: AppText.heading(size: 20)),
              const SizedBox(height: 4),
              ChangePill(pct: item.weekChangePct),
            ],
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.controller});
  final WelcomeViewModel controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 26,
              height: 8,
              decoration: BoxDecoration(
                color: AppColors.green,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(width: 8),
            const _Dot(),
            const SizedBox(width: 8),
            const _Dot(),
          ],
        ),
        SizedBox(
          height: 56,
          child: FilledButton(
            onPressed: controller.next,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.green,
              foregroundColor: AppColors.white,
              padding: const EdgeInsets.symmetric(horizontal: 28),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Aage chalein',
                  style: AppText.body(size: 17, weight: FontWeight.w600, color: AppColors.white),
                ),
                const SizedBox(width: 10),
                const Icon(Icons.arrow_forward_rounded, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: Color(0xFFC9CFC9),
        shape: BoxShape.circle,
      ),
    );
  }
}
