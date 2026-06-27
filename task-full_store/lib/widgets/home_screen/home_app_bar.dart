import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_links_edited/theme/app_theme.dart';
import 'package:app_links_edited/controllers/cart_controller.dart';
import 'package:app_links_edited/screens/cart/cart_screen.dart';
import 'package:app_links_edited/screens/wishlist/wishlist_screen.dart';
import 'package:app_links_edited/screens/notifications/notifications_screen.dart';
import 'package:app_links_edited/theme/theme_ext.dart'; 
import 'package:app_links_edited/controllers/settings_controller.dart';
import 'package:app_links_edited/theme/theme_ripple.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();

    return Container(
      
      color: context.cardColor, 
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: context.bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                'packages/app_links_edited/assets/images/expert_logo.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'medi_store'.tr,
            style: const TextStyle(
              color: AppTheme.primary,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          
          Obx(() {
            final settings = Get.find<SettingsController>();
            final isDark = settings.darkModeEnabled.value;
            return Builder(
              builder: (btnContext) => IconButton(
                icon: Icon(
                  isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                  color: context.textPrimary,
                ),
                onPressed: () {
                  // جيب مكان الزرار على الشاشة
                  final box = btnContext.findRenderObject() as RenderBox;
                  final origin = box.localToGlobal(box.size.center(Offset.zero));
                  ThemeRipple.toggle(context: btnContext, origin: origin);
                },
              ),
            );
          }),
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistScreen()));
            },
            
            color: context.textPrimary, 
          ),
          Stack(children: [
            IconButton(
              icon: const Icon(Icons.notifications_none),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationsScreen()),
              ),
              
              color: context.textPrimary, 
            ),
            Positioned(
              right: 8, top: 8,
              child: Container(
                width: 8, height: 8,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ]),
          Obx(() => Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CartScreen()),
                ),
                
                color: context.textPrimary, 
              ),
              if (cart.totalCount > 0)
                Positioned(
                  right: 6, top: 6,
                  child: Container(
                    width: 18, height: 18,
                    decoration: const BoxDecoration(
                      color: AppTheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${cart.totalCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          )),
        ],
      ),
    );
  }
}

