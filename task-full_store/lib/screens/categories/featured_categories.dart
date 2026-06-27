import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import '../../theme/app_theme.dart';
import '../../controllers/cart_controller.dart';
import '../../controllers/featured_categories_controller.dart';
import '../../models/categories/featured_categories.dart';
import '../cart/cart_screen.dart';

class AllCategoriesScreen extends StatelessWidget {
  const AllCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    final controller = Get.put(CategoriesController());
    final cartController = Get.find<CartController>();

    return Scaffold(
      backgroundColor: context.bgColor,
      appBar: AppBar(
        backgroundColor: context.cardColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.textPrimary),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'all_categories'.tr,
          style: TextStyle(
            color: context.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          _buildCartAction(context, cartController),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: AppTheme.primary));
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.82,
          ),
          itemCount: controller.categories.length,
          itemBuilder: (_, i) {
            final category = controller.categories[i];
            return _CategoryCard(
              category: category,
              onTap: () => _handleNavigation(context, category),
            );
          },
        );
      }),
    );
  }

  
  Widget _buildCartAction(BuildContext context, CartController cart) {
    return Obx(() => Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.shopping_bag_outlined, color: context.textPrimary),
              onPressed: () => Get.to(() => const CartScreen()),
            ),
            if (cart.totalCount > 0)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle),
                  constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                  child: Text(
                    '${cart.totalCount}',
                    style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ));
  }

  
  void _handleNavigation(BuildContext context, AppCategory category) {
    if (category.isPharmacy || category.label == 'prosthetics') {
      Get.to(() => Theme(
            data: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: category.color,
                brightness: context.isDark ? Brightness.dark : Brightness.light,
              ),
              useMaterial3: true,
            ),
            child: category.screen,
          ));
    } else {
      Get.to(() => category.screen);
    }
  }
}

// ─── (Category Card) ──────────────────────────────────────────────

class _CategoryCard extends StatelessWidget {
  final AppCategory category;
  final VoidCallback onTap;

  const _CategoryCard({required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: context.cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: context.borderColor.withValues(alpha: 0.5)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: context.isDarkMode ? 0.2 : 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: category.color.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(category.icon, color: category.color, size: 28),
            ),
            const SizedBox(height: 12),
            
            Text(
              category.label.tr,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: context.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                category.description.tr,
                style: TextStyle(
                  fontSize: 11,
                  color: context.textSecondary.withValues(alpha: 0.7),
                  height: 1.2,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}