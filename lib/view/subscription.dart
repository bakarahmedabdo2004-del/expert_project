import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:login/core/SubscriptionController.dart';
import 'package:login/view/signup2.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SubscriptionController());

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9), // خلفية هادئة جداً
      body: Stack(
        children: [
          // خلفية علوية متدرجة بشكل انسيابي
          _buildBackgroundHeader(),
          
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                _buildHeaderText(),
                
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 100),
                    physics: const BouncingScrollPhysics(),
                    children: [
                      // باقتك المجانية
                      Obx(() => _buildPlanCard(
                        index: 0,
                        title: "الباقة المجانية",
                        price: "0",
                        features: ["حجز مواعيد محدود", "البحث عن أطباء"],
                        icon: Icons.person_outline_rounded,
                        color: Colors.blueGrey,
                        controller: controller,
                      )),

                      // الباقة الفضية (Silver)
                      Obx(() => _buildPlanCard(
                        index: 1,
                        title: "الباقة الفضية (Silver)",
                        price: "49",
                        features: ["حجز مواعيد غير محدود", "خصومات على الاستشارات", "تقييمات الأطباء"],
                        icon: Icons.workspace_premium_outlined,
                        color: Colors.blue.shade700,
                        controller: controller,
                        tag: "الأكثر طلباً",
                      )),

                      // الباقة الذهبية (Gold)
                      Obx(() => _buildPlanCard(
                        index: 2,
                        title: "الباقة الذهبية (Gold)",
                        price: "99",
                        features: ["أولوية في الحجز", "استشارات فيديو فورية", "خصومات حصرية", "دعم فني 24/7"],
                        icon: Icons.auto_awesome_rounded,
                        color: Colors.orange.shade800,
                        controller: controller,
                      )),
                    ],
                  ),
                ),

                // زرار "اشترك الآن" بتصميم عائم
                _buildConfirmButton(controller),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- مكونات الواجهة الصغيرة (Widgets) ---

  Widget _buildBackgroundHeader() {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade900, Colors.blue.shade500],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: const BorderRadius.only(bottomRight: Radius.circular(100)),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
            onPressed: () => Get.back(),
          ),
          const Spacer(),
          const Text("الاشتراكات", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const Spacer(),
          const SizedBox(width: 40), // للموازنة
        ],
      ),
    );
  }

  Widget _buildHeaderText() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("طور تجربتك الصحية", style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
          SizedBox(height: 5),
          Text("اختر الباقة المناسبة للحصول على رعاية أفضل", style: TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildPlanCard({
    required int index,
    required String title,
    required String price,
    required List<String> features,
    required IconData icon,
    required Color color,
    required SubscriptionController controller,
    String? tag,
  }) {
    bool isSelected = controller.selectedIndex.value == index;

    return GestureDetector(
      onTap: () => controller.selectPlan(index),
      child: AnimatedScale(
        scale: isSelected ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 300),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.only(bottom: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: isSelected ? color : Colors.transparent, width: 2),
            boxShadow: [
              BoxShadow(
                color: isSelected ? color.withOpacity(0.2) : Colors.black.withOpacity(0.05),
                blurRadius: 15,
                offset: const Offset(0, 10),
              )
            ],
          ),
          child: Column(
            children: [
              if (tag != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
                    child: Text(tag, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
                    child: Icon(icon, color: color, size: 30),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text("دفع شهري", style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("$price ج.م", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
                      const Text("/ شهر", style: TextStyle(fontSize: 10, color: Colors.grey)),
                    ],
                  ),
                ],
              ),
              const Padding(padding: EdgeInsets.symmetric(vertical: 15), child: Divider()),
              ...features.map((f) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Icon(Icons.check_circle_rounded, color: color, size: 18),
                    const SizedBox(width: 10),
                    Text(f, style: const TextStyle(color: Colors.black87, fontSize: 13)),
                  ],
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildConfirmButton(SubscriptionController controller) {
    return Obx(() => Padding(
      padding: const EdgeInsets.all(25),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: controller.isReady 
            ? LinearGradient(colors: [Colors.blue.shade900, Colors.cyan.shade600]) 
            : LinearGradient(colors: [Colors.grey.shade400, Colors.grey.shade400]),
          boxShadow: controller.isReady ? [BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))] : [],
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          onPressed: controller.isReady ? () => Get.to((SignUpScreen()) ) : null,
          child: Text(
            controller.isReady ? "اشترك الآن واستمر" : "يرجى اختيار باقة",
            style: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    ));
  }
}