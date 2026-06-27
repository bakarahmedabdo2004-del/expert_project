import 'package:get/get.dart';
import 'package:flutter/material.dart';

class LoginController extends GetxController {
  final loginFormKey = GlobalKey<FormState>();
  
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // متغير لمراقبة حالة إظهار كلمة المرور
  var isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void login() {
    if (loginFormKey.currentState!.validate()) {
      Get.snackbar(
        "نجاح", "جاري التحقق من البيانات...",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue.shade900,
        colorText: Colors.white,
      );
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}