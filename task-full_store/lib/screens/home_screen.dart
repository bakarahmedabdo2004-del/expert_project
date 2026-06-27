import 'package:flutter/material.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import 'package:get/get.dart';
import 'package:app_links_edited/theme/app_theme.dart';
import 'package:app_links_edited/data/assets.dart';
import 'package:app_links_edited/screens/devices/devices.dart';
import 'package:app_links_edited/screens/medicines_&_pharmacy/home_pharmacy.dart' as pharmacy;
import 'package:app_links_edited/screens/categories/featured_categories.dart';
import 'package:app_links_edited/widgets/home_screen/home_export.dart';
import 'best_sellers/best_sellers_screen.dart';
import 'product_details/product_details_screen.dart';
import '../../models/product_details/product_details.dart';
import '../../models/cart/cart_product.dart';

// ─── Helper: pair of (display, details) for Home best-seller cards ────────────
class _HomeProduct {
  final ProductData display;
  final ProductDetails details;
  const _HomeProduct(this.display, this.details);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _bannerIndex = 0;
  final PageController _bannerController = PageController();

  List<BannerData> get _banners => [
        BannerData(
          tag: 'banner_tag_limited_offer'.tr,
          title: 'banner_title_20_off_creams'.tr,
          subtitle: 'banner_subtitle_dermatology_essentials'.tr,
          gradient: const [Color(0xFF2563EB), Color(0xFF1D4ED8)],
          asset: Assets.bannerCreams,
        ),
        BannerData(
          tag: 'banner_tag_new_arrival'.tr,
          title: 'banner_title_daily_supplements'.tr,
          subtitle: 'banner_subtitle_boost_your_immunity'.tr,
          gradient: const [Color(0xFF0891B2), Color(0xFF0E7490)],
          asset: Assets.bannerSupplements,
        ),
      ];

  late final List<CategoryItem> _categories;

  @override
  void initState() {
    super.initState();
    _categories = buildCategories();
  }

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  void _navigateTo(Widget screen) => Get.to(() => screen);
  void _navigateToPharmacy() => Get.to(() => const pharmacy.HomeScreen());

  // ─── Home Best-Seller Data ───────────────────────────────────────────────
  List<_HomeProduct> get _homeBestSellers => [
        _HomeProduct(
          const ProductData(
            category: 'BODY CARE',
            name: 'Gentle Body Wash',
            price: '380 EGP',
            rating: 4.8,
            isFavorite: false,
            asset: 'packages/app_links_edited/assets/images/body_care/body1.jpeg',
          ),
          ProductDetails(
            id: 'bc_1',
            name: 'Gentle Body Wash (pH-Balanced)',
            price: 380,
            description: 'Suitable for sensitive skin and everyday cleansing.',
            requiresPrescription: false,
            imageAsset: 'packages/app_links_edited/assets/images/body_care/body1.jpeg',
            tags: const ['Sensitive', 'Daily Use', 'Gentle'],
            rating: 4.8,
            reviews: '124',
            specifications: const [
              {'label': 'Type', 'value': 'Body Wash'},
              {'label': 'Size', 'value': '250 ml'},
              {'label': 'Skin Type', 'value': 'Sensitive'},
            ],
            safetyNotes: const [
              'For external use only.',
              'Avoid contact with eyes.',
              'Stop use if irritation occurs.',
            ],
            suitabilityNote:
                'Suitable for sensitive skin and everyday cleansing.',
            cartProduct: CartProduct(
              id: 'bc_1',
              name: 'Gentle Body Wash (pH-Balanced)',
              subtitle: 'Sensitive · 250 ml',
              price: 380,
              category: ProductCategory.devices,
              imageAsset: 'packages/app_links_edited/assets/images/body_care/body1.jpeg',
            ),
          ),
        ),
        _HomeProduct(
          const ProductData(
            category: 'PERFUMES',
            name: 'Floral Bloom Perfume',
            price: '1500 EGP',
            rating: 4.8,
            isFavorite: false,
            asset: 'packages/app_links_edited/assets/images/perfumes/perfume1.jpeg',
          ),
          ProductDetails(
            id: 'p_1',
            name: 'Floral Bloom Perfume',
            price: 1500,
            description:
                'Suitable for daily wear, office use, and soft evening outings.',
            requiresPrescription: false,
            imageAsset: 'packages/app_links_edited/assets/images/perfumes/perfume1.jpeg',
            tags: const ['Best Seller', 'Floral', 'Long Lasting'],
            rating: 4.8,
            specifications: const [
              {'label': 'Type', 'value': 'Eau de Parfum'},
              {'label': 'Size', 'value': '100 ml'},
              {'label': 'Scent Style', 'value': 'Floral'},
              {'label': 'Longevity', 'value': '8-10 hours'},
            ],
            safetyNotes: const [
              'For external use only.',
              'Avoid direct contact with eyes.',
              'Store in a cool, dry place away from sunlight.',
            ],
            suitabilityNote:
                'Suitable for daily wear, office use, and soft evening outings.',
            cartProduct: CartProduct(
              id: 'p_1',
              name: 'Floral Bloom Perfume',
              subtitle: 'Eau de Parfum · 100 ml',
              price: 1500,
              category: ProductCategory.devices,
              imageAsset: 'packages/app_links_edited/assets/images/perfumes/perfume1.jpeg',
            ),
          ),
        ),
      ];

