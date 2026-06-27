import 'package:flutter/material.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import 'package:app_links_edited/theme/app_theme.dart';
import 'package:get/get.dart';
import '../../data/creams_&_perfumes/topical_care_dummy_data.dart';
import '../../models/creams_&_perfumes/topical_care_product_model.dart';
import '../../models/cart/cart_product.dart';
import '../../widgets/body_care_&_perfumes/topical_exports.dart';
import '../../controllers/cart_controller.dart';
import '../cart/cart_screen.dart';
import 'package:app_links_edited/screens/product_details/product_details_screen.dart';
import 'package:app_links_edited/models/product_details/product_details.dart';

class TopicalCareScreen extends StatefulWidget {
  const TopicalCareScreen({super.key});

  @override
  State<TopicalCareScreen> createState() => _TopicalCareScreenState();
}

class _TopicalCareScreenState extends State<TopicalCareScreen> {
  final TextEditingController _searchController = TextEditingController();
  final CartController _cart = Get.find<CartController>();
  String _searchText = '';

  List<TopicalCareProductModel> get filteredProducts {
    if (_searchText.isEmpty) return topicalCareProducts;
    return topicalCareProducts.where((product) {
      return product.title.contains(_searchText) ||
          product.tag.contains(_searchText) ||
          product.subtitle.contains(_searchText);
    }).toList();
  }

  CartProduct _toCartProduct(TopicalCareProductModel product) {
    return CartProduct(
      id: 'topical_${product.id}',
      name: product.title,
      subtitle: product.subtitle,
      imageAsset: product.image,
      price: double.tryParse(product.price) ?? 0.0,
      category: ProductCategory.topicalCare,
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

    return Scaffold(
      backgroundColor: context.cardColor,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primary,              
        unselectedItemColor: context.textSecondary,       
        showUnselectedLabels: true,
        onTap: (_) {},
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_filled),
            label: 'nav_home'.tr,                         
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.grid_view_rounded),
            label: 'nav_categories'.tr,                   
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.receipt_long_outlined),
            label: 'nav_orders'.tr,                       
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            label: 'nav_profile'.tr,                      
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ─── Header ───────────────────────────────────────────────
            Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: context.cardColor,                  
                border: Border(
                  bottom: BorderSide(color: context.borderColor), 
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back_ios,
                        size: 18, color: context.textPrimary),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  Text(
                    'creams_&_topical_care'.tr,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: context.textPrimary,          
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
                            color: context.textPrimary, size: 20), 
                        Obx(() {                          
                          if (_cart.totalCount == 0) return const SizedBox.shrink();
                          return Positioned(
                            right: -7,
                            top: -7,
                            child: Container(
                              width: 16,
                              height: 16,
                              decoration: const BoxDecoration(
                                color: AppTheme.primary,   // ✅ brand color
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '${_cart.totalCount}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ─── Body ─────────────────────────────────────────────────
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(10, 12, 10, 14),
                children: [
                  TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'search_body_care'.tr,     
                      hintStyle: TextStyle(
                        color: context.textSecondary,      
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                      prefixIcon: Icon(Icons.search,
                          color: context.textSecondary, size: 22),
                      filled: true,
                      fillColor: context.isDark
                          ? AppTheme.darkCard
                          : const Color(0xFFF0F2F5),       
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 13),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const TopicalCareFilterBar(),
                  const SizedBox(height: 12),
                  ...products.map<Widget>((product) {
                    final cartProduct = _toCartProduct(product);
                    return Obx(() => TopicalCareProductCard(
                          product: product,
                          inCart: _cart.containsProduct(cartProduct.id),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProductDetailsScreen(
                                product: ProductDetails(
                                  id: 'topical_${product.id}',
                                  name: product.title,
                                  description: product.subtitle,
                                  price: double.tryParse(product.price) ?? 0.0,
                                  rating: double.tryParse(product.rating),
                                  imageAsset: product.image,
                                  imagePlaceholder: product.title[0],
                                  placeholderColor: const Color(0xFFF4F5F7),
                                  tag: product.tag,
                                  tags: [product.tag],
                                  specifications: const [],
                                  safetyNotes: const [],
                                  features: const [],
                                  requiresPrescription: false,
                                  cartProduct: cartProduct,
                                ),
                              ),
                            ),
                          ),
                          onAdd: () {
                            _cart.addItem(cartProduct);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${product.title} — ${'added_to_cart'.tr}',
                                ),
                                backgroundColor: Colors.green,
                                duration: const Duration(seconds: 1),
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                            );
                          },
                        ));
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