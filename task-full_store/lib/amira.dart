/*import 'package:flutter/material.dart';
import 'screens/body_care_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BodyCareScreen(),
    );
  }
}
import 'package:flutter/material.dart';
import 'screens/topical_care_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TopicalCareScreen(),
    );
  }
}*/
import 'package:flutter/material.dart';
import 'screens/body_care_&_perfumes/perfume_list_screen.dart';
void main() {
  runApp(const PerfumeApp());
}

class PerfumeApp extends StatelessWidget {
  const PerfumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: PerfumeListScreen(),
      ),
    );
  }
}