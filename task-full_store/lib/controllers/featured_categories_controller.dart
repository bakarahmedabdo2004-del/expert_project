import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/categories/featured_categories.dart';
import '../../screens/medicines_&_pharmacy/home_pharmacy.dart' as pharmacy;
import '../../screens/body_care_&_perfumes/body_care_screen.dart';
import '../../screens/body_care_&_perfumes/perfume_list_screen.dart';
import '../../screens/devices/devices.dart';
import '../../screens/porthetics_&_orthotics/p_o.dart';
import '../../screens/body_care_&_perfumes/topical_care_screen.dart';

class CategoriesController extends GetxController {
  
  final categories = <AppCategory>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  void loadCategories() {
    
    categories.assignAll([
      AppCategory(
        icon: Icons.medication_outlined,
        label: 'pharmacy',
        description: 'medicines_pharmacy_description',
        isPharmacy: true,
        color: const Color(0xFF1565C0),
        screen: const pharmacy.HomeScreen(),
      ),
      AppCategory(
        icon: Icons.spa_outlined,
        label: 'body_care',
        description: 'body_care_description',
        color: const Color(0xFF2E7D32),
        screen: const BodyCareScreen(),
      ),
      AppCategory(
        icon: Icons.health_and_safety_outlined,
        label: 'topical_care',
        description: 'creams_description',
        color: const Color(0xFFD84315),
        screen: const TopicalCareScreen(),
      ),
      AppCategory(
        icon: Icons.local_florist_outlined,
        label: 'perfumes',
        description: 'womens_perfumes_description',
        color: const Color(0xFF6A1B9A),
        screen: const PerfumeListScreen(),
      ),
      AppCategory(
        icon: Icons.devices_other_outlined,
        label: 'medical_devices',
        description: 'medical_devices_description',
        color: const Color(0xFF00695C),
        screen: const AllProductsPage(),
      ),
      AppCategory(
        icon: Icons.accessible_forward_rounded,
        label: 'prosthetics',
        description: 'prosthetics_description',
        color: const Color(0xFF0077B6),
        screen: const ProstheticsScreen(),
      ),
    ]);
  }
}