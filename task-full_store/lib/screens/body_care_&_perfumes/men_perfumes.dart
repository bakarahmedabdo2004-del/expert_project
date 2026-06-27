import 'package:flutter/material.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import 'package:get/get.dart';
import '../../data/creams_&_perfumes/men_perfumes.dart';
import '../../models/creams_&_perfumes/perfume_model.dart';
import '../../models/cart/cart_product.dart';
import '../../models/product_details/product_details.dart';
import '../../widgets/body_care_&_perfumes/filter_chip_item.dart';
import '../../widgets/body_care_&_perfumes/product_card.dart';
import '../../controllers/cart_controller.dart';
import '../cart/cart_screen.dart';
import '../product_details/product_details_screen.dart';
import '../../theme/app_theme.dart';

class MensPerfumeListScreen extends StatelessWidget {
  const MensPerfumeListScreen({super.key});

  static List<String> filters = ['sort'.tr, 'brand'.tr, 'price_range'.tr, 'scent_style'.tr];

  CartProduct _toCartProduct(PerfumeModel perfume) {
    return CartProduct(
      id: 'mens_perfume_${perfume.name}',
      name: perfume.name,
      subtitle: perfume.brand,
      imageAsset: perfume.imageUrl,
      price: perfume.price,
      category: ProductCategory.perfumes,
    );
  }

  ProductDetails _toProductDetails(PerfumeModel perfume, CartProduct cartProduct) {
    return ProductDetails(
      id: 'mens_perfume_${perfume.name}',
      name: perfume.name,
      description:
          '${perfume.name} by ${perfume.brand} is a premium men\'s fragrance with a bold and long-lasting scent suitable for various occasions.',
      price: perfume.price,
      rating: perfume.rating,
      reviews: '120',
      imageAsset: perfume.imageUrl,
      imagePlaceholder: perfume.brand.isNotEmpty ? perfume.brand[0] : 'M',
      placeholderColor: const Color(0xFFF0F4F8),
      brand: perfume.brand,
      tag: perfume.tags != null && perfume.tags!.isNotEmpty ? perfume.tags!.first : null,
      tags: perfume.tags ?? [],
      specifications: perfume.specifications ?? [],
      safetyNotes: perfume.safetyNotes ?? [],
      suitabilityNote: perfume.suitabilityNote,
      features: const [],
      requiresPrescription: false,
      cartProduct: cartProduct,
    );
  }

  @override
  Widget build(BuildContext context) {
    final CartController cart = Get.find<CartController>();
    return Scaffold(
      backgroundColor: context.bgColor,
      appBar: AppBar(
        backgroundColor: context.cardColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back, color: context.textPrimary),
        ),
        title: Text(
          'mens_perfumes'.tr,
          style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.bold),
        ),
        actions: [
          Obx(() => Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart_outlined, color: context.textPrimary),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CartScreen()),
                ),
              ),
              if (cart.totalCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: AppTheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${cart.totalCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          )),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'search_body_care'.tr,
                prefixIcon: Icon(Icons.search, color: context.textSecondary),
                filled: true,
                fillColor: context.cardColor,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, index) => FilterChipItem(label: filters[index]),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              itemCount: mensPerfumes.length,
              itemBuilder: (_, index) {
                final perfume = mensPerfumes[index];
                final cartProduct = _toCartProduct(perfume);
                final productDetails = _toProductDetails(perfume, cartProduct);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailsScreen(product: productDetails),
                        ),
                      ),
                      child: ProductCard(
                        perfume: perfume,
                        inCart: cart.containsProduct(cartProduct.id),
                        onAddToCart: () {
                          cart.addItem(cartProduct);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('added_to_cart'.tr),
                              backgroundColor: AppTheme.success,
                              duration: const Duration(seconds: 1),
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}