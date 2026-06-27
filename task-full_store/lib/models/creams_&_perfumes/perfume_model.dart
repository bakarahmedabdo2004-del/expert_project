import '../product_details/product_details.dart';

class PerfumeModel {
  final String brand;
  final String name;
  final double rating;
  final double price;
  final String imageUrl;
  final List<String>? tags;
  final List<ProductFeature>? features;
  final List<Map<String, String>>? specifications;
  final List<String>? safetyNotes;
  final String? suitabilityNote;

  const PerfumeModel({
    required this.brand,
    required this.name,
    required this.rating,
    required this.price,
    required this.imageUrl,
    this.tags,
    this.features,
    this.specifications,
    this.safetyNotes,
    this.suitabilityNote,
  });
}