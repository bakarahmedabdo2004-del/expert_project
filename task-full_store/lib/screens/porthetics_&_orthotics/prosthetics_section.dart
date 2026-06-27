// Self-contained Prosthetics section: hero banner, stats strip,
// sub-category filter chips, and filtered product list.

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import '../../models/prothetics/product_models.dart';
import '../../data/prothetics/prothetics_data.dart';
import 'p_o.dart' show ProductCard;

class ProstheticsSectionView extends StatefulWidget {
  const ProstheticsSectionView({super.key});

  @override
  State<ProstheticsSectionView> createState() =>
      _ProstheticsSectionViewState();
}

class _ProstheticsSectionViewState extends State<ProstheticsSectionView> {
  int _selectedSub = 0;

  // Helpers 

  List<ProductItem> get _prosthetics => allProducts
      .where((p) => p.category == ProductCategory.prosthetics)
      .toList();

  List<ProductItem> get _filtered {
    if (_selectedSub == 0) return _prosthetics;
    final sub = [
      null,
      ProstheticSubCategory.lowerLimb,
      ProstheticSubCategory.upperLimb,
      ProstheticSubCategory.pediatric,
    ][_selectedSub];
    return _prosthetics.where((p) => p.subCategory == sub).toList();
  }

  ProductItem get _featured => _prosthetics.firstWhere(
        (p) => p.tag == 'PREMIUM',
        orElse: () => _prosthetics.first,
      );

  // Build 

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _buildHeroBanner()),
        SliverToBoxAdapter(child: _buildStatsStrip()),
        SliverToBoxAdapter(child: _buildSubHeader()),
        SliverToBoxAdapter(child: _buildSubCategoryChips()),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ProductCard(product: _filtered[i]),
              ),
              childCount: _filtered.length,
            ),
          ),
        ),
      ],
    );
  }

  // Hero Banner 

  Widget _buildHeroBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      height: 210,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFF023E8A),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background product image
          Image.network(
            _featured.imageUrl,
            fit: BoxFit.cover,
            color: context.textPrimary.withValues(alpha: 0.45),
            colorBlendMode: BlendMode.darken,
            errorBuilder: (_, __, ___) =>
                Container(color: const Color(0xFF023E8A)),
          ),
          // Left-side gradient overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerRight,
                end: Alignment.centerLeft,
                colors: [
                  Colors.transparent,
                  const Color(0xFF023E8A).withValues(alpha: 0.85),
                ],
              ),
            ),
          ),
          // Text content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Category pill
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00B4D8),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'prothetics'.tr,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Advanced\nMobility Solutions',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.2,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Precision-engineered for your lifestyle',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white70,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 9),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'explore_all'.tr,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF023E8A),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Stats Strip 

  Widget _buildStatsStrip() {
    const stats = [
      ('8+', 'products'),
      ('ISO', 'certified'),
      ('24/7', 'support'),
      ('Free', 'fitting'),
    ];
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE8ECF0)),
      ),
      child: Row(
        children: List.generate(stats.length, (i) {
          return Expanded(
            child: Column(
              children: [
                Text(
                  stats[i].$1,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0077B6),
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  stats[i].$2,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF718096),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  // Sub-section Header 

  Widget _buildSubHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 3,
                height: 16,
                decoration: BoxDecoration(
                  color: const Color(0xFF0077B6),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'browse_by_type'.tr,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0077B6),
                  letterSpacing: 1.4,
                ),
              ),
            ],
          ),
          Text(
            '${_filtered.length} items',
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF718096),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Sub-Category Chips 

  Widget _buildSubCategoryChips() {
    const icons = [
      Icons.apps_rounded,
      Icons.directions_walk_rounded,
      Icons.front_hand_rounded,
      Icons.child_friendly_rounded,
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: List.generate(subCategoryLabels.length, (i) {
            final selected = _selectedSub == i;
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: GestureDetector(
                onTap: () => setState(() => _selectedSub = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFF0077B6)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selected
                          ? const Color(0xFF0077B6)
                          : const Color(0xFFDDE3EA),
                    ),
                    boxShadow: selected
                        ? [
                            BoxShadow(
                              color: const Color(0xFF0077B6)
                                  .withValues(alpha: 0.25),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ]
                        : [],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        icons[i],
                        size: 14,
                        color: selected
                            ? Colors.white
                            : const Color(0xFF718096),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        subCategoryLabels[i],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: selected
                              ? Colors.white
                              : const Color(0xFF4A5568),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}