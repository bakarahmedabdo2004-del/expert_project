import 'package:flutter/material.dart';

class CustomCardContainer extends StatelessWidget {
  final Widget child;
  final String? title;

  const CustomCardContainer({required this.child, this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0, right: 8.0),
            child: Text(title!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
            ],
          ),
          child: child,
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}