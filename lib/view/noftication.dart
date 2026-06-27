import 'package:flutter/material.dart';


void main() {
  runApp(const MaterialApp(
    home: FullDoctorScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

// The Widget
class FullDoctorScreen extends StatefulWidget {
  const FullDoctorScreen({super.key});

  @override
  State<FullDoctorScreen> createState() => _FullDoctorScreenState();
}

class _FullDoctorScreenState extends State<FullDoctorScreen> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ---------- TOP BAR ----------
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(padding: const EdgeInsets.only(top: 18.0),
              child:Image.asset(
              'assets/img/logo.png',
              height: 120,
            ),
            ),
            
            // const Icon(Icons.arrow_circle_right_outlined, color: Colors.blue, size: 40,),
          ],
        ),
    ),

      // ---------- BODY (Doctor List) ----------
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 100),
        child: Column(
          children: const [
            DoctorCard(
              imagePath: 'assets/img/marim.png',
              name: 'Mariam Elsayd',
              specialty: 'Surgeon',
              time: '10:20 AM - 12:30 PM',
              icon: Icons.check_circle,
            ),
            DoctorCard(
              imagePath: 'assets/img/ibrahim.jpg',
              name: 'Ibrahim Tawfiq',
              specialty: 'Pharmacy',
              time: '12:30 AM - 4:30 PM',
              icon: Icons.email,
            ),
            DoctorCard(
              imagePath: 'assets/img/ibrahim.jpg',
              name: 'Ibrahim Tawfiq',
              specialty: 'Pharmacy',
              time: '12:30 AM - 4:30 PM',
              icon: Icons.check_circle,
            ),
            DoctorCard(
              imagePath: 'assets/img/marim.png',
              name: 'Mariam Elsayd',
              specialty: 'Surgeon',
              time: '10:20 AM - 12:30 PM',
              icon: Icons.email,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------- DOCTOR CARD WIDGET ----------
class DoctorCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final String specialty;
  final String time;
  final IconData icon;

  const DoctorCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.specialty,
    required this.time,
    required this.icon,
  });

/* Style of Doctors Lists */
  @override
  Widget build(BuildContext context) {
    // Styles of every card
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                ClipRRect(// image style
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    imagePath,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(// Text Styles
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        specialty,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        time,
                        style: TextStyle(
                          color: Colors.lightBlue.withValues(alpha: 0.7),
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(// Icon Styles
            decoration: const BoxDecoration(
              color: Colors.lightBlue,
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(6),
            child: Icon(
              icon,
              color: Colors.white,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}