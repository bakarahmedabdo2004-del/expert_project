import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/theme_ext.dart';
import '../../../theme/app_theme.dart';
import 'total_row.dart';

class PaymentTotalsCard extends StatelessWidget {
  final String paymentMethod;
  final double subtotal;
  final double shipping;
  final double total;

  const PaymentTotalsCard({
    super.key,
    required this.paymentMethod,
    required this.subtotal,
    required this.shipping,
    required this.total,
  });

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
        children: [
          Row(children: [
            Icon(Icons.credit_card, size: 18, color: context.textSecondary),
            const SizedBox(width: 8),
            Text(
              'payment_method'.tr,
              style: TextStyle(fontSize: 13, color: context.textSecondary),
            ),
            const Spacer(),
            Text(
              paymentMethod,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: context.textPrimary,
              ),
            ),
          ]),
          const SizedBox(height: 14),
          Divider(color: context.borderColor, thickness: 1),
          const SizedBox(height: 14),
          TotalRow(
            label: 'subtotal'.tr,
            value: 'EGP ${subtotal.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 10),
          TotalRow(
            label: 'shipping'.tr,
            value: shipping == 0
                ? 'free'.tr
                : 'EGP ${shipping.toStringAsFixed(2)}',
            valueColor: shipping == 0 ? AppTheme.success : context.textPrimary,
          ),
          const SizedBox(height: 14),
          Divider(color: context.borderColor, thickness: 1),
          const SizedBox(height: 14),
          TotalRow(
            label: 'total'.tr,
            value: 'EGP ${total.toStringAsFixed(2)}',
            labelStyle: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: context.textPrimary,
            ),
            valueStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppTheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}