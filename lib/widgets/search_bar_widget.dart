import 'package:flutter/material.dart';
import 'package:login/view/doctor_list_screen.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),

      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const DoctorListScreen()),
          );
        },
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            textDirection: TextDirection.rtl,
            children: const [
              Icon(Icons.search, color: Colors.grey, size: 24),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'ابحث عن الطبيب أو التخصص...',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                  textDirection: TextDirection.rtl,
                ),
              ),
              Icon(Icons.tune, color: Colors.blue, size: 24),
            ],
          ),
        ),
      ),
    );
  }
}
