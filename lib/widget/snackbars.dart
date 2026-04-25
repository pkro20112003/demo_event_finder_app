import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showSingleSnackbar({
  required String title,
  required String message,
  required bool success,
  SnackPosition position = SnackPosition.BOTTOM,
}) {
  if (!Get.isSnackbarOpen) {
    Get.snackbar(
      title,
      message,
      snackPosition: position,
      colorText: Colors.white,
      backgroundColor: success
          ? Color.fromARGB(255, 120, 36, 199).withOpacity(.8)
          : Colors.red,
      duration: const Duration(seconds: 2),
    );
  }
}
