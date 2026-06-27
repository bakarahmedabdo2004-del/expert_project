import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import 'package:app_links_edited/theme/app_theme.dart';
import '../../controllers/cart_controller.dart';
import '../../models/product_details/product_details.dart';
import '../../screens/cart/cart_screen.dart';
import '../../screens/product_details/product_details_screen.dart';
import '../../data/best_sellers/best_sellers_data.dart';
import '../../widgets/best_sellers/best_sellers_export.dart';

class BestSellersScreen extends StatefulWidget {
  const BestSellersScreen({super.key});

  @override
  State<BestSellersScreen> createState() => _BestSellersScreenState();
}

class _BestSellersScreenState extends State<BestSellersScreen> {
  // 'all' = no filter; rest are translation keys matching BestSellerItem.category
  String _selectedCategory = 'all';

  final CartController _cart = Get.find<CartController>();

  static const _categories = [
    'all',
    'body_care',
    'perfumes',
    'medical_devices',
    'pharmacy',
    'topical_care',
  ];

  List get _filtered {
    if (_selectedCategory == 'all') return bestSellers;
    return bestSellers
        .where((p) =>
            p.category == _selectedCategory ||
            p.tags.any((t) =>
                t.toLowerCase().contains(_selectedCategory.toLowerCase())))
        .toList();
  }

  void _openDetails(int index) {
    final item = _filtered[index];
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(
          product: ProductDetails(
            id: item.id,
            name: item.name,
            description: item.category.tr,
            price: item.price,
            imageAsset: item.imageAsset,
            imagePlaceholder: item.imagePlaceholder,
            cartProduct: item.toCartProduct(),
            tags: item.tags,
            rating: item.rating,
            reviews: item.reviewCount.toString(),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.cardColor,
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          const BestSellersHeader(),
          BestSellersFilter(
            categories: _categories,
            selectedCategory: _selectedCategory,
            onSelected: (cat) => setState(() => _selectedCategory = cat),
          ),
          Expanded(child: _buildList()),
        ],
      ),
    );
  }

  // ── AppBar ──────────────────────────────────────────────────────────────────

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: context.cardColor,
      elevation: 0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: context.textPrimary),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        'best_sellers'.tr,
        style: TextStyle(
          color: context.textPrimary,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
      actions: [
        Obx(() => Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.shopping_cart_outlined,
                      color: context.textPrimary),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  ),
                ),
                if (_cart.totalCount > 0)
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
                          '${_cart.totalCount}',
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
    );
  }

  // ── Product list ────────────────────────────────────────────────────────────

  Widget _buildList() {
    final filtered = _filtered;
    if (filtered.isEmpty) {
      return Center(
        child: Text(
          'no_products_category'.tr,
          style: const TextStyle(color: Colors.grey),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      itemBuilder: (_, i) => BestSellerCard(
        item: filtered[i],
        rank: bestSellers.indexOf(filtered[i]) + 1,
        onTap: () => _openDetails(i),
      ),
    );
  }
}