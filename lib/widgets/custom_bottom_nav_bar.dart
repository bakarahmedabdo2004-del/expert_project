import 'dart:ui';
import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      {'icon': Icons.storefront_rounded, 'label': 'المتجر'},
      {'icon': Icons.chat_rounded, 'label': 'شات'},
      {'icon': Icons.home_rounded, 'label': 'الرئيسية'},
      {'icon': Icons.notifications_rounded, 'label': 'الإشعارات'},
      {'icon': Icons.settings_rounded, 'label': 'الإعدادات'},
    ];

    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.7),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withOpacity(0.5), width: 1.5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              textDirection: TextDirection.rtl,
              children: List.generate(items.length, (index) {
                final isSelected = currentIndex == index;
                final isCenter = index == 2; // Home button

                return GestureDetector(
                  onTap: () => onTap(index),
                  behavior: HitTestBehavior.opaque,
                  child: isCenter
                      ? _buildCenterButton(isSelected, items[index])
                      : _buildRegularButton(isSelected, items[index]),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCenterButton(bool isSelected, Map<String, Object> item) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutQuint,
      padding: EdgeInsets.all(isSelected ? 16 : 14),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: isSelected 
              ? [Colors.blue.shade600, Colors.blue.shade400]
              : [Colors.blue.shade400, Colors.blue.shade300],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.4),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Icon(
        item['icon'] as IconData,
        color: Colors.white,
        size: 28,
      ),
    );
  }

  Widget _buildRegularButton(bool isSelected, Map<String, Object> item) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutQuint,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white.withOpacity(0.8) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isSelected ? [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ] : [],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: EdgeInsets.only(bottom: isSelected ? 4 : 0),
            child: Icon(
              item['icon'] as IconData,
              color: isSelected ? Colors.blue.shade700 : Colors.grey.shade500,
              size: isSelected ? 26 : 24,
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutQuint,
            child: isSelected
                ? Text(
                    item['label'] as String,
                    style: TextStyle(
                      color: Colors.blue.shade700,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}