// import 'package:flutter/material.dart';

// // --- Main Application Widget ---
// void main() {
//   runApp(const SubscriptionApp());
// }

// class SubscriptionApp extends StatelessWidget {
//   const SubscriptionApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Set the app to support Arabic for the displayed text
//     return MaterialApp(
//       title: 'Subscription Plans',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         fontFamily: 'Cairo', // Assuming an Arabic-friendly font is in assets
//       ),
//       // Force Right-to-Left direction for Arabic
//       home: const Directionality(
//         textDirection: TextDirection.rtl,
//         child: SubscriptionScreen(),
//       ),
//     );
//   }
// }

// // --- Subscription Screen Widget ---
// class SubscriptionScreen extends StatelessWidget {
//   const SubscriptionScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
       
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: <Widget>[
//             // --- Header Section ---
//             Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   // Logo/Title (Approximation)
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Icon(Icons.star, color: Color(0xFF007BFF)),
//                       const SizedBox(width: 8),
//                       Text(
//                         'EXPERT',
//                         style: TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black,
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       const Icon(
//                         Icons.medical_services,
//                         color: Color(0xFF007BFF),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 15),
//                   Text(
//                     'طور تجربتك الصحية مع باقاتنا المميزة',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 5),
//                   Text(
//                     'اختر الباقة التي تناسب احتياجاتك للحصول على افضل رعاية صحية',
//                     style: TextStyle(fontSize: 14, color: Colors.grey[600]),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),

//             // --- Subscription Cards ---
//             // Free Plan Card
//             const PackageCard(
//               title: 'مجاني',
//               price: '0 جنيه شهريًا',
//               buttonText: 'إضافة للحقيبة',
//               features: [
//                 'حجز مواعيد محدود',
//                 'البحث عن اطباء',
//                 'خصومات على الاستشارات',
//                 'استشارات فيديو فورية',
//               ],
//               borderColor: Colors.grey,
//               buttonColor: Colors.blueGrey,
//               isFeatured: false,
//             ),

//             // Silver Plan Card
//             const PackageCard(
//               title: 'Silver',
//               price: '49 جنيه شهريًا',
//               buttonText: 'اختر الباقة',
//               features: [
//                 'حجز مواعيد غير محدود',
//                 'خصومات على الاستشارات الطبية',
//                 'تقييمات الأطباء',
//                 'استشارات فيديو فورية',
//               ],
//               borderColor: Color(0xFF007BFF), // A prominent blue
//               buttonColor: Color(0xFF007BFF),
//               isFeatured: false,
//             ),

//             // Gold Plan Card (Featured)
//             const PackageCard(
//               title: 'Gold',
//               price: '99 جنيه شهريًا',
//               buttonText: 'إضافة الباقة',
//               features: [
//                 'جميع مزايا الباقة الفضية',
//                 'أولوية في الحجز',
//                 'استشارات فيديو فورية',
//                 'خصومات حصرية',
//               ],
//               borderColor: Color(0xFFFCCF00), // Gold/Yellow color
//               buttonColor: Color(0xFFFCCF00),
//               isFeatured: true,
//             ),

//             const SizedBox(height: 100), // Space for the floating button
//           ],
//         ),
//       ),
//       // --- Floating Persistent Button ---
//       bottomSheet: Container(
//         padding: const EdgeInsets.all(16.0),
//         color: Colors.white,
//         child: SizedBox(
//           width: double.infinity,
//           height: 50,
//           child: ElevatedButton(
//             onPressed: () {
//               // Handle subscription action
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF007BFF),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               elevation: 0,
//             ),
//             child: const Text(
//               'submit',
//               style: TextStyle(
//                 fontSize: 18,
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // --- Custom Package Card Widget ---
// class PackageCard extends StatelessWidget {
//   final String title;
//   final String price;
//   final String buttonText;
//   final List<String> features;
//   final Color borderColor;
//   final Color buttonColor;
//   final bool isFeatured;

//   const PackageCard({
//     required this.title,
//     required this.price,
//     required this.buttonText,
//     required this.features,
//     required this.borderColor,
//     required this.buttonColor,
//     this.isFeatured = false,
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
//       child: Container(
//         decoration: BoxDecoration(
//           color: isFeatured
//               ? Color(0xFFFFFBE8)
//               : Colors.white, // Light yellow background for Gold
//           borderRadius: BorderRadius.circular(15),
//           border: Border.all(
//             color: isFeatured
//                 ? borderColor.withValues(alpha: 0.5)
//                 : Colors.grey.shade300,
//             width: 1.5,
//           ),
//           boxShadow: [
//             if (isFeatured) // Subtle shadow for the featured card
//               BoxShadow(
//                 blurRadius: 10,
//                 offset: const Offset(0, 4),
//               ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             // --- Title and Price Section ---
//             Container(
//               padding: const EdgeInsets.symmetric(
//                 vertical: 15.0,
//                 horizontal: 20.0,
//               ),
//               decoration: BoxDecoration(
//                 color: isFeatured ? borderColor : Colors.transparent,
//                 borderRadius: isFeatured
//                     ? const BorderRadius.only(
//                         topLeft: Radius.circular(14),
//                         topRight: Radius.circular(14),
//                       )
//                     : BorderRadius.zero,
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: isFeatured ? Colors.black : Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   Text(
//                     price,
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: isFeatured ? Colors.black : Colors.black,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // --- Button and Features Section ---
//             Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   SizedBox(
//                     width: 180, // Approximate width for the button
//                     child: ElevatedButton(
//                       onPressed: () {
//                         // Handle select package action
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: buttonColor.withValues(alpha: .1),
//                         elevation: 0,
//                         padding: const EdgeInsets.symmetric(vertical: 10),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           side: BorderSide(color: buttonColor, width: 1.5),
//                         ),
//                       ),
//                       child: Text(
//                         buttonText,
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: buttonColor,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   // Features List
//                   ...features.map(
//                     (feature) =>
//                         FeatureListItem(text: feature, iconColor: borderColor),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // --- Custom Feature List Item Widget ---
// class FeatureListItem extends StatelessWidget {
//   final String text;
//   final Color iconColor;

//   const FeatureListItem({
//     required this.text,
//     required this.iconColor,
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 10.0),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: <Widget>[
//           // Checkmark Icon
//           Icon(Icons.check_circle, color: iconColor, size: 20.0),
//           const SizedBox(width: 10),
//           // Feature Text
//           Expanded(
//             child: Text(
//               text,
//               style: const TextStyle(fontSize: 15, color: Colors.black87),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
