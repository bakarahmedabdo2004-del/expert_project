import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_links_edited/theme/theme_ext.dart';

class DeliveryOptionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;
  final Widget trailing;

  const DeliveryOptionTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    // استخدام ألوان الثيم الأساسية من Flutter و الـ Extension الخاص بك
    final primaryColor = Theme.of(context).primaryColor;
    final dividerColor = Theme.of(context).dividerColor;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: context.cardColor, // دعم الوضع الليلي
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? primaryColor : dividerColor.withValues(alpha: 0.5),
            width: isSelected ? 1.8 : 1,
          ),
          boxShadow: isSelected 
            ? [BoxShadow(color: primaryColor.withValues(alpha: 0.1), blurRadius: 8)] 
            : null,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title.tr, // دعم الترجمة في حال كان النص مفتاحاً (Key)
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: context.textPrimary, // دعم الوضع الليلي
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle.tr, // دعم الترجمة
                    style: TextStyle(
                      fontSize: 12,
                      color: context.textPrimary.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
            trailing,
            const SizedBox(width: 12),
            // الدائرة الخاصة بالاختيار (Custom Radio)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? primaryColor : dividerColor,
                  width: 2,
                ),
                color: isSelected ? primaryColor : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}