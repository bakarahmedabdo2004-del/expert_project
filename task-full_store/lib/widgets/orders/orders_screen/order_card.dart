import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/theme_ext.dart';
import '../../../models/order/order_model.dart';
import '../../../screens/orders/track_order_screen.dart';
import '../../../screens/orders/modify_order_screen.dart';

extension OrderExt on Order {
  bool get isActive =>
      status == OrderStatus.pending || status == OrderStatus.shipped;

  IconData get statusIcon => switch (status) {
        OrderStatus.pending   => Icons.hourglass_top,
        OrderStatus.shipped   => Icons.local_shipping_outlined,
        OrderStatus.delivered => Icons.check_circle_outline,
        OrderStatus.cancelled => Icons.cancel_outlined,
      };
}

class OrderCard extends StatelessWidget {
  final Order order;
  const OrderCard({super.key, required this.order});

  Color _getStatusColor(BuildContext context) => switch (order.status) {
        OrderStatus.pending   => Theme.of(context).primaryColor,
        OrderStatus.shipped   => Theme.of(context).primaryColor,
        OrderStatus.delivered => Colors.greenAccent[700]!,
        OrderStatus.cancelled => Colors.redAccent,
      };

  String get _statusLabel => switch (order.status) {
        OrderStatus.pending   => 'status_processing'.tr,
        OrderStatus.shipped   => 'status_in_transit'.tr,
        OrderStatus.delivered => 'status_delivered'.tr,
        OrderStatus.cancelled => 'status_cancelled'.tr,
      };

  String get _itemsDescription {
    if (order.items.isEmpty) return '';
    final first = order.items.first.product.name;
    final rest = order.items.length - 1;
    return rest > 0 ? '$first + $rest ${'other_items'.tr}' : first;
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
                alpha: context.isDark ? 0.2 : 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(order.statusIcon, color: statusColor, size: 18),
                const SizedBox(width: 8),
                Text(_statusLabel,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: statusColor)),
                const Spacer(),
                Text(order.formattedDate,
                    style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 6),
            Text(order.id,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: context.textPrimary)),
            const SizedBox(height: 12),
            Divider(height: 1, color: Theme.of(context).dividerColor),
            const SizedBox(height: 12),
            Row(
              children: [
                if (order.items.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: order.items.first.product.imageAsset != null
                        ? Image.asset(
                            order.items.first.product.imageAsset!,
                            width: 52, height: 52, fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                _imgPlaceholder(context),
                          )
                        : _imgPlaceholder(context),
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_itemsDescription,
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: context.textPrimary)),
                      const SizedBox(height: 4),
                      Text(
                        '${order.total.toStringAsFixed(0)} EGP',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).primaryColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                if (order.isActive) ...[
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () =>
                          Get.to(() => TrackOrderScreen(order: order)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text('track_order'.tr,
                          style: const TextStyle(fontSize: 13)),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: OutlinedButton(
                    onPressed: () =>
                        Get.to(() => ModifyOrderScreen(order: order)),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: context.textPrimary,
                      side: BorderSide(
                          color: Theme.of(context).dividerColor),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(
                      order.status == OrderStatus.pending
                          ? 'modify_order'.tr
                          : 'view_order'.tr,
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _imgPlaceholder(BuildContext context) => Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: order.items.first.product.imageColor
              .withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(order.items.first.product.imagePlaceholder,
              style: const TextStyle(fontSize: 18)),
        ),
      );
}