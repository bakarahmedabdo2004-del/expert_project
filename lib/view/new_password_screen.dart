import 'package:flutter/material.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool hideNew = true;
  bool hideConfirm = true;

  
  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, textAlign: TextAlign.center, style: const TextStyle(fontFamily: 'Tajawal')),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),
      ),
    );
  }

  
  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.teal, size: 80),
            const SizedBox(height: 20),
            const Text("تم بنجاح!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("تم تغيير كلمة المرور الخاصة بك بنجاح. يمكنك الآن تسجيل الدخول.", textAlign: TextAlign.center),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: const Text("العودة لتسجيل الدخول", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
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
                    boxShadow: const [BoxShadow(blurRadius: 8, color: Colors.black12)],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned(
                        right: 16,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios, size: 18),
                          onPressed: () => Navigator.pop(context), 
                        ),
                      ),
                      const Text(
                        "تعيين كلمة المرور",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),

              
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 20),
                      const Text("كلمة مرور جديدة", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text("يرجى إدخال كلمة مرور قوية ومطابقتها تماماً.", style: TextStyle(color: Colors.grey)),
                      
                      const SizedBox(height: 35),

                      const Text("كلمة المرور الجديدة"),
                      const SizedBox(height: 8),
                      _buildPasswordField(_newPasswordController, "أدخل كلمة المرور الجديدة", hideNew, () {
                        setState(() => hideNew = !hideNew);
                      }),

                      const SizedBox(height: 20),

                      const Text("تأكيد كلمة المرور"),
                      const SizedBox(height: 8),
                      _buildPasswordField(_confirmPasswordController, "أعد كتابة كلمة المرور", hideConfirm, () {
                        setState(() => hideConfirm = !hideConfirm);
                      }),
                    ],
                  ),
                ),
              ),

              
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E78D6),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () {
                      String p1 = _newPasswordController.text.trim();
                      String p2 = _confirmPasswordController.text.trim();

                      
                      if (p1.isEmpty || p2.isEmpty) {
                        _showSnackBar("يرجى ملء كافة الحقول", Colors.orange);
                      } else if (p1.length < 8) {
                        _showSnackBar("يجب أن تكون كلمة المرور 8 أحرف على الأقل", Colors.red);
                      } else if (p1 != p2) {
                        _showSnackBar("كلمات المرور غير متطابقة!", Colors.red);
                      } else {
                        
                        _showSuccessDialog();
                      }
                    },
                    child: const Text("حفظ وتغيير", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  
  Widget _buildPasswordField(TextEditingController controller, String hint, bool isHidden, VoidCallback toggle) {
    return TextField(
      controller: controller, 
      obscureText: isHidden,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        prefixIcon: const Icon(Icons.lock_outline, size: 20),
        suffixIcon: IconButton(
          icon: Icon(isHidden ? Icons.visibility_off : Icons.visibility, size: 20),
          onPressed: toggle,
        ),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Colors.grey.shade300)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Colors.teal, width: 1.5)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}