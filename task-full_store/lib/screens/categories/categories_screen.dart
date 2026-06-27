import 'package:flutter/material.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import 'package:get/get.dart';
import '../../theme/app_theme.dart';
import '../../data/assets.dart';
import '../../widgets/app_image.dart';
import '../devices/devices.dart';
import '../porthetics_&_orthotics/p_o.dart';
import '../medicines_&_pharmacy/home_pharmacy.dart';
import '../body_care_&_perfumes/perfume_list_screen.dart';
import '../body_care_&_perfumes/men_perfumes.dart';
import '../body_care_&_perfumes/body_care_screen.dart';
import '../body_care_&_perfumes/topical_care_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<_CategoryData> _categories = [
    _CategoryData(label: 'personal_care',        description: 'personal_care_description',        asset: Assets.catPersonalCare,        overlayColor: const Color(0xFF2D4A40), navigateTo: const TopicalCareScreen()),
    _CategoryData(label: 'mens_perfumes',        description: 'mens_perfumes_description',        asset: Assets.catMensPerfumes,        overlayColor: const Color(0xFF3A2820), navigateTo: const MensPerfumeListScreen()),
    _CategoryData(label: 'womens_perfumes',      description: 'womens_perfumes_description',      asset: Assets.catWomensPerfumes,      overlayColor: const Color(0xFF2A3A30), navigateTo: const PerfumeListScreen()),
    _CategoryData(label: 'creams',               description: 'creams_description',               asset: Assets.catCreams,              overlayColor: const Color(0xFFC87820)),
    _CategoryData(label: 'body_care',            description: 'body_care_description',            asset: Assets.catBodyCare,            overlayColor: const Color(0xFFB86A15), navigateTo: const BodyCareScreen()),
    _CategoryData(label: 'medical_devices',      description: 'medical_devices_description',      asset: Assets.catMedicalDevices,      overlayColor: const Color(0xFF1A2A40), navigateTo: const AllProductsPage()),
    _CategoryData(label: 'assistive_products',   description: 'assistive_products_description',   asset: Assets.catAssistiveProducts,   overlayColor: const Color(0xFF2A3040)),
    _CategoryData(label: 'prosthetics',          description: 'prosthetics_description',          asset: Assets.catProsthetics,         overlayColor: const Color(0xFF1A1A20), navigateTo: const ProstheticsScreen()),
    _CategoryData(label: 'medicines_pharmacy',   description: 'medicines_pharmacy_description',   asset: Assets.catMedicines,           overlayColor: const Color(0xFF1E3A35), navigateTo: const HomeScreen(), isPharmacy: true),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: context.bgColor,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back, size: 22), onPressed: () => Navigator.maybePop(context)),
        title: Text('store_categories'.tr),
        actions: [IconButton(icon: const Icon(Icons.shopping_cart_outlined), onPressed: () {})],
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: TextField(decoration: InputDecoration(hintText: 'search_health_categories'.tr, prefixIcon: const Icon(Icons.search, size: 20))),
          ),
          
          // Tab bar
          Container(
            margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            decoration: BoxDecoration(
              
              color: isDarkMode ? const Color(0xFF2A2A2A) : const Color(0xFFF3F4F6), 
              borderRadius: BorderRadius.circular(12)
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(10)),
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: Colors.white,
              
              unselectedLabelColor: isDarkMode ? Colors.grey[400] : AppTheme.textMid,
              labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              dividerColor: Colors.transparent,
              padding: const EdgeInsets.all(4),
              tabs: [Tab(text: 'all_categories'.tr), Tab(text: 'offers'.tr)],
            ),
          ),
          
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [_buildGrid(), _buildOffersEmpty()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.0,
      ),
      itemCount: _categories.length,
      itemBuilder: (_, i) => _CategoryCard(data: _categories[i]),
    );
  }

  Widget _buildOffersEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.local_offer_outlined, size: 60, color: context.textSecondary),
          const SizedBox(height: 12),
          Text('no_offers_available'.tr, style: TextStyle(color: context.textSecondary, fontSize: 16)),
          const SizedBox(height: 4),
          Text('check_back_later_for_deals'.tr, style: TextStyle(color: context.textSecondary, fontSize: 13)),
        ],
      ),
    );
  }
}

class _CategoryData {
  final String label;
  final String description;
  final String asset;
  final Color overlayColor;
  final Widget? navigateTo;
  final bool isPharmacy;

  _CategoryData({
    required this.label,
    required this.description,
    required this.asset,
    required this.overlayColor,
    this.navigateTo,
    this.isPharmacy = false,
  });
}

class _CategoryCard extends StatelessWidget {
  final _CategoryData data;
  const _CategoryCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: data.navigateTo != null
          ? () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => data.navigateTo!),
              )
          : null,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Real category image
            AppImage(
              asset: data.asset,
              fit: BoxFit.cover,
              fallbackBg: data.overlayColor,
              fallbackIcon: Icons.category_outlined,
            ),
            // Dark gradient overlay for label legibility
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [data.overlayColor.withValues(alpha: 0.15), data.overlayColor.withValues(alpha: 0.80)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            // Category name at the bottom
            Positioned(
              bottom: 12, left: 12, right: 12,
              child: Text(
                data.label.tr,
                style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700, height: 1.3, shadows: [
                  Shadow(color: Colors.black38, blurRadius: 4, offset: Offset(0, 1)),
                ]),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}