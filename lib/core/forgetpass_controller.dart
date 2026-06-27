import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ForgetPasswordController extends GetxController {
  final forgetFormKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  void sendResetEmail() {
    if (forgetFormKey.currentState!.validate()) {
      // شغل الـ Loading هنا لو حابب
      Get.snackbar(
        "تم الإرسال",
        "إذا كان هذا البريد مسجلاً لدينا، ستصلك رسالة قريباً",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue.shade900,
        colorText: Colors.white,
        icon: const Icon(Icons.check_circle, color: Colors.white),
      );
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}