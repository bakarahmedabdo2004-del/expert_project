import 'package:flutter/material.dart';
import 'package:get/get.dart'; // استدعاء GetX للترجمة
import '../../models/creams_&_perfumes/body_care_product_model.dart';

class BodyCareProductCard extends StatelessWidget {
  final BodyCareProductModel product;
  final VoidCallback onAdd;
  final bool inCart;
  final VoidCallback? onTap;

  const BodyCareProductCard({
    super.key,
    required this.product,
    required this.onAdd,
    this.inCart = false,
    this.onTap,
  });

  
  Color _getTagColor(BuildContext context, String tag, {bool isBackground = true}) {
    final theme = Theme.of(context);
    
    if (tag == 'Organic') {
      return isBackground 
          ? Colors.green.withValues(alpha: 0.1) 
          : Colors.green[700]!;
    }
    
    
    return isBackground 
        ? theme.colorScheme.primaryContainer.withValues(alpha: 0.5)
        : theme.colorScheme.primary;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    //final isAr = Get.locale?.languageCode == 'ar';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: theme.dividerColor.withValues(alpha: 0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
              child: Hero(
                tag: 'bodycare_${product.id}',
                child: Image.asset(
                  product.image,
                  height: 225,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tag Container
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: _getTagColor(context, product.tag),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      product.tag,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: _getTagColor(context, product.tag, isBackground: false),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 5),
                  // Rating Row
                  Row(
                    children: [
                      const Icon(Icons.star, color: Color(0xFFF5C242), size: 15),
                      const SizedBox(width: 4),
                      Text(
                        product.rating,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.8),
                        ),
                      ),
                      Text(
                        ' (${product.reviews} ${'reviews'.tr})',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.hintColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Price & Button Row
                  Row(
                    children: [
                      Text(
                        '${product.price} ${'currency_egp'.tr}',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: 100,
                        height: 36,
                        child: ElevatedButton(
                          onPressed: onAdd,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: inCart 
                                ? Colors.green 
                                : theme.colorScheme.primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                inCart ? Icons.check : Icons.shopping_cart_outlined,
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                inCart ? 'in_cart'.tr : 'add_to_cart'.tr,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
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
  }
}