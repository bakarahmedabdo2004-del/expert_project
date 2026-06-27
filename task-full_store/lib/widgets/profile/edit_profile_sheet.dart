import 'package:flutter/material.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import 'package:get/get.dart';
import '../../controllers/profile_controller.dart';
import '../../theme/app_theme.dart';

class EditProfileSheet extends StatefulWidget {
  final ProfileController controller;

  const EditProfileSheet({super.key, required this.controller});

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  late final TextEditingController nameCtrl;
  late final TextEditingController emailCtrl;
  late final TextEditingController phoneCtrl;

  @override
  void initState() {
    super.initState();
    // تعريف المتحكمات هنا لضمان استقرارها أثناء الكتابة
    nameCtrl = TextEditingController(text: widget.controller.name.value);
    emailCtrl = TextEditingController(text: widget.controller.email.value);
    phoneCtrl = TextEditingController(text: widget.controller.phone.value);
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    super.dispose();
  }

  void _saveChanges() {
    widget.controller.name.value = nameCtrl.text;
    widget.controller.email.value = emailCtrl.text;
    widget.controller.phone.value = phoneCtrl.text;
    
    // تحسين حساب الـ Initials لتجنب الأخطاء
    final names = nameCtrl.text.trim().split(' ').where((e) => e.isNotEmpty).toList();
    if (names.isNotEmpty) {
      widget.controller.avatarInitials.value = names.take(2).map((e) => e[0].toUpperCase()).join();
    }
    
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        decoration: BoxDecoration(
          color: context.cardColor, // يتكيف مع الوضع الداكن
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // مقبض السحب العلوي (Handle)
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: context.borderColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'edit_profile'.tr, // دعم الترجمة
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: context.textPrimary,
              ),
            ),
            const SizedBox(height: 20),
            _buildField(
              ctrl: nameCtrl,
              label: 'full_name'.tr,
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 12),
            _buildField(
              ctrl: emailCtrl,
              label: 'email'.tr,
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),
            _buildField(
              ctrl: phoneCtrl,
              label: 'phone'.tr,
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _saveChanges,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                child: Text(
                  'save_changes'.tr,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController ctrl,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: ctrl,
      keyboardType: keyboardType,
      style: TextStyle(color: context.textPrimary), // لون النص المكتوب
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: context.textSecondary, fontSize: 14),
        prefixIcon: Icon(icon, size: 20, color: context.textSecondary),
        filled: true,
        fillColor: context.bgColor, // خلفية الحقل
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: context.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: context.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppTheme.primary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
    );
  }
}