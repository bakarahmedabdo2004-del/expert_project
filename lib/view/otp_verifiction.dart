import 'package:flutter/material.dart';
// import 'package:login/pages/home_screen.dart';


class VerifyScreen extends StatefulWidget {
  const VerifyScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _VerifyScreenState createState() => _VerifyScreenState();
}

class _VerifyScreenState extends State<VerifyScreen> {
  // للتحكم في الانتقال بين المربعات
  final List<FocusNode> _focusNodes = List.generate(5, (index) => FocusNode());
  final List<TextEditingController> _controllers = List.generate(5, (index) => TextEditingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.lightBlueAccent, Colors.blue.shade800])),
              child: Stack(
                children: [
                  Positioned(top: 50, left: 15, child: IconButton(icon: Icon(Icons.arrow_back_ios, color: Colors.white), onPressed: () => Navigator.pop(context))),
                  Center(child: Text("تأكيد الحساب", style: TextStyle(color: Colors.white, fontSize: 22))),
                ],
              ),
            ),
            Transform.translate(
              offset: Offset(0, -30),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(40))),
                child: Column(
                  children: [
                    Text("أدخل رمز التحقق", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    Text("تم إرسال رمز مكون من 5 أرقام إلى بريدك الإلكتروني", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                    SizedBox(height: 40),
                    // حقول الـ OTP
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(5, (index) => _otpBox(index)),
                    ),
                    SizedBox(height: 50),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade700, minimumSize: Size(double.infinity, 55), shape: StadiumBorder()),
                      onPressed: () {
                        String code = _controllers.map((c) => c.text).join();
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("جاري التحقق من الكود: $code")));
                        // Navigator.push(context, MaterialPageRoute(builder: (c) => const HomeScreen()));
                      },
                      child: Text("تحقق الآن", style: TextStyle(color: Colors.white, fontSize: 18)),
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

  Widget _otpBox(int index) {
    return SizedBox(
      width: 55,
      height: 65,
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          counterText: "",
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.blue, width: 2)),
        ),
        onChanged: (value) {
          if (value.length == 1 && index < 4) {
            _focusNodes[index + 1].requestFocus();
          } else if (value.isEmpty && index > 0) {
            _focusNodes[index - 1].requestFocus();
          }
        },
      ),
    );
  }
}