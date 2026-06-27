import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/creams_&_perfumes/topical_care_product_model.dart';
import '../../../theme/theme_ext.dart';
import '../../../theme/app_theme.dart';

class TopicalCareProductCard extends StatefulWidget {
  final TopicalCareProductModel product;
  final VoidCallback onAdd;
  final VoidCallback? onTap;
  final bool inCart;

  const TopicalCareProductCard({
    super.key,
    required this.product,
    required this.onAdd,
    this.onTap,
    this.inCart = false,
  });

  @override
  State<TopicalCareProductCard> createState() => _TopicalCareProductCardState();
}

class _TopicalCareProductCardState extends State<TopicalCareProductCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _tagBg(String tag) {
    switch (tag) {
      case 'Gel':
        return const Color(0xFFEAF7EA);
      default:
        return const Color(0xFFEFF4FF);
    }
  }

  Color _tagText(String tag) {
    switch (tag) {
      case 'Gel':
        return const Color(0xFF2E8B57);
      default:
        return const Color(0xFF4E7CC2);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            color: context.cardColor,                          
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: context.borderColor),   
            boxShadow: context.isDark                         
                ? null
                : const [
                    BoxShadow(
                      color: Color(0x0A000000),
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Hero(
                tag: 'topical_${widget.product.id}',
                child: ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(14)),
                  child: Image.asset(
                    widget.product.image,
                    height: 292,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 292,
                      color: context.borderColor,
                      child: const Center(
                        child: Icon(Icons.image_not_supported,
                            size: 40, color: Colors.grey),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(
                            color: _tagBg(widget.product.tag),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            widget.product.tag,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: _tagText(widget.product.tag),
                            ),
                          ),
                        ),
                        const Spacer(),
                        const Icon(Icons.star,
                            color: Color(0xFFF5C242), size: 14),
                        const SizedBox(width: 4),
                        Text(
                          widget.product.rating,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFFB46B00),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.product.title,
                      style: TextStyle(
                        fontSize: 17,
                        height: 1.35,
                        fontWeight: FontWeight.w700,
                        color: context.textPrimary,            
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.product.subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: context.textSecondary,
                        fontWeight: FontWeight.w500,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          '${widget.product.price} EGP',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.primary,           
                          ),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: 90,
                          height: 34,
                          child: ElevatedButton(
                            onPressed: widget.onAdd,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primary,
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
                                   Icons.shopping_cart_outlined,
                                  size: 15,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'add'.tr,      
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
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
      ),
    );
  }
}