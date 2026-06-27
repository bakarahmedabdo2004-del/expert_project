import 'package:flutter/material.dart';

import '../widgets/custom_bottom_nav_bar.dart';
import '../widgets/search_and_filter_bar.dart';
import '../widgets/doctor_list_item.dart';

class DoctorListScreen extends StatelessWidget {
  const DoctorListScreen({super.key});

 

 
  final List<Map<String, dynamic>> searchResults = const [
    {
      'name': 'نورهان محمد عمر',
      'specialty': 'اخصائي جراحة و طب الأسنان',
      'availability': 'متاح من 10ص : 12م',
      'rating': 4.5,
      'imagePath': 'assets/img/norhan.png', 
    },
    {
      'name': 'ابراهيم توفيق',
      'specialty': 'صيدلة',
      'availability': 'متاح من 12ص : 4م',
      'rating': 4.0,
      'imagePath': 'assets/img/ibrahim.jpg', 
    },
    {
      'name': 'مريم السيد',
      'specialty': 'اخصائي جراحة',
      'availability': 'متاح من 10ص : 12م',
      'rating': 5.0,
      'imagePath': 'assets/img/marim.png', 
    },
    {
      'name': 'محمود البحراوي',
      'specialty': 'علاج طبيعي',
      'availability': 'متاح من 10ص : 12م',
      'rating': 4.5,
      'imagePath': 'assets/img/mahmoud.png', 
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text(
            'التخصص',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
          foregroundColor: Colors.black,
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: () {

                  Navigator.pop(context); 
                },
              ),
            ),
          ],


       
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SearchAndFilterBar(),

              const SizedBox(height: 20),
              
              const Text(
                'نتيجه البحث',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 15),

           
              ...searchResults.map((doctor) {
                return DoctorListItem(
                  doctorName: doctor['name'] as String,
                  specialty: doctor['specialty'] as String,
                  availability: doctor['availability'] as String,
                  rating: doctor['rating'] as double,
                  imagePath: doctor['imagePath'] as String,
                );
              }),
            ],
          ),
        ),
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: 0, 
          onTap: (index) {
            
          },
        ),
      ),
    );
  }
}