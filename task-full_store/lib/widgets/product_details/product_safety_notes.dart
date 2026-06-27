import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../theme/theme_ext.dart';

class ProductSafetyNotes extends StatelessWidget {
  final List<String> notes;

  const ProductSafetyNotes({super.key, required this.notes});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          const Icon(Icons.info_outline, color: Colors.orange, size: 16),
          const SizedBox(width: 6),
          Text('safety_notes'.tr,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: context.textSecondary,
                  letterSpacing: 0.8,
                  fontSize: 12)),
        ]),
        const SizedBox(height: 8),
        ...notes.map((note) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('• ',
                      style: TextStyle(color: context.textSecondary)),
                  Expanded(
                    child: Text(note,
                        style: TextStyle(
                            fontSize: 13,
                            color: context.textSecondary,
                            height: 1.5)),
                  ),
                ],
              ),
            )),
      ],
    );
  }
}