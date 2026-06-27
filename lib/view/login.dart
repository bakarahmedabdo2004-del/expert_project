import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:login/core/signin_controller.dart';
import 'package:login/view/forgetpassword.dart';
import 'package:login/view/signup2.dart'; // اختياري للأيقونات الاحترافية
class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // لون خلفية
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.lightBlueAccent, Colors.blue.shade900],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(80),
                ),
              ),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.lock_person_rounded, size: 80, color: Colors.white),
                    SizedBox(height: 10),
                    Text(
                      "تسجيل الدخول",
                      style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // محتوى الفورم
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Form(
                key: controller.loginFormKey,
                child: Column(
                  children: [
                    // حقل البريد الإلكتروني
                    _buildTextField(
                      controller: controller.emailController,
                      label: "البريد الإلكتروني",
                      icon: Icons.email_outlined,
                      validator: (v) => GetUtils.isEmail(v!) ? null : "أدخل بريد إلكتروني صحيح",
                    ),
                    
                    const SizedBox(height: 20),

                    // حقل كلمة المرور مع خاصية الإخفاء والإظهار
                    Obx(() => _buildTextField(
                      controller: controller.passwordController,
                      label: "كلمة المرور",
                      icon: Icons.lock_outline,
                      isPass: !controller.isPasswordVisible.value,
                      suffix: IconButton(
                        icon: Icon(
                          controller.isPasswordVisible.value ? Icons.visibility : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: () => controller.togglePasswordVisibility(),
                      ),
                      validator: (v) => v!.length < 6 ? "كلمة المرور قصيرة جداً" : null,
                    )),

                    // رابط نسيان كلمة المرور
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () => Get.to(  () => ForgetPasswordScreen()),
                        child: Text("نسيت كلمة المرور؟", style: TextStyle(color: Colors.blue.shade800)),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // زر تسجيل الدخول بـ Shadow
                    Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          // ignore: deprecated_member_use
                          BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))
                        ],
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade800,
                          minimumSize: const Size(double.infinity, 55),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        onPressed: () => controller.login(),
                        child: const Text("دخول", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // قسم التواصل الاجتماعي
                    const Row(
                      children: [
                        Expanded(child: Divider()),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text("أو تابع باستخدام", style: TextStyle(color: Colors.grey)),
                        ),
                        Expanded(child: Divider()),
                      ],
                    ),

                    const SizedBox(height: 25),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _socialCard(icon: Icons.facebook, color: const Color(0xFF1877F2), onTap: () {}),
                        const SizedBox(width: 20),
                        _socialCard(icon: Icons.g_mobiledata, color: Colors.redAccent, onTap: () {}, isGoogle: true),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // رابط إنشاء الحساب
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("ليس لديك حساب؟"),
                        TextButton(
                          onPressed: () => Get.to(() => SignUpScreen()),
                          child: Text("سجل الآن", style: TextStyle(color: Colors.blue.shade800, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ودجت الحقول بتصميم Outline Modern
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPass = false,
    Widget? suffix,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPass,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.blue.shade800),
        suffixIcon: suffix,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Colors.blue, width: 1)),
      ),
    );
  }

  // ودجت أزرار السوشيال ميديا
  Widget _socialCard({required IconData icon, required Color color, required VoidCallback onTap, bool isGoogle = false}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        height: 60,
        width: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          // ignore: deprecated_member_use
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Icon(icon, color: color, size: isGoogle ? 45 : 30),
      ),
    );
  }
}