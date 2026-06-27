import 'package:flutter/material.dart';
import 'package:login/view/home_screen.dart';
import 'package:get/get.dart';
import 'package:app_links_edited/controllers/exports_to_main.dart';
import 'package:app_links_edited/app_translations.dart';
import 'package:app_links_edited/theme/app_theme.dart';
import 'package:login/view/welcome.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize store controllers so the store screen works when navigated to
  Get.put(CartController());
  Get.put(SettingsController());
  Get.put(OrderController());
  Get.put(WishlistController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EXPERT',
      // Translations needed by the store screens
      translations: AppTranslations(),
      locale: const Locale('ar', 'EG'),
      fallbackLocale: const Locale('en', 'US'),
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
        extensions: [
          // Light theme extensions required by the store
          ...AppTheme.lightTheme.extensions.values,
        ],
      ),
      home: OnboardingScreen(),
    );
  }
}