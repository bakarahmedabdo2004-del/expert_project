import 'package:flutter/material.dart';

class SearchResultItem extends StatelessWidget {
  final String doctorName;
  final String specialty;
  final String time;
  final String imagePath;

  const SearchResultItem({
    required this.doctorName,
    required this.specialty,
    required this.time,
    required this.imagePath,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        textDirection: TextDirection.rtl,
        children: <Widget>[
       
          const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFF00B9D5),
            child: Icon(Icons.add, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 15),

       
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Text(
                  doctorName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  textDirection: TextDirection.rtl,
                ),
                const SizedBox(height: 5),
                Text(
                  specialty,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                  textDirection: TextDirection.rtl,
                ),
                const SizedBox(height: 5),
                // مربع الوقت
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    time,
                    style: TextStyle(
                      color: Colors.blue.shade700,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 15),

       
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.grey[200],
              image: DecorationImage(
                image: AssetImage(imagePath), 
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}