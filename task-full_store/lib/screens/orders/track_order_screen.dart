import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../theme/theme_ext.dart';
import '../../theme/app_theme.dart';
import '../../models/order/order_model.dart';

class TrackOrderScreen extends StatelessWidget {
  final Order order;

  const TrackOrderScreen({super.key, required this.order});

  List<_TrackStep> get _steps {
    final steps = [
      _TrackStep(label: 'step_order_received'.tr, time: '10:15 AM'),
      _TrackStep(label: 'step_pharmacist_verification'.tr, time: '11:30 AM'),
      _TrackStep(label: 'step_preparing'.tr, time: '01:45 PM'),
      _TrackStep(label: 'step_shipped'.tr, time: 'step_courier_away'.tr),
      _TrackStep(label: 'step_delivered'.tr, time: ''),
    ];

    final doneCount = switch (order.status) {
      OrderStatus.pending => 1,
      OrderStatus.shipped => 4,
      OrderStatus.delivered => 5,
      OrderStatus.cancelled => 0,
    };

    return steps.asMap().entries.map((e) {
      final idx = e.key;
      final step = e.value;
      return _TrackStep(
        label: step.label,
        time: step.time,
        isDone: idx < doneCount,
        isCurrent: idx == doneCount - 1 && doneCount < steps.length,
      );
    }).toList();
  }

  String get _statusLabel => switch (order.status) {
        OrderStatus.pending => 'status_processing'.tr,
        OrderStatus.shipped => 'status_in_transit'.tr,
        OrderStatus.delivered => 'status_delivered'.tr,
        OrderStatus.cancelled => 'status_cancelled'.tr,
      };

  Color get _statusColor => switch (order.status) {
        OrderStatus.pending => AppTheme.primary,
        OrderStatus.shipped => AppTheme.primary,
        OrderStatus.delivered => AppTheme.success,
        OrderStatus.cancelled => Colors.red,
      };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bgColor,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'track_order_title'.tr,
          style: TextStyle(
            color: context.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert, color: context.textPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Map Placeholder ─────────────────────────
            Container(
              height: 180,
              width: double.infinity,
              color: context.isDark
                  ? const Color(0xFF1E3A4A)
                  : const Color(0xFFD4E8F0),
              child: Stack(
                children: [
                  CustomPaint(
                    size: const Size(double.infinity, 180),
                    painter: _MapPainter(),
                  ),
                  const Center(
                    child: Icon(Icons.location_on,
                        color: AppTheme.primary, size: 40),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ─── Order ID + Status ─────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${'order_prefix'.tr} ${order.id}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: context.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${'expected_delivery'.tr}: ${order.deliveryEstimate}',
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppTheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: _statusColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: _statusColor.withValues(alpha: 0.3)),
                        ),
                        child: Text(
                          _statusLabel,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: _statusColor,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ─── Order Progress ────────────────────
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: context.cardColor,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'order_progress'.tr,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: context.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ..._steps.asMap().entries.map((e) {
                          final isLast = e.key == _steps.length - 1;
                          return _TrackStepTile(
                              step: e.value, isLast: isLast);
                        }),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ─── Need Help ─────────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.headset_mic_outlined, size: 18),
                      label: Text(
                        'need_help'.tr,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ─── Contact Support ───────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.phone_outlined, size: 18),
                      label: Text(
                        'contact_support'.tr,
                        style: const TextStyle(fontSize: 15),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: context.textPrimary,
                        side: BorderSide(color: context.borderColor),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ─── Footer ────────────────────────────
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: context.cardColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: context.borderColor),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.receipt_long_outlined,
                            size: 18, color: context.textSecondary),
                        const SizedBox(width: 10),
                        Text(
                          '${'total_items'.tr}: ${order.itemCount} ${order.itemCount == 1 ? 'item_singular'.tr : 'item_plural'.tr}',
                          style: TextStyle(
                              fontSize: 13, color: context.textSecondary),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Text(
                            'view_order'.tr,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Track Step Model ─────────────────────────────────────────────────────────

class _TrackStep {
  final String label;
  final String time;
  final bool isDone;
  final bool isCurrent;

  const _TrackStep({
    required this.label,
    required this.time,
    this.isDone = false,
    this.isCurrent = false,
  });
}

// ─── Track Step Tile ──────────────────────────────────────────────────────────

class _TrackStepTile extends StatelessWidget {
  final _TrackStep step;
  final bool isLast;

  const _TrackStepTile({required this.step, required this.isLast});

  @override
  Widget build(BuildContext context) {
    final activeColor = AppTheme.primary;
    final inactiveColor = context.borderColor;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ─── Timeline ──────────────────────────────────
        Column(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: step.isDone
                    ? activeColor
                    : step.isCurrent
                        ? context.cardColor
                        : context.borderColor.withValues(alpha: 0.4),
                shape: BoxShape.circle,
                border: Border.all(
                  color: step.isDone || step.isCurrent
                      ? activeColor
                      : inactiveColor,
                  width: step.isCurrent ? 2 : 0,
                ),
              ),
              child: step.isDone
                  ? const Icon(Icons.check, color: Colors.white, size: 16)
                  : step.isCurrent
                      ? Center(
                          child: Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: activeColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        )
                      : null,
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 36,
                color: step.isDone ? activeColor : inactiveColor,
              ),
          ],
        ),
        const SizedBox(width: 12),

        // ─── Label ─────────────────────────────────────
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: step.isDone || step.isCurrent
                        ? context.textPrimary
                        : context.textSecondary,
                  ),
                ),
                if (step.time.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    step.time,
                    style: TextStyle(
                        fontSize: 12, color: context.textSecondary),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Map Painter ─────────────────────────────────────────────────────────────

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.3)
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    final roadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.6)
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(0, size.height * 0.4),
        Offset(size.width, size.height * 0.4), roadPaint);
    canvas.drawLine(Offset(size.width * 0.5, 0),
        Offset(size.width * 0.5, size.height), roadPaint);
    canvas.drawLine(Offset(size.width * 0.2, size.height * 0.7),
        Offset(size.width * 0.8, size.height * 0.2), roadPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}