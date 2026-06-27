import '../widgets/info_card.dart';
import 'package:flutter/material.dart';
import '../widgets/contact_text_field.dart';

// import 'package:flutter/material.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('تواصل معنا', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
        leading: const Icon(Icons.arrow_back_ios, color: Colors.black),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              
              Image.network('images/WhatsApp Image 2026-03-01 at 2.08.49 PM.jpeg', height: 100), 
              const Text('نحن هنا للمساعدة', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Text('ارسل لنا استفساراتك وسنرد عليك في اقرب وقت', textAlign: TextAlign.center),
              const SizedBox(height: 30),

              // النموذج (Form)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: Column(
                  children: [
                    const ContactTextField(label: 'الاسم', hint: 'ادخل اسمك الكامل'),
                    const ContactTextField(label: 'البريد الالكتروني', hint: 'example@gmail.com'),
                    const ContactTextField(label: 'رسالتك', hint: 'اكتب رسالتك هنا...', maxLines: 4),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF679AB1),
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      ),
                      child: const Text('ارسال', style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // معلومات التواصل
              const InfoCard(title: 'العنوان', subtitle: 'حي العليا، الرياض، المملكة العربية السعودية', icon: Icons.location_on_outlined),
              const InfoCard(title: 'الهاتف', subtitle: '+966123456789', icon: Icons.phone_in_talk_outlined),
            ],
          ),
        ),
      ),
    );
  }
}