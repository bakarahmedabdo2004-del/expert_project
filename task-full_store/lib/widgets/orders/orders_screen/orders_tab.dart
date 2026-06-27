import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/theme_ext.dart';
import '../../../controllers/order_controller.dart';
import '../../../models/order/order_model.dart';
import 'order_card.dart';
import 'refill_reminder_card.dart';

class OrdersTab extends StatelessWidget {
  final bool isPast;
  const OrdersTab({super.key, required this.isPast});

  @override
  Widget build(BuildContext context) {
    final orderController = Get.find<OrderController>();

    return Obx(() {
      final orders = orderController.orders.where((o) {
        if (isPast) {
          return o.status == OrderStatus.delivered ||
              o.status == OrderStatus.cancelled;
        } else {
          return o.status == OrderStatus.pending ||
              o.status == OrderStatus.shipped;
        }
      }).toList();

      if (orders.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80, height: 80,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor
                      .withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).primaryColor
                        .withValues(alpha: 0.2),
                    width: 2,
                  ),
                ),
                child: Icon(Icons.receipt_long_outlined,
                    color: Theme.of(context).primaryColor, size: 36),
              ),
              const SizedBox(height: 16),
              Text(
                isPast ? 'no_past_orders'.tr : 'no_current_orders'.tr,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: context.textPrimary),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length + (isPast ? 0 : 1),
        itemBuilder: (context, index) {
          if (!isPast && index == orders.length) {
            return const RefillReminderCard();
          }
          return OrderCard(order: orders[index]);
        },
      );
    });
  }
}