import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../models/cart/cart_product.dart';
import '../../../theme/theme_ext.dart';
import '../../../theme/app_theme.dart';

class OrderSummaryCard extends StatelessWidget {
  final List<CartItem> items;

  const OrderSummaryCard({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.shopping_bag_outlined,
                size: 18, color: AppTheme.primary),
            const SizedBox(width: 8),
            Text(
              'order_summary'.tr,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: context.textPrimary,
              ),
            ),
          ]),
          const SizedBox(height: 14),
          ...items.asMap().entries.map((e) {
            final item = e.value;
            final isLast = e.key == items.length - 1;
            return Column(children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: item.product.imageAsset != null
                        ? Image.asset(
                            item.product.imageAsset!,
                            width: 54,
                            height: 54,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                _placeholder(context, item),
                          )
                        : _placeholder(context, item),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.product.name,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: context.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${'qty'.tr}: ${item.quantity}',
                          style: TextStyle(
                            fontSize: 12,
                            color: context.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'EGP ${(item.product.price * item.quantity).toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primary,
                    ),
                  ),
                ],
              ),
              if (!isLast) ...[
                const SizedBox(height: 12),
                Divider(color: context.borderColor, thickness: 1),
                const SizedBox(height: 12),
              ],
            ]);
          }),
        ],
      ),
    );
  }

  Widget _placeholder(BuildContext context, CartItem item) => Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: item.product.imageColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            item.product.imagePlaceholder,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: context.textSecondary,
            ),
          ),
        ),
      );
}