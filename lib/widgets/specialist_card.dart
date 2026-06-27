import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:login/view/doctor_profile_screen.dart';

class SpecialistCard extends StatelessWidget {
  final String doctorName;
  final String specialty;
  final Color backgroundColor;
  final String imagePath;

  const SpecialistCard({
    required this.doctorName,
    required this.specialty,
    required this.backgroundColor,
    required this.imagePath,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(() => DoctorProfileScreen(
          doctorName: doctorName,
          specialty: specialty,
          imagePath: imagePath,
          rating: 4.5, // Default rating since specialist card doesn't have it
          availability: 'متاح', // Default availability
        ));
      },
      child: Container(
        width: 130,
      margin: const EdgeInsets.only(left: 12, bottom: 15, top: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: backgroundColor.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage(imagePath), 
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              doctorName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w800, 
                fontSize: 13,
                color: Color(0xFF2C3E50),
              ),
              textDirection: TextDirection.rtl,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                
                color: backgroundColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                specialty,
                textAlign: TextAlign.center,
                style: TextStyle(
                  // ignore: deprecated_member_use
                  color: backgroundColor.withValues(alpha: 0.8), 
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                textDirection: TextDirection.rtl,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}