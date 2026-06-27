import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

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
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: Color(0xFF8CE1F5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.shield_outlined,
                  size: 40,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              
              // Title
              const Text(
                'سياسه الخصوصيه',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              
              // Subtitle
              const Text(
                'اخر تحديث : 25 اكتوبر 2024',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 24),
              
              // Content Boxes
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildPrivacyCard(
                      'مقدمه',
                      'مقدمه موجزه تشرح الغرض من سياسه الخصوصيه.نحن ملتزمون بحمايه خصوصيتك وامان معلوماتك الشخصيه والطبيه.توضح هذه السياسه كيفيه جمعنا واستخدامنا وحمايتنا لبياناتك.',
                    ),
                    const SizedBox(height: 12),
                    _buildPrivacyCard(
                      'جمع البيانات',
                      'تفاصيل حول انواع المعلومات الشخصيه والطبيه التى يجمعها التطبيق.قد يشمل ذلك اسمك,تاريخ ميلادك,ومعلومات الاتصال والتاريخ الطبى.ونتائج الفحوصات.والبيانات الاجهزه الصحيه.',
                    ),
                    const SizedBox(height: 12),
                    _buildPrivacyCard(
                      'امن المعلومات',
                      'نحن نطبق تدابير امنيه تقنيه واداريه متقدمه.بما فى ذلك التشفير والتحكم فى الوصول.لحمايه بياناتك من الوصول غير المصرح به او الكشف او التغيير او الاتلاف.',
                    ),
                    const SizedBox(height: 12),
                    _buildPrivacyCard(
                      'حقوق المستخدم',
                      'لك الحق فى الوصول الى معلوماتك الشخصيه. وطلب تصحيحها او حذفها.يمكنك ايضا تقييد معالجه بياناتك او الاعتراض عليها وفقا للقوانين المعمول بها.',
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Button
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
                    'اوافق',
                    style: TextStyle(
                      color: Colors.black,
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

  Widget _buildPrivacyCard(String title, String content) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            content,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
