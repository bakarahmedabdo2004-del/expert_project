// Shared data models and product data used across the app.
enum ProductCategory { all, prosthetics, orthotics, walkingAids }

enum ProstheticSubCategory { all, upperLimb, lowerLimb, pediatric }

class ProductItem {
  final String name;
  final String description;
  final String imageUrl;
  final bool requiresConsultation;
  final double? price;
  final bool hasBookButton;
  final ProductCategory category;
  final ProstheticSubCategory? subCategory;
  final String? tag;

  const ProductItem({
    required this.name,
    required this.description,
    required this.imageUrl,
    this.requiresConsultation = false,
    this.price,
    this.hasBookButton = false,
    this.category = ProductCategory.all,
    this.subCategory,
    this.tag,
  });
}

