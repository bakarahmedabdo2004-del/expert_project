import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends GetxController {
  // للتحكم في حالة التعديل
  var isEditing = false.obs;

  // مسار الصورة المختارة
  var profileImagePath = ''.obs;

  // المتغيرات التي سيتم الاستماع إليها في أنحاء التطبيق
  var name = 'اسم المستخدم'.obs;
  var address = 'شارع المعادى'.obs;

  // Controllers للبيانات
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController nationalIdController;
  late TextEditingController addressController;

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController(text: name.value);
    emailController = TextEditingController(text: 'keroles_12@gmail.com');
    phoneController = TextEditingController(text: '01000000000');
    nationalIdController = TextEditingController(text: '29900000000000');
    addressController = TextEditingController(text: address.value);
  }

  void toggleEditing() {
    isEditing.value = !isEditing.value;
    if (!isEditing.value) {
      // حفظ التعديلات في المتغيرات المراقبة
      name.value = nameController.text;
      address.value = addressController.text;
      
      Get.snackbar(
        'تم الحفظ',
        'تم حفظ بيانات الملف الشخصي بنجاح',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    }
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    
    if (image != null) {
      profileImagePath.value = image.path;
      Get.snackbar(
        'نجاح',
        'تم تغيير الصورة بنجاح',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.blue.shade800,
        colorText: Colors.white,
      );
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    nationalIdController.dispose();
    addressController.dispose();
    super.onClose();
  }
}
