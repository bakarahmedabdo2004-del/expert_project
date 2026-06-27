import 'package:flutter/material.dart';
import '../cart/cart_product.dart';

class ProductFeature {
  final IconData icon;
  final String label;
  final String value;

  const ProductFeature({
    required this.icon,
    required this.label,
    required this.value,
  });
}

class ProductDetails {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? rating;
  final String? reviews;
  final String? imageAsset;
  final String? imagePlaceholder;
  final Color? placeholderColor;
  final String? tag;
  final String? brand;
  final bool requiresPrescription;
  final CartProduct cartProduct;
  final List<Map<String, String>>? specifications;
  final List<String>? safetyNotes;
  final String? suitabilityNote;
  final List<ProductFeature>? features;
  final List<String>? tags;

  const ProductDetails({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.cartProduct,
    this.rating,
    this.reviews,
    this.imageAsset,
    this.imagePlaceholder,
    this.placeholderColor,
    this.tag,
    this.brand,
    this.requiresPrescription = false,
    this.specifications,
    this.safetyNotes,
    this.suitabilityNote,
    this.features,
    this.tags,
  });
}