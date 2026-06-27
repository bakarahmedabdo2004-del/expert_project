import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../theme/theme_ext.dart';

class ProductSpecifications extends StatelessWidget {
  final List<Map<String, String>> specifications;

  const ProductSpecifications({super.key, required this.specifications});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('technical_specifications'.tr,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: context.textSecondary,
                letterSpacing: 0.8,
                fontSize: 12)),
        const SizedBox(height: 10),
        ...specifications.map((spec) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(spec['label'] ?? '',
                      style: TextStyle(
                          fontSize: 13, color: context.textSecondary)),
                  Text(spec['value'] ?? '',
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: context.textPrimary)),
                ],
              ),
            )),
      ],
    );
  }
}