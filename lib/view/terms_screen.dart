import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Icon
              Icon(
                Icons.assignment_outlined,
                size: 80,
                color: Colors.cyan.shade300,
              ),
              const SizedBox(height: 16),
              
              // Title
              const Text(
                'شروط و الاحكام',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              
              // Subtitle
              const Text(
                'باستخدام خدماتنا,فانك توافق على الالتزام بهذه الشروط والاحكام يرجى قراءتها بعنايه',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 24),
              
              // Content Box
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF2F4F7),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    children: [
                      _buildTermItem(
                        '1- اتفاقيه المستخدم',
                        'مرحبا بك ف تطبيقنا.هذه الشروط تحكم استخدامك لتطبيقنا وخدمات المقدمه من خلاله.الوصول الى التطبيق او استخدامه فانك توافق على الالتزام بهذه الشروط.اذا كنت لاتوافق على هذه الشروط,فلا يجوز لك استخدام التطبيق.',
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.0),
                        child: Divider(color: Colors.black12, thickness: 1),
                      ),
                      _buildTermItem(
                        '2- سياسه الخصوصيه',
                        'نحن نهتم بخصوصيتك.توضح سياسه الخصوصيه الخاصه بنا كيفيه جمعنا واستخدامنا وحمايتنا لمعلوماتك الشخصيه. باستخدام خدماتنا,فانك توافق على جمع واستخدام المعلومات وفقا لهذه السياسه.',
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.0),
                        child: Divider(color: Colors.black12, thickness: 1),
                      ),
                      _buildTermItem(
                        '3- مسؤوليات المستخدم',
                        'انت مسؤول عن الحفاظ على سريه حسابك وكلمه المرور وتقييد الوصول الى جهازك.انت توافق على قبول المسؤوليه عن جميع الانشطه التى تحدث تحت حسابك او كلمه المرور الخاصه بك.يجب ان تكون المعلومات التى تقدمها دقيقه وكامله.',
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.0),
                        child: Divider(color: Colors.black12, thickness: 1),
                      ),
                      _buildTermItem(
                        '4- اخلاء المسؤوليه الطبيه',
                        'المحتوى المقدم فى هذا التطبيق هو لاغراض اعلاميه فقط ولا يهدف الى ان يكون بديلا عن المشوره الطبيه المتخصصه او التشخيص او العلاج.اطلب دائما مشوره طبيبك او غيره من مقدمى الرعايه الصحيه المؤهلين بشان اى اسئله قد تكون لديك بخصوص حاله طبيه.',
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Buttons
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8CE1F5),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'اوافق واكمل',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    Get.back();
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.black12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'رفض',
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTermItem(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          content,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