  // ─── Pharmacy Highlight Details ──────────────────────────────────────────
  List<ProductDetails> get _pharmacyDetails => [
        ProductDetails(
          id: 'panadol_advance',
          name: 'Panadol Advance',
          price: 35,
          description: 'pharmacy_subtitle_analgesic_24_tabs'.tr,
          requiresPrescription: false,
          imageAsset: Assets.panadolAdvance,
          tags: const ['OTC', 'Pain Relief'],
          cartProduct: CartProduct(
            id: 'panadol_advance',
            name: 'Panadol Advance',
            subtitle: 'pharmacy_subtitle_analgesic_24_tabs'.tr,
            price: 35,
            category: ProductCategory.devices,
            imageAsset: Assets.panadolAdvance,
          ),
        ),
        ProductDetails(
          id: 'otrivin_spray',
          name: 'Otrivin Spray',
          price: 45,
          description: 'pharmacy_subtitle_decongestant_10ml'.tr,
          requiresPrescription: false,
          imageAsset: Assets.otrivinSpray,
          tags: const ['OTC', 'ENT'],
          cartProduct: CartProduct(
            id: 'otrivin_spray',
            name: 'Otrivin Spray',
            subtitle: 'pharmacy_subtitle_decongestant_10ml'.tr,
            price: 45,
            category: ProductCategory.devices,
            imageAsset: Assets.otrivinSpray,
          ),
        ),
        ProductDetails(
          id: 'vitamin_c',
          name: 'Vitamin C',
          price: 120,
          description: 'pharmacy_subtitle_supplement_30_caps'.tr,
          requiresPrescription: false,
          imageAsset: Assets.vitaminC,
          tags: const ['Vitamins', 'Immunity'],
          cartProduct: CartProduct(
            id: 'vitamin_c',
            name: 'Vitamin C',
            subtitle: 'pharmacy_subtitle_supplement_30_caps'.tr,
            price: 120,
            category: ProductCategory.devices,
            imageAsset: Assets.vitaminC,
          ),
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bgColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPersistentHeader(
              pinned: true,
              delegate: _StickyAppBarDelegate(child: const HomeAppBar(), height: 60),
            ),
            SliverToBoxAdapter(child: _buildSearchBar()),
            SliverToBoxAdapter(child: _buildBannerSection()),
            SliverToBoxAdapter(child: _buildFeaturedCategories()),
            SliverToBoxAdapter(child: _buildBestSellers()),
            SliverToBoxAdapter(child: _buildPharmacyHighlights()),
            SliverToBoxAdapter(child: _buildMedicalDevices()),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'search_hint'.tr,
          prefixIcon: const Icon(Icons.search, size: 20),
        ),
      ),
    );
  }

  Widget _buildBannerSection() {
    return Column(
      children: [
        const SizedBox(height: 16),
        SizedBox(
          height: 180,
          child: PageView.builder(
            controller: _bannerController,
            itemCount: _banners.length,
            onPageChanged: (i) => setState(() => _bannerIndex = i),
            itemBuilder: (_, i) => BannerCard(data: _banners[i]),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _banners.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: _bannerIndex == i ? 20 : 6,
              height: 6,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                color: _bannerIndex == i
                    ? AppTheme.primary
                    : context.borderColor,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedCategories() {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'featured_categories'.tr,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: context.textPrimary,
                  ),
                ),
                TextButton(
                  onPressed: () => _navigateTo(AllCategoriesScreen()),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'see_all'.tr,
                    style: const TextStyle(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 90,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (_, i) {
                final category = _categories[i];
                return InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    if (category.label == 'Pharmacy') {
                      _navigateToPharmacy();
                    } else {
                      _navigateTo(category.screen);
                    }
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: context.primaryLightColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          category.icon,
                          color: AppTheme.primary,
                          size: 26,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        width: 70,
                        child: Text(
                          category.label,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: context.textPrimary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBestSellers() {
    final products = _homeBestSellers;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 0, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'best_sellers'.tr,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: context.textPrimary,
                  ),
                ),
                TextButton(
                  onPressed: () => _navigateTo(const BestSellersScreen()),
                  child: Text(
                    'view_all'.tr,
                    style: const TextStyle(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 240,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(right: 16),
              itemCount: products.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) => ProductCard(
                product: products[i].display,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ProductDetailsScreen(product: products[i].details),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPharmacyHighlights() {
    final items = [
      PharmacyItem(
        name: 'Panadol Advance',
        subtitle: 'pharmacy_subtitle_analgesic_24_tabs'.tr,
        price: '35.00 EGP',
        asset: Assets.panadolAdvance,
      ),
      PharmacyItem(
        name: 'Otrivin Spray',
        subtitle: 'pharmacy_subtitle_decongestant_10ml'.tr,
        price: '45.00 EGP',
        asset: Assets.otrivinSpray,
      ),
      PharmacyItem(
        name: 'Vitamin C',
        subtitle: 'pharmacy_subtitle_supplement_30_caps'.tr,
        price: '120.00 EGP',
        asset: Assets.vitaminC,
      ),
    ];
    final details = _pharmacyDetails;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 0, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryLight,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.local_pharmacy_outlined,
                        color: AppTheme.primary,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'pharmacy_highlights'.tr,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: context.textPrimary,
                      ),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: _navigateToPharmacy,
                  child: Text(
                    'shop_pharmacy'.tr,
                    style: const TextStyle(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 150,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(right: 16),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) => PharmacyHighlightCard(
                item: items[i],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ProductDetailsScreen(product: details[i]),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicalDevices() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'medical_devices'.tr,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: context.textPrimary,
                ),
              ),
              TextButton(
                onPressed: () => _navigateTo(const AllProductsPage()),
                child: Text(
                  'explore'.tr,
                  style: const TextStyle(
                    color: AppTheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: DeviceCard(
                  label: 'blood_pressure_monitors'.tr,
                  sublabel: 'clinically_validated'.tr,
                  asset: Assets.bloodPressureMonitor,
                  height: 180,
                  overlayColor: const Color(0xFF1E3A5F),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailsScreen(
                        product: ProductDetails(
                          id: 'bp_monitor',
                          name: 'blood_pressure_monitors'.tr,
                          price: 850,
                          description: 'clinically_validated'.tr,
                          requiresPrescription: false,
                          placeholderColor: const Color(0xFF1E3A5F),
                          imageAsset: Assets.bloodPressureMonitor,
                          cartProduct: CartProduct(
                            id: 'bp_monitor',
                            name: 'blood_pressure_monitors'.tr,
                            subtitle: 'clinically_validated'.tr,
                            price: 850,
                            category: ProductCategory.devices,
                            imageColor: const Color(0xFF1E3A5F),
                            imageAsset: Assets.bloodPressureMonitor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  children: [
                    DeviceCard(
                      label: 'thermometers'.tr,
                      asset: Assets.thermometer,
                      height: 85,
                      overlayColor: const Color(0xFF0E4C62),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailsScreen(
                            product: ProductDetails(
                              id: 'thermometer',
                              name: 'thermometers'.tr,
                              price: 320,
                              description: 'thermometers'.tr,
                              requiresPrescription: false,
                              placeholderColor: const Color(0xFF0E4C62),
                              imageAsset: Assets.thermometer,
                              cartProduct: CartProduct(
                                id: 'thermometer',
                                name: 'thermometers'.tr,
                                subtitle: '',
                                price: 320,
                                category: ProductCategory.devices,
                                imageColor: const Color(0xFF0E4C62),
                                imageAsset: Assets.thermometer,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    DeviceCard(
                      label: 'pulse_oximeters'.tr,
                      asset: Assets.pulseOximeter,
                      height: 85,
                      overlayColor: const Color(0xFF1A3A4A),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailsScreen(
                            product: ProductDetails(
                              id: 'pulse_oximeter',
                              name: 'pulse_oximeters'.tr,
                              price: 450,
                              description: 'pulse_oximeters'.tr,
                              requiresPrescription: false,
                              placeholderColor: const Color(0xFF1A3A4A),
                              imageAsset: Assets.pulseOximeter,
                              cartProduct: CartProduct(
                                id: 'pulse_oximeter',
                                name: 'pulse_oximeters'.tr,
                                subtitle: '',
                                price: 450,
                                category: ProductCategory.devices,
                                imageColor: const Color(0xFF1A3A4A),
                                imageAsset: Assets.pulseOximeter,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StickyAppBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  final double height;

  const _StickyAppBarDelegate({required this.child, required this.height});

  @override double get minExtent => height;
  @override double get maxExtent => height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  bool shouldRebuild(_StickyAppBarDelegate old) => false;
}