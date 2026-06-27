import 'package:flutter/material.dart';
import '../widgets/header_widget.dart';
import '../widgets/ad_banner_widget.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import '../widgets/specialists_list_widget.dart';
import '../widgets/available_doctors_widget.dart';

import 'settings_screen.dart';

import 'noftication.dart'; // Ensure it's imported for notifications/doctors list
import 'chat_list_screen.dart';
import 'package:app_links_edited/screens/home_screen.dart' as store_home;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 2; // Home is at index 2

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    // Order: Store, Chat, Home, Notifications, Profile
    _pages = [
      const store_home.HomeScreen(), // 0: Store
      const ChatListScreen(), // 1: Chat List
      const _HomeContent(), // 2: Home (Center)
      const FullDoctorScreen(), // 3: Notifications / Doctors
      const SettingsScreen(), // 4: Profile / Settings
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      extendBody: true, // This allows the body to extend behind the floating bottom nav bar
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 100), // Space for floating bottom bar
      child: Column(
        children: [
          TweenAnimationBuilder(
            tween: Tween<double>(begin: 0, end: 1),
            duration: const Duration(milliseconds: 500),
            builder: (context, double value, child) {
              return Transform.translate(
                offset: Offset(0, 50 * (1 - value)),
                child: Opacity(opacity: value, child: child),
              );
            },
            child: const HeaderWidget(),
          ),
          TweenAnimationBuilder(
            tween: Tween<double>(begin: 0, end: 1),
            duration: const Duration(milliseconds: 600),
            builder: (context, double value, child) {
              return Transform.translate(
                offset: Offset(0, 50 * (1 - value)),
                child: Opacity(opacity: value, child: child),
              );
            },
            child: const SpecialistsListWidget(),
          ),
          TweenAnimationBuilder(
            tween: Tween<double>(begin: 0, end: 1),
            duration: const Duration(milliseconds: 700),
            builder: (context, double value, child) {
              return Transform.translate(
                offset: Offset(0, 50 * (1 - value)),
                child: Opacity(opacity: value, child: child),
              );
            },
            child: const AdBannerWidget(),
          ),
          TweenAnimationBuilder(
            tween: Tween<double>(begin: 0, end: 1),
            duration: const Duration(milliseconds: 800),
            builder: (context, double value, child) {
              return Transform.translate(
                offset: Offset(0, 50 * (1 - value)),
                child: Opacity(opacity: value, child: child),
              );
            },
            child: const AvailableDoctorsWidget(),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}