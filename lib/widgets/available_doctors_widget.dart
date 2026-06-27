import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:login/view/doctor_list_screen.dart';

import 'doctor_list_item.dart';
import 'package:flutter/material.dart';

class AvailableDoctorsWidget extends StatelessWidget {
  const AvailableDoctorsWidget({super.key});

  final List<Map<String, dynamic>> doctors = const [
    {
      'name': 'د/ محمد احمد',
      'specialty': 'استشاري طباطب',
      'availability': 'متاح من 10ص : 10م',
      'rating': 4.0,
      'imagePath': 'assets/img/undefined.jpeg', 
    },
    {
      'name': 'د/ منى احمد',
      'specialty': 'استشاري عظام',
      'availability': 'متاح من 10ص : 10م',
      'rating': 3.5,
      'imagePath': 'assets/img/undefined (1).jpeg', 
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: 15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              textDirection: TextDirection.rtl,
              children: <Widget>[
                const Text (
                  'الأطباء المتاحين',
                  style: TextStyle(
                    fontWeight: FontWeight.w900, 
                    fontSize: 18,
                    color: Color(0xFF2C3E50),
                  ),
                  textDirection: TextDirection.rtl,
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(() => const DoctorListScreen());
                  },
                  child: Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      const Text(
                        'عرض الكل',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                        textDirection: TextDirection.rtl,
                      ),
                      const SizedBox(width: 6),
                      Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.blue.shade600),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ...doctors.map((doctor) {
            return DoctorListItem(
              doctorName: doctor['name'] as String,
              specialty: doctor['specialty'] as String,
              availability: doctor['availability'] as String,
              rating: doctor['rating'] as double,
            );
          }),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(width: 24, height: 6, decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(3))),
              const SizedBox(width: 6),
              Container(width: 8, height: 6, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(3))),
              const SizedBox(width:6),
              Container(width: 8, height: 6, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(3))),
            ],
          ),
        ],
      ),
    );
  }
}