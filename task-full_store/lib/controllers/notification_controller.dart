import 'package:get/get.dart';
import 'package:app_links_edited/models/notifications/notification_model.dart';
// ─── Controller ───────────────────────────────────────────────────────────────

class NotificationsController extends GetxController {
  final notifications = <AppNotification>[
    AppNotification(
      id: '1',
      title: 'Order Shipped!',
      body: 'Your order #ORD-55829 is on its way. Expected delivery today.',
      type: NotificationType.order,
      time: DateTime.now().subtract(const Duration(minutes: 15)),
    ),
    AppNotification(
      id: '2',
      title: 'Refill Reminder',
      body: 'Your chronic medication is due for refill in 3 days.',
      type: NotificationType.reminder,
      time: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    AppNotification(
      id: '3',
      title: '20% Off Medical Devices',
      body: 'Flash sale on blood pressure monitors and glucose meters. Today only!',
      type: NotificationType.promo,
      time: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    AppNotification(
      id: '4',
      title: 'Order Delivered',
      body: 'Your order #ORD-55721 has been delivered successfully.',
      type: NotificationType.order,
      time: DateTime.now().subtract(const Duration(days: 1)),
      isRead: true,
    ),
    AppNotification(
      id: '5',
      title: 'Prescription Approved',
      body: 'Your prescription for Panadol Extra has been approved by the pharmacist.',
      type: NotificationType.system,
      time: DateTime.now().subtract(const Duration(days: 1)),
      isRead: true,
    ),
    AppNotification(
      id: '6',
      title: 'New Arrivals',
      body: 'Check out our latest collection of skincare and body care products.',
      type: NotificationType.promo,
      time: DateTime.now().subtract(const Duration(days: 2)),
      isRead: true,
    ),
    AppNotification(
      id: '7',
      title: 'App Update Available',
      body: 'A new version of MediStore is available with improved features.',
      type: NotificationType.system,
      time: DateTime.now().subtract(const Duration(days: 3)),
      isRead: true,
    ),
  ].obs;

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  void markAsRead(String id) {
    final index = notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      notifications[index].isRead = true;
      notifications.refresh();
    }
  }

  void markAllAsRead() {
    for (final n in notifications) {
      n.isRead = true;
    }
    notifications.refresh();
  }

  void remove(String id) =>
      notifications.removeWhere((n) => n.id == id);

  void clearAll() => notifications.clear();
}
