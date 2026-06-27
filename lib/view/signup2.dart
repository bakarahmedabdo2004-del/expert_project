import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:login/view/home_screen.dart';
import 'package:login/view/login.dart'; 
import 'package:login/core/signup_controller.dart';
import 'package:login/view/otp_verifiction.dart'; 
class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpController());

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(), 
        child: Column(
          children: [
            
            _buildExpertHeader(),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Transform.translate(
                offset: const Offset(0, -40),   
                child: _buildFormCard(controller),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildExpertHeader() {
    return Container(
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFF004D73), Colors.blue.shade600],    
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(50),
          bottomRight: Radius.circular(50),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 140,
              
            ),
            const Text(
              "Expert",               style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            const Text(
              "مجمع المراكز الطبية التخصصية",
              style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w300),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormCard(SignUpController controller) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Form(
        key: controller.signUpFormKey, // ربط الفورم بالـ Key في الكنترولر
        child: Column(
          children: [
            // تبديل بين تسجيل ودخول  
            _buildAuthToggle(),
            const SizedBox(height: 30),
            
            // حقول الإدخال   
            _buildInputField(controller.nameController, "اسمك بالكامل", Icons.person_add_alt_1_rounded, (v) => v!.isEmpty ? "هذا الحقل مطلوب" : null),
            _buildInputField(controller.emailController, "البريد الإلكتروني الرسمي", Icons.email_outlined, (v) => GetUtils.isEmail(v!) ? null : "بريد غير صحيح"),
            _buildInputField(controller.passwordController, "كلمة المرور (6 أحرف على الأقل)", Icons.lock_outline_rounded, (v) => v!.length < 6 ? "قصيرة جداً" : null, isPass: true),
            _buildInputField(controller.phoneController, "رقم الجوال", Icons.phone_android_rounded, (v) => v!.isEmpty ? "مطلوب" : null, type: TextInputType.phone),
            _buildInputField(controller.nationalIdController, "الرقم القومي / الهوية (14 رقم)", Icons.assignment_ind_outlined, (v) => v!.length != 14 ? "يجب أن يكون 14 رقم" : null, type: TextInputType.number),

            const SizedBox(height: 25),
            
            _buildSubmitButton(controller),
            
            const SizedBox(height: 25),
            const Text("أو المتابعة باستخدام", style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 15),
            
            // أزرار السوشيال
            _buildSocialButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(TextEditingController ctrl, String hint, IconData icon, String? Function(String?)? validator, {bool isPass = false, TextInputType type = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: ctrl,
        obscureText: isPass,
        keyboardType: type,
        validator: validator,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: const Color(0xFF004D73), size: 22),
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
          filled: true,
          fillColor: Colors.blue.withValues(alpha: 0.02),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Colors.grey.shade100)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xFF004D73), width: 1)),
          errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Colors.redAccent)),
          focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Colors.redAccent, width: 1)),
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }

  Widget _buildSubmitButton(SignUpController controller) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(colors: [const Color(0xFF004D73), Colors.blue.shade600]),
        boxShadow: [BoxShadow(color: Colors.blue.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        onPressed: () {
          if (controller.signUpFormKey.currentState?.validate() ?? false) {
             Get.to(() =>HomeScreen());
          }
        },
        child: const Text("إنشاء حسابي الآن", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildAuthToggle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("حساب جديد", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF004D73))),
        const SizedBox(width: 30),
        GestureDetector(
          onTap: () => Get.to(() => SignInScreen()), // للرجوع لصفحة الـ Login
          child: const Text("دخول", style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w300)),
        ),
      ],
    );
  }

  Widget _buildSocialButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _socialIcon(Icons.g_mobiledata, Colors.redAccent),
        const SizedBox(width: 20),
        _socialIcon(Icons.facebook, const Color(0xFF1877F2)),
      ],
    );
  }

  Widget _socialIcon(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Icon(icon, color: color, size: 30),
    );
  }
}