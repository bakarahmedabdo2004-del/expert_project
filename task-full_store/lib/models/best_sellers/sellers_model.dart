import 'package:flutter/material.dart';
import '../../models/cart/cart_product.dart';
// ─── Best Seller Item Model ───────────────────────────────────────────────────

class BestSellerItem {
  final String id;
  final String name;
  final String category;
  final double price;
  final double rating;
  final int reviewCount;
  final int soldCount;
  final String? imageAsset;
  final Color imageColor;
  final String imagePlaceholder;
  final List<String> tags;

  const BestSellerItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.soldCount,
    required this.imageColor,
    required this.imagePlaceholder,
    this.imageAsset,
    this.tags = const [],
  });

  CartProduct toCartProduct() => CartProduct(
        id: id,
        name: name,
        subtitle: category,
        price: price,
        imageAsset: imageAsset,
        imageColor: imageColor,
        imagePlaceholder: imagePlaceholder,
        category: ProductCategory.pharmacy,
      );
}
