import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../theme/app_theme.dart';
import '../../theme/theme_ext.dart';
import '../../models/notifications/notification_model.dart';
import '../../controllers/notification_controller.dart';
import '../../widgets/notifications/notification_card.dart';
import '../../widgets/notifications/group_header.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NotificationsController());

    return Scaffold(
      backgroundColor: context.bgColor,
      appBar: AppBar(
        backgroundColor: context.cardColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'notifications'.tr,
          style: TextStyle(
              color: context.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          Obx(() => controller.unreadCount > 0
              ? TextButton(
                  onPressed: controller.markAllAsRead,
                  child: Text(
                    'mark_all_read'.tr,
                    style: const TextStyle(
                        color: AppTheme.primary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600),
                  ),
                )
              : const SizedBox.shrink()),
        ],
      ),
      body: Obx(() {
        if (controller.notifications.isEmpty) {
          return _buildEmptyState(context);
        }

        final now = DateTime.now();
        final today     = <AppNotification>[];
        final yesterday = <AppNotification>[];
        final older     = <AppNotification>[];

        for (final n in controller.notifications) {
          final nDate     = DateTime(n.time.year, n.time.month, n.time.day);
          final todayDate = DateTime(now.year, now.month, now.day);
          final diff      = todayDate.difference(nDate).inDays;

          if (diff == 0) {
            today.add(n);
          } else if (diff == 1) yesterday.add(n);
          else                older.add(n);
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (today.isNotEmpty) ...[
              GroupHeader(
                  title: 'today'.tr,
                  count: today.where((n) => !n.isRead).length),
              ...today.map((n) => _buildCard(context, n, controller)),
            ],
            if (yesterday.isNotEmpty) ...[
              GroupHeader(
                  title: 'yesterday'.tr,
                  count: yesterday.where((n) => !n.isRead).length),
              ...yesterday.map((n) => _buildCard(context, n, controller)),
            ],
            if (older.isNotEmpty) ...[
              GroupHeader(
                  title: 'earlier'.tr,
                  count: older.where((n) => !n.isRead).length),
              ...older.map((n) => _buildCard(context, n, controller)),
            ],
            const SizedBox(height: 20),
            Center(
              child: TextButton(
                onPressed: controller.clearAll,
                child: Text(
                  'clear_all'.tr,
                  style: TextStyle(
                      color: context.textSecondary, fontSize: 13),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_off_outlined,
              size: 64,
              color: context.textSecondary.withValues(alpha: 0.5)),
          const SizedBox(height: 16),
          Text('no_notifications'.tr,
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: context.textSecondary)),
          const SizedBox(height: 8),
          Text('all_caught_up'.tr,
              style: TextStyle(
                  fontSize: 13,
                  color: context.textSecondary.withValues(alpha: 0.7))),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context, AppNotification n,
      NotificationsController controller) {
    return NotificationCard(
      notification: n,
      onTap: () => controller.markAsRead(n.id),
      onDismiss: () => controller.remove(n.id),
    );
  }
}