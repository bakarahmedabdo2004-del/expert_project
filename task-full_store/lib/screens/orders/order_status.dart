import 'package:flutter/material.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import 'package:get/get.dart';
import '../../controllers/order_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../models/cart/cart_product.dart';
import '../../models/order/order_model.dart';
import '../../widgets/orders/order_status/order_status_exports.dart';
import 'track_order_screen.dart';

class OrderStatusScreen extends StatefulWidget {
  final List<CartItem> items;
  final double subtotal;
  final double shipping;
  final String paymentMethod;
  final String deliveryEstimate;
  final bool isBuyNow;

  const OrderStatusScreen({
    super.key,
    required this.items,
    required this.subtotal,
    required this.shipping,
    required this.paymentMethod,
    required this.deliveryEstimate,
    this.isBuyNow = false,
  });

  @override
  State<OrderStatusScreen> createState() => _OrderStatusScreenState();
}

class _OrderStatusScreenState extends State<OrderStatusScreen> {
  late final String _orderId;
  bool _orderSaved = false;

  double get total => widget.subtotal + widget.shipping;

  @override
  void initState() {
    super.initState();
    _orderId =
        '#ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_orderSaved) {
        _orderSaved = true;
        _saveOrder();
        if (!widget.isBuyNow) {
          Get.find<CartController>().clearCart();
        }
      }
    });
  }

  void _saveOrder() {
    Get.find<OrderController>().addOrder(Order(
      id: _orderId,
      items: widget.items,
      subtotal: widget.subtotal,
      shipping: widget.shipping,
      paymentMethod: widget.paymentMethod,
      deliveryEstimate: widget.deliveryEstimate,
      date: DateTime.now(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.cardColor,
      appBar: AppBar(
        backgroundColor: context.cardColor,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text('Order Status',
            style: TextStyle(
                color: context.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 17)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [
            _buildSuccessHeader(),
            const SizedBox(height: 20),
            OrderIdCard(
                orderId: _orderId,
                deliveryEstimate: widget.deliveryEstimate),
            const SizedBox(height: 20),
            OrderSummaryCard(items: widget.items),
            const SizedBox(height: 20),
            PaymentTotalsCard(
              paymentMethod: widget.paymentMethod,
              subtotal: widget.subtotal,
              shipping: widget.shipping,
              total: total,
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TrackOrderScreen(
                      order: Order(
                        id: _orderId,
                        items: widget.items,
                        subtotal: widget.subtotal,
                        shipping: widget.shipping,
                        paymentMethod: widget.paymentMethod,
                        deliveryEstimate: widget.deliveryEstimate,
                        date: DateTime.now(),
                        status: OrderStatus.shipped,
                      ),
                    ),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: Text('track_order'.tr,
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton(
                onPressed: () =>
                    Navigator.of(context).popUntil((route) => route.isFirst),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.black87,
                  side: const BorderSide(
                      color: Color(0xFFDDE1E7), width: 1.5),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  'continue_shopping'.tr,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: context.textPrimary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessHeader() {
    return Column(
      children: [
        Container(
          width: 72, height: 72,
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFBFDBFE), width: 2),
          ),
          child: const Icon(Icons.check_circle_rounded,
              color: Color(0xFF2563EB), size: 40),
        ),
        const SizedBox(height: 14),
        Text('Thank You for Your Order!',
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: context.textPrimary)),
        const SizedBox(height: 6),
        const Text(
          'Your order has been placed and is being processed.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
        ),
      ],
    );
  }
}
