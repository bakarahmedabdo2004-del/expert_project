import 'package:flutter/material.dart';
import '../../../theme/theme_ext.dart';
import '../../../theme/app_theme.dart';
import 'package:get/get.dart';

class TopicalCareFilterBar extends StatelessWidget {
  const TopicalCareFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _FilterBox(
            title: 'sort_by'.tr,
            icon: Icons.tune,
            isBlue: true,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _FilterBox(
            title: 'skin_care'.tr,
            icon: Icons.keyboard_arrow_down,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _FilterBox(
            title: 'sensory'.tr,
            icon: Icons.keyboard_arrow_down,
          ),
        ),
      ],
    );
  }
}

class _FilterBox extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isBlue;

  const _FilterBox({
    required this.title,
    required this.icon,
    this.isBlue = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: isBlue
            ? context.primaryLightColor          
            : context.cardColor,                 
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isBlue
              ? AppTheme.primary.withValues(alpha: 0.3)   
              : context.borderColor,                       
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 16,
            color: isBlue ? AppTheme.primary : context.textSecondary,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isBlue ? AppTheme.primary : context.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}