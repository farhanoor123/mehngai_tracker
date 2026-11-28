import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/core/utils/pk_phone_formatter.dart';
import 'package:mehngai_tracker/modules/login/login_view_model.dart';
import 'package:mehngai_tracker/shared/widgets/app_logo.dart';
import 'package:mehngai_tracker/shared/widgets/back_btn.dart';
import 'package:mehngai_tracker/shared/widgets/pak_flag.dart';

class LoginView extends GetView<LoginViewModel> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Align(alignment: Alignment.centerLeft, child: BackBtn()),
                      const SizedBox(height: 32),
                      const Align(alignment: Alignment.centerLeft, child: AppLogo(size: 64)),
                      const SizedBox(height: 22),
                      Text(
                        'Khush amdeed!',
                        style: AppText.heading(size: 34, color: AppColors.deepGreen)
                            .copyWith(height: 1.1, letterSpacing: -0.5),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Apna mobile number likhein. Hum ek OTP bhejenge, '
                        'password yaad rakhne ki zaroorat nahi.',
                        style: AppText.body(size: 16, color: AppColors.muted).copyWith(height: 1.5),
                      ),
                      const SizedBox(height: 32),
                      Text('Mobile number', style: AppText.body(size: 14, weight: FontWeight.w600)),
                      const SizedBox(height: 10),
                      _PhoneRow(controller: controller),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Icon(Icons.lock_outline_rounded, size: 14, color: AppColors.muted),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Aap ka number dusre users ko nazar nahi aayega',
                              style: AppText.body(size: 13, color: AppColors.muted),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      SizedBox(
                        height: 58,
                        child: FilledButton(
                          onPressed: controller.sendOtp,
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.green,
                            foregroundColor: AppColors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                          ),
                          child: Text(
                            'OTP bhejein',
                            style: AppText.body(size: 17, weight: FontWeight.w600, color: AppColors.white),
                          ),
                        ),
                      ),
                      const SizedBox(height: 26),
                      Row(
                        children: [
                          const Expanded(child: _Line()),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: Text('ya', style: AppText.body(size: 13, color: AppColors.muted)),
                          ),
                          const Expanded(child: _Line()),
                        ],
                      ),
                      const SizedBox(height: 22),
                      SizedBox(
                        height: 58,
                        child: OutlinedButton.icon(
                          onPressed: controller.continueWithEmail,
                          icon: const Icon(Icons.mail_outline_rounded, size: 20),
                          label: Text(
                            'Email se jari rakhein',
                            style: AppText.body(size: 16, weight: FontWeight.w600),
                          ),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.white,
                            foregroundColor: AppColors.ink,
                            side: const BorderSide(color: AppColors.border, width: 1.5),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 52,
                        child: TextButton(
                          onPressed: controller.continueAsGuest,
                          child: Text(
                            'Pehle sirf rate dekhna hain? Guest ban kar dekhein',
                            textAlign: TextAlign.center,
                            style: AppText.body(size: 16, weight: FontWeight.w600, color: AppColors.green),
                          ),
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 16),
                      Text.rich(
                        TextSpan(
                          style: AppText.body(size: 12.5, color: AppColors.muted).copyWith(height: 1.5),
                          children: [
                            const TextSpan(text: 'Jari rakh kar aap hamari '),
                            TextSpan(
                              text: 'Shartein',
                              style: AppText.body(size: 12.5, weight: FontWeight.w600, color: AppColors.green),
                            ),
                            const TextSpan(text: ' aur '),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: AppText.body(size: 12.5, weight: FontWeight.w600, color: AppColors.green),
                            ),
                            const TextSpan(text: ' se ittefaq karte hain.'),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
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

class _PhoneRow extends StatelessWidget {
  const _PhoneRow({required this.controller});
  final LoginViewModel controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final error = controller.phoneError.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 58,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border, width: 1.5),
                ),
                child: Row(
                  children: [
                    const PakFlag(),
                    const SizedBox(width: 8),
                    Text('+92', style: AppText.body(size: 17, weight: FontWeight.w600)),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: controller.phoneController,
                  onChanged: controller.onPhoneChanged,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => controller.sendOtp(),
                  inputFormatters: [PkPhoneFormatter()],
                  style: AppText.heading(size: 20, weight: FontWeight.w600).copyWith(letterSpacing: 0.5),
                  cursorColor: AppColors.green,
                  decoration: InputDecoration(
                    hintText: '300 1234567',
                    hintStyle: AppText.heading(size: 20, weight: FontWeight.w600, color: const Color(0xFFB4BBB6))
                        .copyWith(letterSpacing: 0.5),
                    filled: true,
                    fillColor: AppColors.white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    enabledBorder: _border(AppColors.border, 1.5),
                    focusedBorder: _border(AppColors.green, 2),
                    errorBorder: _border(AppColors.upStrong, 2),
                    focusedErrorBorder: _border(AppColors.upStrong, 2),
                    errorText: error == null ? null : '',
                    errorStyle: const TextStyle(height: 0, fontSize: 0),
                  ),
                ),
              ),
            ],
          ),
          if (error != null) ...[
            const SizedBox(height: 8),
            Text(error, style: AppText.body(size: 13, weight: FontWeight.w600, color: AppColors.upStrong)),
          ],
        ],
      );
    });
  }

  OutlineInputBorder _border(Color c, double w) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: c, width: w),
      );
}

class _Line extends StatelessWidget {
  const _Line();

  @override
  Widget build(BuildContext context) => Container(height: 1.5, color: AppColors.border);
}