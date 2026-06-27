import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../theme/theme_ext.dart';
import '../../../../theme/app_theme.dart';

class ProductSuitabilityCard extends StatelessWidget {
  final String note;

  const ProductSuitabilityCard({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.primaryLightColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(Icons.home_outlined, color: AppTheme.primary, size: 18),
            const SizedBox(width: 8),
            Text('home_use_suitability'.tr,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primary,
                    fontSize: 12)),
          ]),
          const SizedBox(height: 6),
          Text(note,
              style: TextStyle(
                  fontSize: 13, color: context.textSecondary, height: 1.5)),
        ],
      ),
    );
  }
}