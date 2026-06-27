import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import '../../models/cart/cart_product.dart';
import '../../controllers/cart_controller.dart';
import '../../widgets/cart/cart_item.dart';
import '../payment/checkout_screen.dart';
import '../../theme/app_theme.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();

    return Obx(() => Scaffold(
          backgroundColor: context.bgColor, // استخدام لون الخلفية العام
          appBar: AppBar(
            backgroundColor: context.cardColor,
            elevation: 0,
            centerTitle: true,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: context.textPrimary),
              onPressed: () => Get.back(), // استخدام GetX للتنقل
            ),
            title: Text(
              '${'my_cart'.tr} (${cart.items.length})',
              style: TextStyle(
                  color: context.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.bold),
            ),
          ),
          body: cart.items.isEmpty
              ? _buildEmptyState(context)
              : Column(
                  children: [
                    // تنبيه الوصفة الطبية (يظهر فقط عند الحاجة)
                    if (cart.items.any((c) =>
                        c.prescriptionStatus == PrescriptionStatus.pending))
                      _buildPrescriptionWarning(context),
                    
                    // قائمة المنتجات
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: cart.items.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) {
                          final item = cart.items[i];
                          return CartItemCard(
                            item: item,
                            onApprove: () => cart.approveItem(item.product.id),
                            onReject: () => cart.rejectItem(item.product.id),
                            onRemove: () => cart.removeItem(item.product.id),
                          );
                        },
                      ),
                    ),
                    
                    // ملخص السعر وزر الدفع
                    _buildCartSummary(context, cart),
                  ],
                ),
        ));
  }

  // واجهة السلة الفارغة
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined,
              size: 80, color: context.textSecondary.withValues(alpha: 0.3)),
          const SizedBox(height: 20),
          Text(
            'cart_empty_title'.tr,
            style: TextStyle(
                color: context.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'cart_empty_subtitle'.tr,
            style: TextStyle(color: context.textSecondary, fontSize: 14),
          ),
        ],
      ),
    );
  }

  // رسالة تنبيه الوصفة الطبية
  Widget _buildPrescriptionWarning(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.isDarkMode 
            ? Colors.amber.withValues(alpha: 0.1) 
            : const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            color: context.isDarkMode ? Colors.amber.withValues(alpha: 0.5) : const Color(0xFFFFCC02)),
      ),
      child: Row(children: [
        const Icon(Icons.info_outline, color: Colors.orange, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            'prescription_pending_msg'.tr,
            style: TextStyle(
                fontSize: 12,
                color: context.textPrimary,
                height: 1.4),
          ),
        ),
      ]),
    );
  }

  // ملخص السلة السفلي
  Widget _buildCartSummary(BuildContext context, CartController cart) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: context.isDarkMode ? 0.3 : 0.05),
              blurRadius: 15,
              offset: const Offset(0, -5))
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('total_amount'.tr,
                    style: TextStyle(
                        fontSize: 16,
                        color: context.textSecondary,
                        fontWeight: FontWeight.w500)),
                Text('${cart.total.toStringAsFixed(2)} EGP',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.primary)),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: cart.canCheckout
                    ? () => Get.to(() => const CheckoutScreen())
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                  disabledBackgroundColor: context.isDarkMode ? Colors.grey[800] : Colors.grey[300],
                ),
                child: Text(
                  cart.canCheckout ? 'place_order'.tr : 'awaiting_approval'.tr,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}