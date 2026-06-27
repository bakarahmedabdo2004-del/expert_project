import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:login/view/forgetpassword.dart';

import 'contact_us_screen.dart';
import 'package:flutter/material.dart';
import '../widgets/settings_tile.dart';
import '../widgets/profile_header.dart';
import '../widgets/custom_card_container.dart';
import 'package:login/view/profile_screen.dart';
import 'package:login/view/privacy_screen.dart';
import 'package:login/view/terms_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('الإعدادات', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 100),
          children: [
            const ProfileHeader(),
            
            CustomCardContainer(
              title: "الحساب",
              child: Column(
                children: [
                  SettingsTile(icon: Icons.person_outline, 
                  onTap: (){
                    Navigator.push(context,  MaterialPageRoute(builder: (context) => const ProfileScreen()));
                  },
                  title: "معلومات شخصية"),
                  const Divider(height: 1),
                  SettingsTile(icon: Icons.lock_outline, title: "تغيير كلمة المرور",
                  onTap:(){
                      Get.to(() => const ForgetPasswordScreen());
                  } ,
                  ),
                ],
              ),
            ),

          CustomCardContainer(
              title: "الدعم",
              child: Column(
                children: [
                  SettingsTile(
                    icon: Icons.headset_mic_outlined,
                    title: "تواصل معنا",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ContactUsScreen()),
                      );
                    },
                  ),
                  const Divider(height: 1),
                  SettingsTile(
                    icon: Icons.privacy_tip_outlined,
                    title: "سياسة الخصوصية",
                    onTap: () {
                      Get.to(() => const PrivacyScreen());
                    },
                  ),
                  const Divider(height: 1),
                  SettingsTile(
                    icon: Icons.assignment_outlined,
                    title: "الشروط والأحكام",
                    onTap: () {
                      Get.to(() => const TermsScreen());
                    },
                  ),
                ],
              ),
            ),
            // ------------------------------------------

            const CustomCardContainer(
              child: SettingsTile(
                icon: Icons.logout, 
                title: "تسجيل الخروج", 
                trailing: SizedBox(), 
              ),
            ),

            CustomCardContainer(
              title: "الإعدادات",
              child: Column(
                children: [
                  SettingsTile(icon: Icons.notifications_none, title: "الإشعارات",
                  onTap: (){
                    Navigator.push(context,  MaterialPageRoute(builder: (context) =>  ContactUsScreen()));  
                  },),
                  const Divider(height: 1),
                  const SettingsTile(icon: Icons.language, title: "اللغة"),
                  const Divider(height: 1),
                  SettingsTile(
                    icon: Icons.dark_mode_outlined, 
                    title: "الوضع الداكن", 
                    trailing: Switch(value: false, onChanged: (v){
                      
                    }),
                  ),
                ],
              ),
            ),

            // const CustomCardContainer(
            //   child: SettingsTile(
            //     icon: Icons.logout, 
            //     title: "تسجيل الخروج", 
            //     trailing: SizedBox(), 
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}