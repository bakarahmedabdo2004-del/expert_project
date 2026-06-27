import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // نهيئ الـ Controller هنا
    final controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // لون خلفية هادئ واحترافي
      appBar: AppBar(
        title: const Text('الملف الشخصي', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          Obx(() => IconButton(
            icon: Icon(
              controller.isEditing.value ? Icons.save : Icons.edit,
              color: Colors.blue.shade800,
            ),
            onPressed: () => controller.toggleEditing(),
          )),
        ],
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // قسم الصورة الشخصية
              Center(
                child: Stack(
                  children: [
                    Obx(() {
                      return CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.blue.shade100,
                        backgroundImage: controller.profileImagePath.value.isNotEmpty
                            ? FileImage(File(controller.profileImagePath.value))
                            : null,
                        child: controller.profileImagePath.value.isEmpty
                            ? Icon(Icons.person, size: 60, color: Colors.blue.shade800)
                            : null,
                      );
                    }),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Obx(() {
                        if (!controller.isEditing.value) return const SizedBox.shrink();
                        return GestureDetector(
                          onTap: () => controller.pickImage(),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade800,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // كارت البيانات
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    // ignore: deprecated_member_use
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5))
                  ],
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Obx(() => _buildProfileField(
                          controller: controller.nameController,
                          label: "الاسم",
                          icon: Icons.person_outline,
                          isEditing: controller.isEditing.value,
                        )),
                    const Divider(height: 30),
                    Obx(() => _buildProfileField(
                          controller: controller.emailController,
                          label: "البريد الإلكتروني",
                          icon: Icons.email_outlined,
                          isEditing: controller.isEditing.value,
                          keyboardType: TextInputType.emailAddress,
                        )),
                    const Divider(height: 30),
                    Obx(() => _buildProfileField(
                          controller: controller.phoneController,
                          label: "رقم الهاتف",
                          icon: Icons.phone_outlined,
                          isEditing: controller.isEditing.value,
                          keyboardType: TextInputType.phone,
                        )),
                    const Divider(height: 30),
                    Obx(() => _buildProfileField(
                          controller: controller.nationalIdController,
                          label: "الرقم القومي",
                          icon: Icons.badge_outlined,
                          isEditing: controller.isEditing.value,
                          keyboardType: TextInputType.number,
                        )),
                    const Divider(height: 30),
                    Obx(() => _buildProfileField(
                          controller: controller.addressController,
                          label: "العنوان",
                          icon: Icons.location_on_outlined,
                          isEditing: controller.isEditing.value,
                        )),
                  ],
                ),
              ),
              
              const SizedBox(height: 30),
              
              // زر الحفظ يظهر فقط في وضع التعديل
              Obx(() {
                if (!controller.isEditing.value) return const SizedBox.shrink();
                return Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    boxShadow: [
                      // ignore: deprecated_member_use
                      BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))
                    ],
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade800,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    onPressed: () => controller.toggleEditing(),
                    child: const Text("حفظ التغييرات", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool isEditing,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.blue.shade800, size: 24),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(height: 5),
              isEditing
                  ? TextFormField(
                      controller: controller,
                      keyboardType: keyboardType,
                      decoration: const InputDecoration(
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 8),
                        border: UnderlineInputBorder(borderSide: BorderSide(color: Colors.blue)),
                      ),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    )
                  : Text(
                      controller.text,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
            ],
          ),
        ),
      ],
    );
  }
}
