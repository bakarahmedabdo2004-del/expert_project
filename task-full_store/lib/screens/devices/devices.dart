import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/devices/products.dart';
import '../../models/devices/product_item.dart';
import '../../models/cart/cart_product.dart';
import '../../controllers/cart_controller.dart';
import '../../controllers/settings_controller.dart';
import '../../widgets/devices/device_product.dart';
import '../cart/cart_screen.dart';
import '../product_details/product_details_screen.dart';
import '../../models/product_details/product_details.dart';

class AllProductsPage extends StatefulWidget {
  const AllProductsPage({super.key});

  @override
  State<AllProductsPage> createState() => _AllProductsPageState();
}

class _AllProductsPageState extends State<AllProductsPage> {
  int selectedIndex = 0;
  final CartController _cart = Get.find<CartController>();
  final SettingsController _settings = Get.find<SettingsController>();

  List<ProductItem> get currentProducts {
    if (selectedIndex == 1) {
      return allProducts.where((p) => p.category == Category.devices).toList();
    } else if (selectedIndex == 2) {
      return allProducts.where((p) => p.category == Category.aids).toList();
    }
    return allProducts;
  }

  CartProduct _toCartProduct(ProductItem item) {
    return CartProduct(
      id: 'device_${item.name}',
      name: item.name,
      subtitle: item.description,
      price: item.price,
      imageAsset: item.image,
      category: ProductCategory.devices,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isDark = _settings.darkModeEnabled.value;
      final bgColor = isDark ? const Color(0xFF121212) : const Color(0xFFF5F7FA);
      final appBarBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;
      final appBarFg = isDark ? Colors.white : Colors.black;
      final filterBg = isDark ? const Color(0xFF2A2A2A) : const Color(0xFFE9F1F7);
      final filterSelectedBg = const Color(0xFF0077B6);
      final filterTextColor = isDark ? Colors.white70 : Colors.black;

      return Scaffold(
        backgroundColor: bgColor,
        appBar: _buildAppBar(context, appBarBg, appBarFg),
        body: Column(
          children: [
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  _buildFilterButton(
                    'devices_all_products'.tr,
                    0,
                    filterBg,
                    filterSelectedBg,
                    filterTextColor,
                  ),
                  _buildFilterButton(
                    'devices_filter'.tr,
                    1,
                    filterBg,
                    filterSelectedBg,
                    filterTextColor,
                  ),
                  _buildFilterButton(
                    'devices_aids'.tr,
                    2,
                    filterBg,
                    filterSelectedBg,
                    filterTextColor,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: currentProducts.length,
                itemBuilder: (_, i) {
                  final product = currentProducts[i];
                  final cartProduct = _toCartProduct(product);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Obx(() => DeviceProductCard(
                          product: product,
                          inCart: _cart.containsProduct(cartProduct.id),
                          onAdd: () {
                            _cart.addItem(cartProduct);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${'added_to_cart_msg'.tr} ${product.name}',
                                ),
                                backgroundColor: Colors.green,
                                duration: const Duration(seconds: 2),
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                            );
                          },
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProductDetailsScreen(
                                product: ProductDetails(
                                  id: cartProduct.id,
                                  name: product.name,
                                  description: product.description,
                                  price: product.price,
                                  imageAsset: product.image.isNotEmpty
                                      ? product.image
                                      : null,
                                  cartProduct: cartProduct,
                                  tags: product.tags,
                                  features: product.features,
                                  specifications: product.specifications,
                                  safetyNotes: product.safetyNotes,
                                  suitabilityNote: product.suitabilityNote,
                                ),
                              ),
                            ),
                          ),
                        )),
                  );
                },
              ),
            ),
          ],
        ),
      );
    });
  }

  PreferredSizeWidget _buildAppBar(
      BuildContext context, Color bg, Color fg) {
    return AppBar(
      backgroundColor: bg,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: fg),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        'medical_devices'.tr,
        style: TextStyle(color: fg),
      ),
      actions: [
        Obx(() => Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.shopping_cart_outlined, color: fg),
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const CartScreen())),
                ),
                if (_cart.totalCount > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: const BoxDecoration(
                        color: Color(0xFF0077B6),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${_cart.totalCount}',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
              ],
            )),
      ],
    );
  }

  Widget _buildFilterButton(
    String text,
    int index,
    Color unselectedBg,
    Color selectedBg,
    Color unselectedText,
  ) {
    final isSelected = selectedIndex == index;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: GestureDetector(
          onTap: () => setState(() => selectedIndex = index),
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: isSelected ? selectedBg : unselectedBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  color: isSelected ? Colors.white : unselectedText,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}