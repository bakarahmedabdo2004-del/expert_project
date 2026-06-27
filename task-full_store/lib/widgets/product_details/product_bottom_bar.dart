import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/cart_controller.dart';
import '../../controllers/wishlist_controller.dart';
import '../../models/cart/cart_product.dart';
import '../../models/product_details/product_details.dart';
import '../../screens/payment/checkout_screen.dart';
import '../../theme/theme_ext.dart';
import '../../theme/app_theme.dart';

class ProductBottomBar extends StatelessWidget {
  final ProductDetails product;

  const ProductBottomBar({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    final wishlist = Get.find<WishlistController>();

    return Obx(() {
      // final inCart = cart.containsProduct(product.cartProduct.id);
      final inWishlist = wishlist.isInWishlist(product.cartProduct.id);

      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: context.cardColor,
          border: Border(top: BorderSide(color: context.borderColor)),
        ),
        child: Row(
          children: [
            // ─── Wishlist Icon ───────────────────────────
            GestureDetector(
              onTap: () => wishlist.toggle(
                product.cartProduct,
                category: product.tags?.isNotEmpty == true
                    ? product.tags!.first
                    : '',
              ),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: inWishlist
                      ? Colors.red.withValues(alpha: 0.1)
                      : context.borderColor.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  inWishlist ? Icons.favorite : Icons.favorite_border,
                  color: inWishlist ? Colors.red : context.textSecondary,
                  size: 22,
                ),
              ),
            ),
            const SizedBox(width: 10),

            // ─── Add to Cart ─────────────────────────────
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  cart.addItem(product.cartProduct);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          '${product.name} ${'added_to_cart'.tr}'),
                      backgroundColor: AppTheme.success,
                      duration: const Duration(seconds: 1),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.borderColor,
                  foregroundColor: context.textPrimary,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                icon: const Icon(Icons.shopping_cart_outlined, size: 18),
                label: Text(
                    'add_to_cart'.tr,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
              ),
            ),
            const SizedBox(width: 10),

            // ─── Buy Now ─────────────────────────────────
            Expanded(
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CheckoutScreen(
                      buyNowItems: [
                        CartItem(product: product.cartProduct, quantity: 1)
                      ],
                    ),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: Text('buy_now'.tr,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      );
    });
  }
}