import 'package:get/get.dart';
import '../models/order/order_model.dart';

class OrderController extends GetxController {
  final orders = <Order>[].obs;

  void addOrder(Order order) {
    final alreadyExists = orders.any((o) => o.id == order.id);
    if (alreadyExists) return;
    orders.insert(0, order);
  }

  void updateOrder(Order updatedOrder) {
    final index = orders.indexWhere((o) => o.id == updatedOrder.id);
    if (index != -1) orders[index] = updatedOrder;
  }

  void cancelOrder(String orderId) {
    final index = orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      orders[index] = Order(
        id: orders[index].id,
        items: orders[index].items,
        subtotal: orders[index].subtotal,
        shipping: orders[index].shipping,
        paymentMethod: orders[index].paymentMethod,
        deliveryEstimate: orders[index].deliveryEstimate,
        date: orders[index].date,
        status: OrderStatus.cancelled,
      );
    }
  }

  void restoreOrder(String id) {
  final index = orders.indexWhere((o) => o.id == id);
  if (index == -1) return;
  final order = orders[index];
  orders[index] = Order(
    id: order.id,
    items: order.items,
    subtotal: order.subtotal,
    shipping: order.shipping,
    paymentMethod: order.paymentMethod,
    deliveryEstimate: order.deliveryEstimate,
    date: order.date,
    status: OrderStatus.pending, // يرجعها pending
  );
}
}