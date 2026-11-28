import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';

/// Har screen ka wapas jane ka button (44x44, design jaisa).
/// Default mein pichli screen par le jata hai.
class BackBtn extends StatelessWidget {
  const BackBtn({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Wapas',
      child: GestureDetector(
        onTap: onTap ?? () => Get.back<void>(),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border, width: 1.5),
          ),
          child: const Icon(Icons.arrow_back_rounded, size: 20, color: AppColors.ink),
        ),
      ),
    );
  }
}
