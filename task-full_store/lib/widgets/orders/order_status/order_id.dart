import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/theme_ext.dart';
import '../../../theme/app_theme.dart';

class OrderIdCard extends StatelessWidget {
  final String orderId;
  final String deliveryEstimate;

  const OrderIdCard({
    super.key,
    required this.orderId,
    required this.deliveryEstimate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
        children: [
          Text(
            'order_id'.tr,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: context.textSecondary,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            orderId,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppTheme.primary,
            ),
          ),
          const SizedBox(height: 10),
          Divider(color: context.borderColor, thickness: 1),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.local_shipping_outlined,
                  size: 16, color: context.textSecondary),
              const SizedBox(width: 6),
              Text(
                '${'delivery_estimate'.tr}: ',
                style: TextStyle(fontSize: 13, color: context.textSecondary),
              ),
              Text(
                deliveryEstimate,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: context.textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}