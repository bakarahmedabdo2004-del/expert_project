// lib/screens/settings/settings_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/settings_controller.dart';
import '../../theme/app_theme.dart';
import '../../theme/theme_ext.dart';
import '../../theme/theme_ripple.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingsController());

    return Scaffold(
      backgroundColor: context.bgColor,
      appBar: AppBar(
        backgroundColor: context.cardColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'settings'.tr,
          style: TextStyle(
            color: context.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        iconTheme: IconThemeData(color: context.textPrimary),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ─── Preferences ───────────────────────────────────────
          _buildSectionTitle(context, 'preferences'.tr),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: context.cardColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: context.borderColor),
            ),
            child: Column(
              children: [
                Obx(() => _ToggleTile(
                  icon: Icons.notifications_outlined,
                  title: 'notifications'.tr,
                  subtitle: 'notifications_sub'.tr,
                  value: controller.notificationsEnabled.value,
                  onChanged: (_) => controller.toggleNotifications(),
                )),
                Divider(height: 1, color: context.borderColor),
                Builder(
  builder: (tileContext) => Obx(() => _ToggleTile(
    icon: Icons.dark_mode_outlined,
    title: 'dark_mode'.tr,
    subtitle: 'dark_mode_sub'.tr,
    value: controller.darkModeEnabled.value,
    onChanged: (_) {
      final size = MediaQuery.of(tileContext).size;
      Offset origin = Offset(size.width / 2, size.height / 2);
      try {
        final box = tileContext.findRenderObject() as RenderBox?;
        if (box != null && box.hasSize) {
          origin = box.localToGlobal(box.size.center(Offset.zero));
        }
      } catch (_) {}
      ThemeRipple.toggle(context: tileContext, origin: origin);
    },
  )),
),
                Divider(height: 1, color: context.borderColor),
                Obx(() => _NavigationTile(
                  icon: Icons.language_outlined,
                  title: 'language'.tr,
                  subtitle: controller.selectedLanguage.value,
                  onTap: () => _showLanguageSheet(context, controller),
                )),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ─── Privacy & Security ────────────────────────────────
          _buildSectionTitle(context, 'privacy_security'.tr),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: context.cardColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: context.borderColor),
            ),
            child: Column(
              children: [
                _NavigationTile(
                  icon: Icons.lock_outline,
                  title: 'change_password'.tr,
                  subtitle: 'change_password_sub'.tr,
                  onTap: () {},
                ),
                Divider(height: 1, color: context.borderColor),
                _NavigationTile(
                  icon: Icons.privacy_tip_outlined,
                  title: 'privacy_policy'.tr,
                  subtitle: 'privacy_policy_sub'.tr,
                  onTap: () {},
                ),
                Divider(height: 1, color: context.borderColor),
                _NavigationTile(
                  icon: Icons.description_outlined,
                  title: 'terms'.tr,
                  subtitle: 'terms_sub'.tr,
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ─── About ─────────────────────────────────────────────
          _buildSectionTitle(context, 'about'.tr),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: context.cardColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: context.borderColor),
            ),
            child: Column(
              children: [
                _NavigationTile(
                  icon: Icons.info_outline,
                  title: 'about_app'.tr,
                  subtitle: 'version'.tr,
                  onTap: () => _showAboutDialog(context),
                ),
                Divider(height: 1, color: context.borderColor),
                _NavigationTile(
                  icon: Icons.star_outline,
                  title: 'rate_app'.tr,
                  subtitle: 'rate_app_sub'.tr,
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ─── Logout ────────────────────────────────────────────
          GestureDetector(
            onTap: () => _showLogoutDialog(context),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.errorContainer,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Theme.of(context).colorScheme.error),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout,
                      color: Theme.of(context).colorScheme.error, size: 20),
                  const SizedBox(width: 10),
                  Text(
                    'logout'.tr,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: context.textSecondary,
        letterSpacing: 0.5,
      ),
    );
  }

  void _showLanguageSheet(
      BuildContext context, SettingsController controller) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
        decoration: BoxDecoration(
          color: context.cardColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
              'select_language'.tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: context.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            ...['English', 'العربية']
                .map((lang) => Obx(() => GestureDetector(
                      onTap: () {
                        controller.setLanguage(lang);
                        Navigator.pop(context);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: controller.selectedLanguage.value == lang
                              ? context.primaryLightColor
                              : context.cardColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: controller.selectedLanguage.value == lang
                                ? AppTheme.primary
                                : context.borderColor,
                            width: controller.selectedLanguage.value == lang ? 1.5 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(
                              lang,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: controller.selectedLanguage.value == lang
                                    ? AppTheme.primary
                                    : context.textPrimary,
                              ),
                            ),
                            const Spacer(),
                            if (controller.selectedLanguage.value == lang)
                              const Icon(Icons.check_circle,
                                  color: AppTheme.primary, size: 20),
                          ],
                        ),
                      ),
                    )))
                /*.toList(),*/
          ],
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64, height: 64,
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 36),
            ),
            const SizedBox(height: 16),
            Text(
              'MediStore',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: context.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'version'.tr,
              style: TextStyle(fontSize: 13, color: context.textSecondary),
            ),
            const SizedBox(height: 12),
            Text(
              'about_description'.tr,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: context.textSecondary,
                height: 1.5,
              ),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: Text('close'.tr),
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'logout'.tr,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: context.textPrimary,
          ),
        ),
        content: Text(
          'logout_confirm'.tr,
          style: TextStyle(fontSize: 14, color: context.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('cancel'.tr,
                style: TextStyle(color: context.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 0,
            ),
            child: Text('logout'.tr),
          ),
        ],
      ),
    );
  }
}

// ─── Toggle Tile ──────────────────────────────────────────────────────────────

class _ToggleTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 38, height: 38,
            decoration: BoxDecoration(
              color: context.primaryLightColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppTheme.primary, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: context.textPrimary)),
                Text(subtitle,
                    style: TextStyle(
                        fontSize: 12, color: context.textSecondary)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppTheme.primary,
          ),
        ],
      ),
    );
  }
}

// ─── Navigation Tile ──────────────────────────────────────────────────────────

class _NavigationTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _NavigationTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 38, height: 38,
              decoration: BoxDecoration(
                color: context.primaryLightColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: AppTheme.primary, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: context.textPrimary)),
                  Text(subtitle,
                      style: TextStyle(
                          fontSize: 12, color: context.textSecondary)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios,
                size: 14, color: context.textSecondary),
          ],
        ),
      ),
    );
  }
}