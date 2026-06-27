import 'package:flutter/material.dart';

enum ProductCategory { pharmacy, devices, bodyCare, topicalCare, perfumes, prosthetics }

enum PrescriptionStatus { notRequired, pending, approved, rejected }

class CartProduct {
  final String id;
  final String name;
  final String subtitle;
  final double price;
  final ProductCategory category;
  final bool requiresPrescription;
  final String imagePlaceholder;
  final Color imageColor;
  final String? imageAsset; // ← جديد

  const CartProduct({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.category,
    this.requiresPrescription = false,
    this.imagePlaceholder = '?',
    this.imageColor = const Color(0xFFE0E0E0),
    this.imageAsset, // ← جديد
  });
}

class CartItem {
  final CartProduct product;
  int quantity;
  PrescriptionStatus prescriptionStatus;
  String? prescriptionPath;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.prescriptionStatus = PrescriptionStatus.notRequired,
    this.prescriptionPath,
  });
}