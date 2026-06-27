import 'package:flutter/material.dart';

class AppCategory {
  final IconData icon;
  final String label;
  final String description;
  final Color color;
  final Widget screen;
  final bool isPharmacy;

  const AppCategory({
    required this.icon,
    required this.label,
    required this.description,
    required this.color,
    required this.screen,
    this.isPharmacy = false,
  });
}
