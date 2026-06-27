import 'package:flutter/material.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import 'package:get/get.dart';
import '../../data/creams_&_perfumes/body_care_dummy_data.dart';
import '../../models/creams_&_perfumes/body_care_product_model.dart';
import '../../models/cart/cart_product.dart';
import '../../models/product_details/product_details.dart';
import '../../widgets/body_care_&_perfumes/body_exports.dart';
import '../../controllers/cart_controller.dart';
import '../cart/cart_screen.dart';
import '../product_details/product_details_screen.dart';

class BodyCareScreen extends StatefulWidget {
  const BodyCareScreen({super.key});

  @override
  State<BodyCareScreen> createState() => _BodyCareScreenState();
}

class _BodyCareScreenState extends State<BodyCareScreen> {
  final TextEditingController _searchController = TextEditingController();
  final CartController _cart = Get.find<CartController>();
  String _searchText = '';

  List<BodyCareProductModel> get filteredProducts {
    if (_searchText.isEmpty) return bodyCareProducts;
    return bodyCareProducts.where((product) {
      final query = _searchText.toLowerCase();
      
      return product.title.toLowerCase().contains(query) ||
          product.tag.toLowerCase().contains(query);
    }).toList();
  }

  CartProduct _toCartProduct(BodyCareProductModel product) {
    return CartProduct(
      id: 'bodycare_${product.id}',
      name: product.title,
      subtitle: product.tag,
      imageAsset: product.image,
      price: double.tryParse(product.price) ?? 0.0,
      category: ProductCategory.bodyCare,
    );
  }

  ProductDetails _toProductDetails(
    BodyCareProductModel product,
    CartProduct cartProduct,
  ) {
    final ratingValue = double.tryParse(product.rating);
    return ProductDetails(
      id: 'bodycare_${product.id}',
      name: product.title,
      
      description: 'product_description'.trParams({
        'title': product.title,
        'tag': product.tag.toLowerCase(),
      }),
      price: double.tryParse(product.price) ?? 0.0,
      rating: ratingValue,
      reviews: product.reviews,
      imageAsset: product.image,
      imagePlaceholder: product.title.isNotEmpty ? product.title[0] : 'B',
      placeholderColor: Theme.of(context).colorScheme.surfaceContainerHighest, // ديناميكي
      brand: product.tag,
      tag: product.tag,
      tags: product.tags ?? [product.tag],
      specifications: product.specifications ?? [],
      safetyNotes: product.safetyNotes ?? [],
      suitabilityNote: product.suitabilityNote,
      features: product.features ?? [],
      requiresPrescription: false,
      cartProduct: cartProduct,
    );
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() => _searchText = _searchController.text.trim());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = filteredProducts;
    final theme = Theme.of(context); // استدعاء الثيم الحالي

    return Scaffold(
      backgroundColor: context.cardColor, // تعتمد على theme_ext.dart الخاص بك
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: theme.colorScheme.primary, // لون ديناميكي
        unselectedItemColor: theme.unselectedWidgetColor, // لون ديناميكي
        showUnselectedLabels: true,
        onTap: (_) {},
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.home_filled), label: 'home'.tr),
          BottomNavigationBarItem(icon: const Icon(Icons.grid_view_rounded), label: 'categories'.tr),
          BottomNavigationBarItem(icon: const Icon(Icons.receipt_long_outlined), label: 'orders'.tr),
          BottomNavigationBarItem(icon: const Icon(Icons.person_outline), label: 'profile'.tr),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ─── Header ───────────────────────────────────────────────
            Obx(() => Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor, // خلفية ديناميكية
                border: Border(bottom: BorderSide(color: theme.dividerColor)), // إطار ديناميكي
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back_ios,
                        size: 18, color: theme.iconTheme.color), // أيقونة ديناميكية
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  Text(
                    'body_care'.tr, // نص ديناميكي
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CartScreen()),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Icon(Icons.shopping_cart_outlined,
                            color: theme.colorScheme.primary, size: 22),
                        if (_cart.totalCount > 0)
                          Positioned(
                            right: -7, top: -7,
                            child: Container(
                              width: 17, height: 17,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.error, // لون التنبيه (أحمر عادةً)
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '${_cart.totalCount}',
                                style: const TextStyle(
                                  color: Colors.white, // النص داخل الإشعار غالباً يبقى أبيض
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            )),

            // ─── Body ─────────────────────────────────────────────────
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
                children: [
                  TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'search_body_care'.tr, // نص ديناميكي
                      hintStyle: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.hintColor,
                      ),
                      prefixIcon: Icon(Icons.search,
                          color: theme.iconTheme.color?.withValues(alpha: 0.6), size: 22),
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest, // خلفية حقل البحث
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 13),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const BodyCareFilterBar(),
                  const SizedBox(height: 12),
                  ...products.map<Widget>((product) {
                    final cartProduct = _toCartProduct(product);
                    final productDetails = _toProductDetails(product, cartProduct);

                    return BodyCareProductCard(
                      product: product,
                      inCart: _cart.containsProduct(cartProduct.id),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ProductDetailsScreen(product: productDetails),
                        ),
                      ),
                      onAdd: () {
                        _cart.addItem(cartProduct);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${product.title} ${'added_to_cart'.tr}'), // رسالة ديناميكية
                            backgroundColor: theme.colorScheme.secondary, // لون السناك بار من الثيم
                            duration: const Duration(seconds: 1),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}