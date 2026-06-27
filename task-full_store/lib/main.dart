import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';
import 'screens/categories/categories_screen.dart';
import 'screens/orders/orders_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'controllers/exports_to_main.dart';
import 'theme/app_theme.dart';
import 'app_translations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(CartController());
  Get.put(ProfileController());
  Get.put(SettingsController());
  Get.put(OrderController());
  Get.put(WishlistController());
  runApp(const MediStoreApp());
}

class MediStoreApp extends StatelessWidget {
  const MediStoreApp({super.key});

  static final _lightTheme = AppTheme.lightTheme.copyWith(
    textTheme: GoogleFonts.readexProTextTheme(ThemeData.light().textTheme),
  );
  static final _darkTheme = AppTheme.darkTheme.copyWith(
    textTheme: GoogleFonts.readexProTextTheme(ThemeData.dark().textTheme),
  );

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsController>();
    return GetMaterialApp(
      title: 'MediStore',
      debugShowCheckedModeBanner: false,
      theme: _lightTheme,
      darkTheme: _darkTheme,
      themeMode: ThemeMode.light,
      translations: AppTranslations(),
      locale: settings.currentLocale,
      fallbackLocale: const Locale('en', 'US'),
      home: const _AnimatedThemeHome(),
    );
  }
}

class _AnimatedThemeHome extends StatefulWidget {
  const _AnimatedThemeHome();

  @override
  State<_AnimatedThemeHome> createState() => _AnimatedThemeHomeState();
}

class _AnimatedThemeHomeState extends State<_AnimatedThemeHome> {
  late final SettingsController _settings;

  static final _lightTheme = AppTheme.lightTheme.copyWith(
    textTheme: GoogleFonts.readexProTextTheme(ThemeData.light().textTheme),
  );
  static final _darkTheme = AppTheme.darkTheme.copyWith(
    textTheme: GoogleFonts.readexProTextTheme(ThemeData.dark().textTheme),
  );

  @override
  void initState() {
    super.initState();
    _settings = Get.find<SettingsController>();
    ever(_settings.darkModeEnabled, (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedTheme(
      data: _settings.darkModeEnabled.value ? _darkTheme : _lightTheme,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
      child: const MainScaffold(),
    );
  }
}

// ─── Navigation Controller ──────────────────────────
class NavigationController extends GetxController {
  final currentIndex = 0.obs;
  void changePage(int index) => currentIndex.value = index;
}

// ─── Main Scaffold ──────────────────────────────────
class MainScaffold extends StatelessWidget {
  const MainScaffold({super.key});

  // ─── Cache GoogleFonts عشان متتحسبش في كل frame ──
  static final _selectedLabelStyle = GoogleFonts.readexPro(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );
  static final _unselectedLabelStyle = GoogleFonts.readexPro(fontSize: 12);

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavigationController());

    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: navController.currentIndex.value,
          children: const [
            // ─── RepaintBoundary بيمنع كل شاشة ترسم نفسها من الأول في كل frame ──
            RepaintBoundary(child: HomeScreen()),
            RepaintBoundary(child: CategoriesScreen()),
            RepaintBoundary(child: OrdersScreen()),
            RepaintBoundary(child: ProfileScreen()),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navController.currentIndex.value,
          onTap: navController.changePage,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppTheme.primary,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: _selectedLabelStyle,
          unselectedLabelStyle: _unselectedLabelStyle,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home_outlined),
              activeIcon: const Icon(Icons.home),
              label: 'nav_home'.tr,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.grid_view_outlined),
              activeIcon: const Icon(Icons.grid_view),
              label: 'nav_categories'.tr,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.receipt_long_outlined),
              activeIcon: const Icon(Icons.receipt_long),
              label: 'nav_orders'.tr,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline),
              activeIcon: const Icon(Icons.person),
              label: 'nav_profile'.tr,
            ),
          ],
        ),
      ),
    );
  }
}
