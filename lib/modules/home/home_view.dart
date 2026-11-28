import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/core/utils/formatters.dart';
import 'package:mehngai_tracker/data/models/basket_summary.dart';
import 'package:mehngai_tracker/modules/home/home_view_model.dart';
import 'package:mehngai_tracker/shared/widgets/price_row.dart';

class HomeView extends GetView<HomeViewModel> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: AppColors.green));
        }
        final err = controller.error.value;
        if (err != null) {
          return _ErrorState(message: err, onRetry: () => controller.load(refresh: true));
        }
        final basket = controller.basket.value;
        final items = controller.homeItems;
        final week = controller.snapshot.value?.weekEnded;
        return RefreshIndicator(
          color: AppColors.green,
          onRefresh: () => controller.load(refresh: true),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              _TopBar(controller: controller),
              const SizedBox(height: 16),
              Text('Assalam o Alaikum', style: AppText.body(size: 14, color: AppColors.muted)),
              const SizedBox(height: 2),
              Text(
                'Aaj ke rate, ek nazar mein',
                style: AppText.heading(size: 28, color: AppColors.deepGreen)
                    .copyWith(height: 1.15, letterSpacing: -0.5),
              ),
              const SizedBox(height: 14),
              _SearchBar(onTap: controller.openSearch),
              if (basket != null) ...[
                const SizedBox(height: 14),
                _BasketCard(basket: basket),
              ],
              const SizedBox(height: 12),
              _QuickTiles(controller: controller),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Aaj ke rate', style: AppText.body(size: 18, weight: FontWeight.w700)),
                  if (week != null) _SourcePill(label: 'PBS · ${Fmt.dayMonth(week)}'),
                ],
              ),
              const SizedBox(height: 8),
              for (final item in items) ...[
                PriceRow(item: item, onTap: () => controller.onItemTap(item)),
                const SizedBox(height: 8),
              ],
            ],
          ),
        );
      }),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.controller});
  final HomeViewModel controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: GestureDetector(
            onTap: controller.changeArea,
            child: Container(
              height: 44,
              padding: const EdgeInsets.fromLTRB(12, 0, 14, 0),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.border, width: 1.5),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.location_on_outlined, size: 16, color: AppColors.green),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Obx(
                      () => Text(
                        controller.areaLabel.value,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.body(size: 14, weight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: AppColors.ink),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: controller.openAlerts,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Stack(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.border, width: 1.5),
                  ),
                  child: const Icon(Icons.notifications_none_rounded, size: 20, color: AppColors.ink),
                ),
                Positioned(
                  top: 8,
                  right: 9,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: AppColors.amber,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.white, width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border, width: 1.5),
        ),
        child: Row(
          children: [
            const Icon(Icons.search_rounded, size: 20, color: AppColors.muted),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Atta, chini, pyaz, petrol dhoondhein',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.body(size: 16, color: AppColors.muted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BasketCard extends StatelessWidget {
  const _BasketCard({required this.basket});
  final BasketSummary basket;

  @override
  Widget build(BuildContext context) {
    final pct = basket.weekChangePct;
    final up = pct > 0.05;
    final diff = basket.weekDiff.round();
    final year = basket.yearChangePct;
    final yearText = '${year >= 0 ? '+' : '-'}${year.abs().toStringAsFixed(1)}%';
    final weekText = diff >= 0
        ? 'Hafte mein ${Fmt.rs(diff.toDouble())} kam'
        : 'Hafte mein ${Fmt.rs(diff.abs().toDouble())} zyada';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.deepGreen,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Mahana rashan basket',
                style: AppText.body(size: 13, weight: FontWeight.w500, color: AppColors.mint),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: up ? AppColors.upBg : AppColors.softGreen,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      up ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                      size: 12,
                      color: up ? AppColors.upText : AppColors.deepGreen,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${pct.abs().toStringAsFixed(1)}%',
                      style: AppText.body(
                        size: 12.5,
                        weight: FontWeight.w700,
                        color: up ? AppColors.upText : AppColors.deepGreen,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            Fmt.rs(basket.total),
            style: AppText.heading(size: 36, color: AppColors.white)
                .copyWith(height: 1.15, letterSpacing: -0.5),
          ),
          const SizedBox(height: 4),
          Text(
            '$weekText · saal mein $yearText',
            style: AppText.body(size: 12.5, color: AppColors.mint),
          ),
        ],
      ),
    );
  }
}

class _QuickTiles extends StatelessWidget {
  const _QuickTiles({required this.controller});
  final HomeViewModel controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _Tile(icon: Icons.trending_up_rounded, label: 'Hafta', onTap: () => controller.onTile('Hafta (Movers)'))),
        const SizedBox(width: 8),
        Expanded(child: _Tile(icon: Icons.local_gas_station_outlined, label: 'Petrol', onTap: () => controller.onTile('Petrol (Fuel)'))),
        const SizedBox(width: 8),
        Expanded(child: _Tile(icon: Icons.shopping_bag_outlined, label: 'Budget', onTap: () => controller.onTile('Budget (Rashan)'))),
        const SizedBox(width: 8),
        Expanded(child: _Tile(icon: Icons.verified_user_outlined, label: 'Verify', onTap: () => controller.onTile('Verify'))),
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 76,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border, width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 24, color: AppColors.green),
            const SizedBox(height: 6),
            Text(label, style: AppText.body(size: 12, weight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

class _SourcePill extends StatelessWidget {
  const _SourcePill({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.paleGreen,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_rounded, size: 12, color: AppColors.downText),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppText.body(size: 12, weight: FontWeight.w700, color: AppColors.downText),
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center, style: AppText.body(size: 14)),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onRetry,
              style: FilledButton.styleFrom(backgroundColor: AppColors.green),
              child: const Text('Dobara koshish'),
            ),
          ],
        ),
      ),
    );
  }
}