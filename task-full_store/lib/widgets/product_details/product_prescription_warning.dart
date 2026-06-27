import 'package:flutter/material.dart';

class ProductPrescriptionWarning extends StatelessWidget {
  const ProductPrescriptionWarning({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFFFCC02)),
      ),
      child: const Row(
        children: [
          Icon(Icons.medical_services_outlined,
              color: Color(0xFFF57C00), size: 20),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'This product requires a valid prescription from a licensed doctor.',
              style: TextStyle(
                  fontSize: 12, color: Color(0xFFF57C00), height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
