import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:login/view/home_screen.dart';

class SignUpController extends GetxController {
  final signUpFormKey = GlobalKey<FormState>();

  // Controllers للتحكم في النصوص
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final phoneController = TextEditingController();
  final nationalIdController = TextEditingController();

  void validateAndSignUp() {
    if (signUpFormKey.currentState!.validate()) {
      // إذا كانت كل البيانات صحيحة
      Get.snackbar('نجاح', 'تم إنشاء الحساب بنجاح', 
          snackPosition: SnackPosition.TOP, backgroundColor: Colors.green, colorText: Colors.white);
      
      Get.to(() => const HomeScreen()); 
    }
  }

  @override
  void onClose() {
    // إغلاق الـ controllers لتوفير المساحة في الرام
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    phoneController.dispose();
    nationalIdController.dispose();
    super.onClose();
  }
}