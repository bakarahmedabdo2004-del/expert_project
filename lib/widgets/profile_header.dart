import 'custom_card_container.dart';
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomCardContainer(
      child: ListTile(
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: Color(0xFFE3F2FD),
          child: Icon(Icons.person_outline, size: 30, color: Color(0xFF004080)),
        ),
        title: Text('اسم المستخدم', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('mo@gmail.com'),
      ),
    );
  }
}