import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/core/utils/formatters.dart';
import 'package:mehngai_tracker/data/models/price_item.dart';
import 'package:mehngai_tracker/modules/api_check/api_check_view_model.dart';

/// Temporary screen: dikhati hai ke REST data sahi aa raha hai.
/// Agle steps mein Home screen is jagah le legi.
class ApiCheckView extends GetView<ApiCheckViewModel> {
  const ApiCheckView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.green),
            );
          }
          final err = controller.error.value;
          if (err != null) {
            return _ErrorState(message: err, onRetry: controller.load);
          }
          final res = controller.result.value!;
          final snap = res.snapshot;
          return RefreshIndicator(
            color: AppColors.green,
            onRefresh: controller.load,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              children: [
                Text('Aaj ke rate, ek nazar mein', style: AppText.heading(size: 24)),
                const SizedBox(height: 6),
                Text(
                  '${snap.source}  •  hafta ${Fmt.dayMonth(snap.weekEnded)} tak',
                  style: AppText.body(size: 13, color: AppColors.muted),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.softGreen,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    controller.sourceLabel,
                    style: AppText.body(
                      size: 12,
                      weight: FontWeight.w600,
                      color: AppColors.deepGreen,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  snap.coverage,
                  style: AppText.body(size: 12, color: AppColors.muted),
                ),
                const SizedBox(height: 18),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      for (var i = 0; i < snap.items.length; i++) ...[
                        _PriceRow(item: snap.items[i]),
                        if (i != snap.items.length - 1)
                          const Divider(height: 1, color: AppColors.divider),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({required this.item});
  final PriceItem item;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = AppColors.tone(item.tone);
    final pct = item.weekChangePct;
    final Color pillBg = item.isUp
        ? AppColors.upBg
        : item.isDown
            ? AppColors.softGreen
            : AppColors.divider;
    final Color pillFg = item.isUp
        ? AppColors.upText
        : item.isDown
            ? AppColors.deepGreen
            : AppColors.muted;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              item.badge,
              style: AppText.heading(size: 15, color: fg),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(size: 14, weight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  item.unit,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(size: 12, color: AppColors.muted),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(Fmt.rs(item.price), style: AppText.heading(size: 16)),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: pillBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  Fmt.pct(pct),
                  style: AppText.body(
                    size: 11,
                    weight: FontWeight.w700,
                    color: pillFg,
                  ),
                ),
              ),
            ],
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
