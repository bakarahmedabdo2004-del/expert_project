import '../product_details/product_details.dart';

class BodyCareProductModel {
  final String id;
  final String title;
  final String image;
  final String tag;
  final String price;
  final String rating;
  final String reviews;
  final List<String>? tags;
  final List<ProductFeature>? features;
  final List<Map<String, String>>? specifications;
  final List<String>? safetyNotes;
  final String? suitabilityNote;

  const BodyCareProductModel({
    required this.id,
    required this.title,
    required this.image,
    required this.tag,
    required this.price,
    required this.rating,
    required this.reviews,
    this.tags,
    this.features,
    this.specifications,
    this.safetyNotes,
    this.suitabilityNote,
  });
}