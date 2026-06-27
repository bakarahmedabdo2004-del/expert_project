import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/cart/cart_product.dart';
import '../../controllers/settings_controller.dart';

class CartItemCard extends StatelessWidget {
  final CartItem item;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final VoidCallback onRemove;

  const CartItemCard({
    super.key,
    required this.item,
    required this.onApprove,
    required this.onReject,
    required this.onRemove,
  });

  Color get _statusColor => switch (item.prescriptionStatus) {
        PrescriptionStatus.pending => const Color(0xFFF57C00),
        PrescriptionStatus.approved => Colors.green,
        PrescriptionStatus.rejected => Colors.red,
        _ => const Color(0xFF1565C0),
      };

  String get _statusLabel => switch (item.prescriptionStatus) {
        PrescriptionStatus.pending => 'cart_rx_pending'.tr,
        PrescriptionStatus.approved => 'cart_rx_approved'.tr,
        PrescriptionStatus.rejected => 'cart_rx_rejected'.tr,
        _ => '',
      };

  Border? _border(bool isDark) => switch (item.prescriptionStatus) {
        PrescriptionStatus.pending =>
          Border.all(color: const Color(0xFFFFCC02), width: 1.5),
        PrescriptionStatus.approved =>
          Border.all(color: Colors.green, width: 1.5),
        PrescriptionStatus.rejected =>
          Border.all(color: Colors.red, width: 1.5),
        _ => isDark ? Border.all(color: const Color(0xFF2A2A2A)) : null,
      };

  Widget _placeholder(bool isDark) => Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: item.product.imageColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            item.product.imagePlaceholder,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white54 : Colors.black54,
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsController>();

    return Obx(() {
      final isDark = settings.darkModeEnabled.value;
      final isRejected = item.prescriptionStatus == PrescriptionStatus.rejected;

      final cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
      final nameColor = isDark ? Colors.white : Colors.black87;
      final subtitleColor = isDark ? Colors.white54 : Colors.grey[500]!;
      final priceColor = isDark ? const Color(0xFF90CAF9) : const Color(0xFF1565C0);
      final dividerColor = isDark ? const Color(0xFF2A2A2A) : Colors.grey[300]!;
      final pharmacistLabelColor = isDark ? Colors.white38 : Colors.grey;

      return Opacity(
        opacity: isRejected ? 0.6 : 1.0,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(12),
            border: _border(isDark),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── Main Row ─────────────────────────────────────────
              Row(children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: item.product.imageAsset != null
                      ? Image.asset(
                          item.product.imageAsset!,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _placeholder(isDark),
                        )
                      : _placeholder(isDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.product.name,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: nameColor,
                        ),
                      ),
                      Text(
                        item.product.subtitle,
                        style: TextStyle(fontSize: 12, color: subtitleColor),
                      ),
                      Text(
                        '${item.product.price.toStringAsFixed(2)} EGP × ${item.quantity}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: priceColor,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline,
                      color: Colors.red, size: 20),
                  onPressed: onRemove,
                ),
              ]),

              // ─── Prescription Status Badge ────────────────────────
              if (item.prescriptionStatus != PrescriptionStatus.notRequired) ...[
                const SizedBox(height: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: _statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.medical_services_outlined,
                        size: 14, color: _statusColor),
                    const SizedBox(width: 6),
                    Text(
                      _statusLabel,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _statusColor,
                      ),
                    ),
                  ]),
                ),
              ],

              // ─── Pharmacist Actions (Demo) ────────────────────────
              if (item.prescriptionStatus == PrescriptionStatus.pending) ...[
                const SizedBox(height: 10),
                Divider(height: 1, color: dividerColor),
                const SizedBox(height: 8),
                Text(
                  'cart_pharmacist_actions'.tr,
                  style: TextStyle(
                    fontSize: 11,
                    color: pharmacistLabelColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                Row(children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onReject,
                      icon: const Icon(Icons.close, size: 14),
                      label: Text(
                        'cart_reject'.tr,
                        style: const TextStyle(fontSize: 12),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: onApprove,
                      icon: const Icon(Icons.check, size: 14),
                      label: Text(
                        'cart_approve'.tr,
                        style: const TextStyle(fontSize: 12),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        elevation: 0,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                  ),
                ]),
              ],

              // ─── Rejected Message ─────────────────────────────────
              if (isRejected) ...[
                const SizedBox(height: 8),
                Text(
                  'cart_rx_rejected_msg'.tr,
                  style: const TextStyle(fontSize: 11, color: Colors.red),
                ),
              ],
            ],
          ),
        ),
      );
    });
  }
}