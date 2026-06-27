import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/product_details/product_details.dart';
import '../../../../theme/theme_ext.dart';
import '../../../../theme/app_theme.dart';

class ProductFeaturesCard extends StatelessWidget {
  final List<ProductFeature> features;

  const ProductFeaturesCard({super.key, required this.features});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.borderColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: features
            .map((f) => Column(
                  children: [
                    Icon(f.icon, color: AppTheme.primary, size: 22),
                    const SizedBox(height: 6),
                    Text(f.value,
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: context.textPrimary)),
                    Text(f.label.tr,
                        style: TextStyle(
                            fontSize: 11, color: context.textSecondary)),
                  ],
                ))
            .toList(),
      ),
    );
  }
}