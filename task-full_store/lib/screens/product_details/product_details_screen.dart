import 'package:flutter/material.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import 'package:get/get.dart';
import '../../models/product_details/product_details.dart';
import '../../widgets/product_details/details_exports.dart';
import '../wishlist/wishlist_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final ProductDetails product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.cardColor,
      appBar: AppBar(
        backgroundColor: context.cardColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'product_details'.tr,
          style: TextStyle(
            color: context.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.share_outlined, color: context.textPrimary),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.favorite_border, color: context.textPrimary),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => WishlistScreen()),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  // ─── Image ─────────────────────────────────────
                  Hero(
                    tag: widget.product.id,
                    child: Container(
                      height: 250,
                      width: double.infinity,
                      color: widget.product.placeholderColor ?? Colors.white,
                      child: widget.product.imageAsset != null
                          ? Image.asset(
                              widget.product.imageAsset!,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => _buildPlaceholder(),
                            )
                          : _buildPlaceholder(),
                    ),
                  ),

                  // ─── Content ────────────────────────────────────
                  FadeTransition(
                    opacity: _fadeAnim,
                    child: SlideTransition(
                      position: _slideAnim,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (widget.product.tags != null &&
                                widget.product.tags!.isNotEmpty) ...[
                              ProductTagsRow(tags: widget.product.tags!),
                              const SizedBox(height: 10),
                            ],

                            Text(
                              widget.product.name,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF101828),
                                height: 1.3,
                              ),
                            ),

                            const SizedBox(height: 8),

                            // Price + Rating
                            Row(
                              children: [
                                Text(
                                  '${widget.product.price.toStringAsFixed(0)} EGP',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF0077B6),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                if (widget.product.rating != null) ...[
                                  const Icon(
                                    Icons.star,
                                    color: Colors.orange,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    widget.product.reviews != null
                                        ? "${widget.product.rating} (${widget.product.reviews} ${'reviews'.tr})"
                                        : '${widget.product.rating}',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF667085),
                                    ),
                                  ),
                                ],
                              ],
                            ),

                            if (widget.product.features != null &&
                                widget.product.features!.isNotEmpty) ...[
                              const SizedBox(height: 20),
                              ProductFeaturesCard(
                                features: widget.product.features!,
                              ),
                            ],

                            const SizedBox(height: 20),
                            Text(
                              'device_purpose'.tr,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                                letterSpacing: 0.8,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              widget.product.description,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF667085),
                                height: 1.6,
                              ),
                            ),

                            if (widget.product.specifications != null &&
                                widget.product.specifications!.isNotEmpty) ...[
                              const SizedBox(height: 20),
                              ProductSpecifications(
                                specifications: widget.product.specifications!,
                              ),
                            ],

                            if (widget.product.suitabilityNote != null) ...[
                              const SizedBox(height: 20),
                              ProductSuitabilityCard(
                                note: widget.product.suitabilityNote!,
                              ),
                            ],

                            if (widget.product.safetyNotes != null &&
                                widget.product.safetyNotes!.isNotEmpty) ...[
                              const SizedBox(height: 20),
                              ProductSafetyNotes(
                                notes: widget.product.safetyNotes!,
                              ),
                            ],

                            if (widget.product.requiresPrescription) ...[
                              const SizedBox(height: 16),
                              const ProductPrescriptionWarning(),
                            ],

                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ─── Bottom Bar ─────────────────────────────────────
            ProductBottomBar(product: widget.product),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Center(
      child: widget.product.imagePlaceholder != null
          ? Text(
              widget.product.imagePlaceholder!,
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.white54,
              ),
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.image_not_supported,
                  size: 60,
                  color: Colors.grey,
                ),
                const SizedBox(height: 8),
                Text(
                  'no_image_available'.tr,
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
    );
  }
}
