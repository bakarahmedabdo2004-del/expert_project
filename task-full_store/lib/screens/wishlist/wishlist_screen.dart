import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/wishlist_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../models/wishlist/wishlist_item.dart';
import '../../theme/theme_ext.dart';
import '../../theme/app_theme.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  // ─── Confirm + Undo: Remove single item ──────────────────────
  void _handleRemoveItem(
    BuildContext context,
    WishlistController wishlist,
    int index,
  ) async {
  final item = wishlist.items[index];

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: context.cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'remove_from_wishlist'.tr,
        style: TextStyle(color: context.textPrimary, fontSize: 16, fontWeight: FontWeight.w700),
      ),
      content: Text(
        'remove_item_confirm'.tr,
        style: TextStyle(color: context.textSecondary, fontSize: 14),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text('cancel'.tr, style: TextStyle(color: context.textSecondary)),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text('remove'.tr,
              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600)),
        ),
      ],
    ),
  );

  if (confirmed != true) return;
  wishlist.remove(item.product.id);

  if (!context.mounted) return;
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(SnackBar(
      content: Text('item_removed'.tr, style: const TextStyle(fontWeight: FontWeight.w500)),
      duration: const Duration(seconds: 5),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      action: SnackBarAction(
        label: 'undo'.tr,
        textColor: Colors.white,
        onPressed: () => wishlist.items.insert(index, item), // restore بنفس الترتيب
      ),
    ));
}

// ─── Confirm + Undo: Clear all ────────────────────────────────
void _handleClearAll(BuildContext context, WishlistController wishlist) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: context.cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'clear_wishlist'.tr,
        style: TextStyle(color: context.textPrimary, fontSize: 16, fontWeight: FontWeight.w700),
      ),
      content: Text(
        'clear_wishlist_confirm'.tr,
        style: TextStyle(color: context.textSecondary, fontSize: 14),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text('cancel'.tr, style: TextStyle(color: context.textSecondary)),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text('clear_all'.tr,
              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600)),
        ),
      ],
    ),
  );

  if (confirmed != true) return;

  final snapshot = List<WishlistItem>.from(wishlist.items); // snapshot قبل المسح
  wishlist.clear();

  if (!context.mounted) return;
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(SnackBar(
      content: Text('wishlist_cleared'.tr, style: const TextStyle(fontWeight: FontWeight.w500)),
      duration: const Duration(seconds: 5),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      action: SnackBarAction(
        label: 'undo'.tr,
        textColor: Colors.white,
        onPressed: () => wishlist.items.addAll(snapshot), // restore الكل
      ),
    ));
}

  @override
  Widget build(BuildContext context) {
    final wishlist = Get.find<WishlistController>();
    final cart = Get.find<CartController>();

    return Scaffold(
      backgroundColor: context.bgColor,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'wishlist'.tr,
          style: TextStyle(
            color: context.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        if (wishlist.items.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border, size: 64, color: context.textSecondary),
                const SizedBox(height: 16),
                Text(
                  'wishlist_empty'.tr,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: context.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'wishlist_empty_sub'.tr,
                  style: TextStyle(fontSize: 13, color: context.textSecondary),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            // ─── Header ─────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'items_saved'.trArgs([wishlist.items.length.toString()]),
                    style: TextStyle(fontSize: 13, color: context.textSecondary),
                  ),
                  TextButton(
                    onPressed: () => _handleClearAll(context, wishlist),
                    child: Text(
                      'clear_all'.tr,
                      style: const TextStyle(
                        color: AppTheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ─── List ────────────────────────────────────
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: wishlist.items.length,
                itemBuilder: (_, i) => _WishlistCard(
                  item: wishlist.items[i],
                  onRemove: () => _handleRemoveItem(context, wishlist, i),
                  onMoveToCart: () {
                    cart.addItem(wishlist.items[i].product);
                    wishlist.remove(wishlist.items[i].product.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('added_to_cart'.tr),
                        backgroundColor: AppTheme.success,
                        duration: const Duration(seconds: 1),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

// ─── Wishlist Card ────────────────────────────────────────────────────────────

class _WishlistCard extends StatelessWidget {
  final WishlistItem item;
  final VoidCallback onRemove;
  final VoidCallback onMoveToCart;

  const _WishlistCard({
    required this.item,
    required this.onRemove,
    required this.onMoveToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ─── Image ──────────────────────────────
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: item.product.imageAsset != null
                      ? Image.asset(
                          item.product.imageAsset!,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _placeholder(context),
                        )
                      : _placeholder(context),
                ),
                const SizedBox(width: 12),

                // ─── Info ───────────────────────────────
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (item.category.isNotEmpty)
                        Text(
                          item.category.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.primary,
                            letterSpacing: 0.5,
                          ),
                        ),
                      const SizedBox(height: 4),
                      Text(
                        item.product.name,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: context.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(children: [
                        Icon(
                          Icons.circle,
                          size: 8,
                          color: item.isInStock
                              ? AppTheme.success
                              : context.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          item.isInStock ? 'in_stock'.tr : 'unavailable'.tr,
                          style: TextStyle(
                            fontSize: 12,
                            color: item.isInStock
                                ? AppTheme.success
                                : context.textSecondary,
                          ),
                        ),
                      ]),
                      const SizedBox(height: 6),
                      Text(
                        '${item.product.price.toStringAsFixed(2)} EGP',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: context.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),

                // ─── Delete ─────────────────────────────
                IconButton(
                  onPressed: onRemove,
                  icon: Icon(Icons.delete_outline,
                      color: context.textSecondary, size: 20),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),

          // ─── Action Button ───────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: SizedBox(
              width: double.infinity,
              height: 44,
              child: item.isInStock
                  ? ElevatedButton.icon(
                      onPressed: onMoveToCart,
                      icon: const Icon(Icons.shopping_cart_outlined, size: 16),
                      label: Text(
                        'move_to_cart'.tr,
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    )
                  : OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_outlined, size: 16),
                      label: Text(
                        'notify_me'.tr,
                        style: const TextStyle(fontSize: 14),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: context.textSecondary,
                        side: BorderSide(color: context.borderColor),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _placeholder(BuildContext context) => Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: item.product.imageColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            item.product.imagePlaceholder,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: context.textSecondary,
            ),
          ),
        ),
      );
}