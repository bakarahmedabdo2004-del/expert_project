import 'package:flutter/material.dart';
import 'package:login/view/forgetpassword.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Change Password',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ChangePasswordScreen(),
    );
  }
}

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  bool hideCurrent = true;
  bool hideNew = true;
  bool hideConfirm = true;

  String passwordStrength = "";
  double strengthValue = 0;

  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14),
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void checkStrength(String value) {
    if (value.isEmpty) {
      passwordStrength = "";
      strengthValue = 0;
    } else if (value.length < 6) {
      passwordStrength = "كلمة المرور ضعيفة";
      strengthValue = 0.2;
    } else if (value.length < 10) {
      passwordStrength = "كلمة المرور متوسطة";
      strengthValue = 0.5;
    } else {
      passwordStrength = "كلمة المرور قوية";
      strengthValue = 1;
    }

    setState(() {});
  }

  Widget passwordField({
    required String hint,
    required bool hide,
    required VoidCallback toggle,
    Function(String)? onChanged,
  }) {
    return TextField(
      obscureText: hide,
      onChanged: onChanged,
      textAlign: TextAlign.right,

      decoration: InputDecoration(
        hintText: hint,

        filled: true,
        fillColor: Colors.grey.shade200,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),

        prefixIcon: const Icon(Icons.lock_outline),

        suffixIcon: IconButton(
          icon: Icon(
            hide ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          ),
          onPressed: toggle,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [
                      BoxShadow(blurRadius: 8, color: Colors.black12),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned(
                        right: 16,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios, size: 18),
                          onPressed: () {}, //Navigator.pop(context),
                        ),
                      ),

                      const Text(
                        "تغيير كلمة المرور",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text("كلمة المرور الحالية"),
                      const SizedBox(height: 8),
                      passwordField(
                        //controller: _currentPasswordController,
                        hint: "ادخل كلمة المرور الحالية",
                        hide: hideCurrent,
                        toggle: () =>
                            setState(() => hideCurrent = !hideCurrent),
                      ),
                      TextButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ForgetPasswordScreen(),
                          ),
                        ),
                        child: const Text(
                          "هل نسيت كلمة المرور؟",
                          style: TextStyle(color: Colors.black, fontSize: 18),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text("كلمة المرور الجديدة"),
                      const SizedBox(height: 8),
                      passwordField(
                        //controller: _newPasswordController,
                        hint: "ادخل كلمة المرور الجديدة",
                        hide: hideNew,
                        onChanged: checkStrength,
                        toggle: () => setState(() => hideNew = !hideNew),
                      ),
                      const SizedBox(height: 10),
                      LinearProgressIndicator(
                        value: strengthValue,
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        passwordStrength,
                        style: const TextStyle(color: Colors.red, fontSize: 12),
                      ),
                      const SizedBox(height: 14),
                      const Text("تأكيد كلمة المرور الجديدة"),
                      const SizedBox(height: 8),
                      passwordField(
                        //controller: _confirmPasswordController,
                        hint: "ادخل كلمة المرور الجديدة",
                        hide: hideConfirm,
                        toggle: () =>
                            setState(() => hideConfirm = !hideConfirm),
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(18.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E78D6),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      String current = _currentPasswordController.text.trim();
                      String p1 = _newPasswordController.text.trim();
                      String p2 = _confirmPasswordController.text.trim();

                      if (current.isEmpty || p1.isEmpty || p2.isEmpty) {
                        _showSnackBar(
                          "يرجى ملء جميع الحقول المطلوبة",
                          Colors.orange,
                        );
                        return;
                      }

                      if (p1.length < 8) {
                        _showSnackBar(
                          "كلمة المرور الجديدة قصيرة جداً (8 أحرف كحد أدنى)",
                          Colors.red,
                        );
                        return;
                      }

                      if (p1 != p2) {
                        _showSnackBar(
                          "كلمة المرور الجديدة وتأكيدها غير متطابقين!",
                          Colors.red,
                        );
                        return;
                      }

                      if (p1 == current) {
                        _showSnackBar(
                          "يجب أن تكون كلمة المرور الجديدة مختلفة عن الحالية",
                          Colors.blue,
                        );
                        return;
                      }
                    },
                    child: const Text(
                      "تأكيد",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
