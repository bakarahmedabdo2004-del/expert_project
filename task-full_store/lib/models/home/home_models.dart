import 'package:flutter/material.dart';
import 'package:app_links_edited/screens/medicines_&_pharmacy/home_pharmacy.dart' as pharmacy;
import 'package:app_links_edited/screens/body_care_&_perfumes/body_care_screen.dart';
import 'package:app_links_edited/screens/body_care_&_perfumes/perfume_list_screen.dart';
import 'package:app_links_edited/screens/devices/devices.dart';
import 'package:app_links_edited/screens/porthetics_&_orthotics/p_o.dart';
import 'package:app_links_edited/screens/body_care_&_perfumes/topical_care_screen.dart';
import 'package:app_links_edited/screens/body_care_&_perfumes/men_perfumes.dart';
import 'package:get/get.dart';

class CategoryItem {
  final IconData icon;
  final String label;
  final Widget screen;
  const CategoryItem({
    required this.icon,
    required this.label,
    required this.screen,
  });
}

class BannerData {
  final String tag, title, subtitle, asset;
  final List<Color> gradient;
  const BannerData({
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.gradient,
    required this.asset,
  });
}

class ProductData {
  final String category, name, price, asset;
  final double rating;
  final bool isFavorite;
  const ProductData({
    required this.category,
    required this.name,
    required this.price,
    required this.asset,
    required this.rating,
    required this.isFavorite,
  });
}

class PharmacyItem {
  final String name, subtitle, price, asset;
  const PharmacyItem({
    required this.name,
    required this.subtitle,
    required this.price,
    required this.asset,
  });
}

List<CategoryItem> buildCategories() => [
  CategoryItem(
    icon: Icons.medication_outlined,
    label: 'pharmacy'.tr,
    screen: const pharmacy.HomeScreen(),
  ),
  CategoryItem(
    icon: Icons.spa_outlined,
    label: 'body_care'.tr,
    screen: const BodyCareScreen(),
  ),
  CategoryItem(
    icon: Icons.local_florist_outlined,
    label: 'womens_fragrances'.tr,
    screen: const PerfumeListScreen(),
  ),
  CategoryItem(
    icon: Icons.local_florist_outlined,
    label: 'mens_perfumes'.tr,
    screen: const MensPerfumeListScreen(),
  ),
  CategoryItem(
    icon: Icons.water_drop_outlined, // ← أو أي icon مناسب
    label: 'topical_care'.tr,
    screen: const TopicalCareScreen(), // ← زود
  ),
  CategoryItem(
    icon: Icons.devices_other_outlined,
    label: 'devices'.tr,
    screen: const AllProductsPage(),
  ),
  CategoryItem(
    icon: Icons.accessible_forward_rounded,
    label: 'prosthetics'.tr,
    screen: Theme(
      data: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0077B6),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      child: const ProstheticsScreen(),
    ),
  ),
];