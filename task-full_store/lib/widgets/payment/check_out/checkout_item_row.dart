import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../models/cart/cart_product.dart';
import 'package:app_links_edited/theme/theme_ext.dart'; // مسار الـ Extension الخاص بك

class CheckoutItemRow extends StatelessWidget {
  final CartItem item;

  const CheckoutItemRow({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.cardColor, // متوافق مع الوضع الليلي
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).dividerColor.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: item.product.imageAsset != null
                ? Image.asset(
                    item.product.imageAsset!,
                    width: 48, height: 48,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _placeholder(context),
                  )
                : _placeholder(context),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.product.name,
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: context.textPrimary)), // لون نص ديناميكي
                const SizedBox(height: 4),
                Text('${'qty'.tr}: ${item.quantity}', // الترجمة
                    style: TextStyle(
                        fontSize: 12, 
                        color: context.textPrimary.withValues(alpha: 0.6))),
              ],
            ),
          ),
          Text(
            // استخدام مفتاح العملة لتتوافق مع اللغة
            '${(item.product.price * item.quantity).toStringAsFixed(2)} ${'currency'.tr}',
            style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).primaryColor), // استخدام اللون الأساسي من الثيم
          ),
        ],
      ),
    );
  }

  Widget _placeholder(BuildContext context) => Container(
        width: 48, height: 48,
        decoration: BoxDecoration(
          // تقليل الشفافية ليتناسب أكثر مع الوضع الليلي
          color: item.product.imageColor.withValues(alpha: 0.2), 
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(item.product.imagePlaceholder,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: context.textPrimary.withValues(alpha: 0.5))),
        ),
      );
}