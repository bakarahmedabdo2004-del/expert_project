import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import 'package:app_links_edited/theme/app_theme.dart';
import '../../controllers/cart_controller.dart';
import '../../models/best_sellers/sellers_model.dart';

class BestSellerCard extends StatelessWidget {
  final BestSellerItem item;
  final int rank;
  final VoidCallback onTap;

  const BestSellerCard({
    super.key,
    required this.item,
    required this.rank,
    required this.onTap,
  });

  Color get _rankColor => switch (rank) {
        1 => const Color(0xFFFFD700),
        2 => const Color(0xFFC0C0C0),
        3 => const Color(0xFFCD7F32),
        _ => Colors.blueGrey,
      };

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: context.cardColor,
          borderRadius: BorderRadius.circular(20),
          border:
              Border.all(color: context.borderColor.withValues(alpha: 0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black
                  .withValues(alpha: context.isDark ? 0.2 : 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            _buildRankBadge(),
            const SizedBox(width: 12),
            Hero(tag: item.id, child: _buildImage(context)),
            const SizedBox(width: 12),
            Expanded(child: _buildInfo(context)),
            _buildAddButton(cart, context),
          ],
        ),
      ),
    );
  }

  // ── Rank badge ─────────────────────────────────────────────────────────────

  Widget _buildRankBadge() {
    return Text(
      rank <= 3 ? ['🥇', '🥈', '🥉'][rank - 1] : '#$rank',
      style: TextStyle(
        fontSize: rank <= 3 ? 24 : 14,
        fontWeight: FontWeight.bold,
        color: _rankColor,
      ),
    );
  }

  // ── Product image ───────────────────────────────────────────────────────────

  Widget _buildImage(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: item.imageColor
            .withValues(alpha: context.isDark ? 0.2 : 1.0),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: item.imageAsset != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  item.imageAsset!,
                  fit: BoxFit.cover,
                  width: 70,
                  height: 70,
                  errorBuilder: (_, __, ___) => Text(
                    item.imagePlaceholder,
                    style: const TextStyle(fontSize: 30),
                  ),
                ),
              )
            : Text(item.imagePlaceholder,
                style: const TextStyle(fontSize: 30)),
      ),
    );
  }

  // ── Info column ─────────────────────────────────────────────────────────────

  Widget _buildInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.category.tr,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: AppTheme.primary,
          ),
        ),
        Text(
          item.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: context.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        _buildRatingRow(context),
        const SizedBox(height: 8),
        Text(
          '${item.price.toStringAsFixed(0)} EGP',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: AppTheme.primary,
          ),
        ),
      ],
    );
  }

  // ── Rating row ──────────────────────────────────────────────────────────────

  Widget _buildRatingRow(BuildContext context) {
    return Row(children: [
      const Icon(Icons.star, color: Colors.orange, size: 14),
      const SizedBox(width: 2),
      Text(
        '${item.rating}',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: context.textPrimary,
        ),
      ),
      const SizedBox(width: 8),
      Text(
        '${_formatCount(item.soldCount)} ${'sold'.tr}',
        style: TextStyle(fontSize: 11, color: context.textSecondary),
      ),
    ]);
  }

  // ── Add to cart button ──────────────────────────────────────────────────────

  Widget _buildAddButton(CartController cart, BuildContext context) {
    return Obx(() {
      final inCart = cart.containsProduct(item.id);
      return IconButton.filled(
        onPressed: () {
          cart.addItem(item.toCartProduct());
          Get.snackbar(
            'success'.tr,
            '${item.name} ${'added_to_cart'.tr}',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        },
        style: IconButton.styleFrom(
          backgroundColor: inCart ? Colors.green : AppTheme.primary,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
        icon: Icon(
          inCart ? Icons.check : Icons.add_shopping_cart,
          size: 20,
        ),
      );
    });
  }

  String _formatCount(int count) =>
      count >= 1000 ? '${(count / 1000).toStringAsFixed(1)}k' : '$count';
}