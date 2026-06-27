import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/devices/product_item.dart';
import '../../controllers/settings_controller.dart';

class DeviceProductCard extends StatelessWidget {
  final ProductItem product;
  final bool inCart;
  final VoidCallback onAdd;
  final VoidCallback? onTap;

  const DeviceProductCard({
    super.key,
    required this.product,
    required this.inCart,
    required this.onAdd,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsController>();

    return Obx(() {
      final isDark = settings.darkModeEnabled.value;
      final cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
      final nameColor = isDark ? Colors.white : Colors.black87;
      final descColor = isDark ? Colors.white60 : Colors.black54;
      final priceColor = isDark ? const Color(0xFF90CAF9) : const Color(0xFF0077B6);
      final imageFallbackColor = isDark ? const Color(0xFF2A2A2A) : const Color(0xFFE0E0E0);

      return GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.06),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── Image ─────────────────────────────────────────────
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                child: Hero(
                  tag: 'device_${product.name}',
                  child: Image.asset(
                    product.image,
                    width: double.infinity,
                    height: 150,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 150,
                      color: imageFallbackColor,
                      child: Center(
                        child: Icon(
                          Icons.image_not_supported,
                          size: 40,
                          color: isDark ? Colors.white30 : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // ─── Content ───────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: nameColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.description,
                      style: TextStyle(fontSize: 12, color: descColor),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${product.price.toStringAsFixed(0)} EGP',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: priceColor,
                          ),
                        ),
                        TextButton(
                          onPressed: onAdd,
                          style: TextButton.styleFrom(
                            backgroundColor:
                                const Color(0xFF0077B6),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                          ),
                          child: Text(
                            'add_to_cart'.tr,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}