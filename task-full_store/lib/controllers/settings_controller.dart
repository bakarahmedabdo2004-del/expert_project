import 'package:flutter/material.dart';
import 'package:get/get.dart';


class SettingsController extends GetxController {
  final notificationsEnabled = true.obs;
  final darkModeEnabled = false.obs;
  final selectedLanguage = 'English'.obs;

  void toggleNotifications() =>
      notificationsEnabled.value = !notificationsEnabled.value;

  void toggleDarkMode() {
  // ThemeRipple بيتحكم في كل حاجة دلوقتي
}

  void setLanguage(String lang) {
    selectedLanguage.value = lang;
    
    if (lang == 'العربية') {
      Get.updateLocale(const Locale('ar', 'EG'));
    } else {
      Get.updateLocale(const Locale('en', 'US'));
    }
  }

  // Helper للـ UI
  Locale get currentLocale => selectedLanguage.value == 'العربية'
      ? const Locale('ar', 'EG')
      : const Locale('en', 'US');

  bool get isArabic => selectedLanguage.value == 'العربية';
}