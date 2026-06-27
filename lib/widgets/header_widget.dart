import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:login/view/noftication.dart';
import 'package:login/view/profile_screen.dart';
import 'package:login/core/profile_controller.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          textDirection: TextDirection.rtl,
          children: <Widget>[
            Row(
              textDirection: TextDirection.rtl,
              children: <Widget>[
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Obx(() {
                    return CircleAvatar(
                      radius: 24,
                      backgroundImage: controller.profileImagePath.value.isNotEmpty
                          ? FileImage(File(controller.profileImagePath.value)) as ImageProvider
                          : const AssetImage('assets/img/Picture1.png'),
                      backgroundColor: Colors.blue,
                      child: controller.profileImagePath.value.isEmpty 
                          ? IconButton(
                              icon: const Icon(Icons.person, color: Colors.white),
                              onPressed: () {
                                Get.to(() => const ProfileScreen());
                              },
                            )
                          : GestureDetector(
                              onTap: () {
                                Get.to(() => const ProfileScreen());
                              },
                              child: Container(color: Colors.transparent),
                            ),
                    );
                  }),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  textDirection: TextDirection.rtl,
                  children: <Widget>[
                    Obx(() => Text(
                      'مرحباً بك ${controller.name.value} ',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                        color: Color(0xFF2C3E50),
                      ),
                      textDirection: TextDirection.rtl,
                    )),
                    SizedBox(height: 2),
                    Row(
                      textDirection: TextDirection.rtl,
                      children: <Widget>[
                        Icon(
                          Icons.location_on_rounded,
                          size: 14,
                          color: Colors.blue,
                        ),
                        SizedBox(width: 4),
                        Obx(() => Text(
                          controller.address.value,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                          textDirection: TextDirection.rtl,
                        )),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 18,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                Stack(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                        border: Border.all(color: Colors.grey.shade100),
                      ),
                      child: IconButton(
                         icon :Icon(
                          Icons.notifications_none_rounded,
                          size: 24,
                          color: Color(0xFF2C3E50),
                        ),
                        onPressed: () {
                          Get.to(() => const FullDoctorScreen());
                        },
                      ),
                    ),
                    Positioned(
                      top: 10,
                      right: 12,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          // color: Colors.redAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
