import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

/// Jo screen abhi nahi bani, uske button par yeh chhota message dikhata hai.
abstract final class ComingSoon {
  static void show(String feature) {
    Get.snackbar(
      'Jald aa raha hai',
      '$feature agle step mein banegi.',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }
}