import 'package:get/get_core/src/get_main.dart';

import 'specialist_card.dart'; 
import 'package:flutter/material.dart';

class SpecialistsListWidget extends StatelessWidget {
  const SpecialistsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      
      child: Directionality(
       
        textDirection: TextDirection.rtl,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          children: const [
           
            SpecialistCard(
              doctorName: 'محمد احمد ',
              specialty: 'اخصائي جراحه و طب الأسنان',
              backgroundColor: Color(0xFF56B4E9),
              imagePath: 'assets/img/undefined (3).jpeg', 

             
            ),
            SpecialistCard(
              doctorName: 'فاطمه الزهراء ',
              specialty: 'اخصائي طب الاطفال',
              backgroundColor: Color(0xFF3B9FD0),
              imagePath: 'assets/img/undefined.jpeg', 
            ),
            SpecialistCard(
              doctorName: 'صلاح احمد ',
              specialty: 'اخصائي جراحه و طب ',
              backgroundColor: Color(0xFF2879B5),
              imagePath: 'assets/img/undefined (2).jpeg', 
            ),
            SpecialistCard(
              doctorName: 'محمد سمير',
              specialty: 'اخصائي علاج طبيعي',
              backgroundColor: Color(0xFF56B4E9),
              imagePath: 'assets/img/undefined (1).jpeg', 
            ),
          ],
        ),
      ),
    );
  }
}