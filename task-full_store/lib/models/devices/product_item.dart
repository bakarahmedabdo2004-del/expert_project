import '../product_details/product_details.dart';

enum Category { all, devices, aids }

class ProductItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final Category category;
  final String image;
  final List<String>? tags;
  final List<ProductFeature>? features;
  final List<Map<String, String>>? specifications;
  final List<String>? safetyNotes;
  final String? suitabilityNote;

  const ProductItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.image,
    this.tags,
    this.features,
    this.specifications,
    this.safetyNotes,
    this.suitabilityNote,
  });
}