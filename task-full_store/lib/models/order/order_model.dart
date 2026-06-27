import '../../models/cart/cart_product.dart';

enum OrderStatus { pending, shipped, delivered, cancelled }

class Order {
  final String id;
  final List<CartItem> items;
  final double subtotal;
  final double shipping;
  final String paymentMethod;
  final String deliveryEstimate;
  final DateTime date;
  OrderStatus status;

  Order({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.shipping,
    required this.paymentMethod,
    required this.deliveryEstimate,
    required this.date,
    this.status = OrderStatus.pending,
  });

  int get itemCount => items.fold(0, (sum, i) => sum + i.quantity);
  double get total => subtotal + shipping;

  String get formattedDate {
    return '${date.day}/${date.month}/${date.year}';
  }
}