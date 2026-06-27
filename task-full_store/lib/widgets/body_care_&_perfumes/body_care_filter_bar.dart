import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BodyCareFilterBar extends StatelessWidget {
  const BodyCareFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _FilterBox(
            title: 'filter'.tr, 
            icon: Icons.tune,
            isPrimary: true, 
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _FilterBox(
            title: 'price'.tr,
            icon: Icons.keyboard_arrow_down,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _FilterBox(
            title: 'skin_type'.tr, // نص ديناميكي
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
  final bool isPrimary; // بدلاً من isBlue

  const _FilterBox({
    required this.title,
    required this.icon,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // تحديد الألوان بناءً على حالة الزر والثيم الحالي
    final bgColor = isPrimary 
        ? theme.colorScheme.primaryContainer // لون خلفية الزر النشط (فاتح عادة)
        : theme.colorScheme.surface;         // لون خلفية الزر العادي
        
    final borderColor = isPrimary 
        ? theme.colorScheme.primary.withValues(alpha: 0.3) 
        : theme.dividerColor;
        
    final contentColor = isPrimary 
        ? theme.colorScheme.primary 
        : theme.unselectedWidgetColor;

    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 16,
            color: contentColor,
          ),
          const SizedBox(width: 4),
          Text(
            title,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: contentColor,
            ),
          ),
        ],
      ),
    );
  }
}