import 'package:flutter/material.dart';
import '../product_details/product_details.dart';

enum MedicineCategory { all, otc, prescription, painRelief, vitamins }
enum PrescriptionStatus { notRequired, pending, approved, rejected }

class Medicine {
  final String id;
  final String name;
  final String subtitle;
  final String tag;
  final double price;
  final bool requiresPrescription;
  final String imagePlaceholder;
  final Color imageColor;
  final String? image;
  final List<String>? tags;
  final List<ProductFeature>? features;
  final List<Map<String, String>>? specifications;
  final List<String>? safetyNotes;
  final String? suitabilityNote;

  const Medicine({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.tag,
    required this.price,
    required this.requiresPrescription,
    required this.imagePlaceholder,
    required this.imageColor,
    this.image,
    this.tags,
    this.features,
    this.specifications,
    this.safetyNotes,
    this.suitabilityNote,
  });
}

class CartItem {
  final Medicine medicine;
  int quantity;
  PrescriptionStatus prescriptionStatus;
  String? prescriptionPath;

  CartItem({
    required this.medicine,
    this.quantity = 1,
    this.prescriptionStatus = PrescriptionStatus.notRequired,
    this.prescriptionPath,
  });
}