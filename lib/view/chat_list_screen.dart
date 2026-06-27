import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:login/view/chat_screen.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  final List<Map<String, String>> recentChats = const [
    {
      'name': 'د. مريم السيد',
      'specialty': 'جراحة عامة',
      'imagePath': 'assets/img/marim.png',
      'lastMessage': 'أهلاً بك، متى يمكنك الحضور؟',
      'time': '10:30 ص',
    },
    {
      'name': 'د. إبراهيم توفيق',
      'specialty': 'صيدلة',
      'imagePath': 'assets/img/ibrahim.jpg',
      'lastMessage': 'نعم الدواء متوفر حالياً.',
      'time': 'أمس',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('الرسائل', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
        automaticallyImplyLeading: false,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: recentChats.length,
          itemBuilder: (context, index) {
            final chat = recentChats[index];
            return GestureDetector(
              onTap: () {
                Get.to(() => ChatScreen(
                  doctorName: chat['name']!,
                  imagePath: chat['imagePath']!,
                ));
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.blue.shade50,
                      backgroundImage: AssetImage(chat['imagePath']!),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                chat['name']!,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              Text(
                                chat['time']!,
                                style: const TextStyle(color: Colors.grey, fontSize: 12),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            chat['specialty']!,
                            style: TextStyle(color: Colors.blue.shade600, fontSize: 12),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            chat['lastMessage']!,
                            style: const TextStyle(color: Colors.black54, fontSize: 14),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
