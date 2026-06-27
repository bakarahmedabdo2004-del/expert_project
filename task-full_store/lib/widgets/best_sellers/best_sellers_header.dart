import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import '../../data/best_sellers/best_sellers_data.dart';

class BestSellersHeader extends StatelessWidget {
  const BestSellersHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      color: context.cardColor,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── "Trending Now" badge ──
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8E1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(children: [
                    const Icon(Icons.local_fire_department,
                        color: Color(0xFFF57C00), size: 14),
                    const SizedBox(width: 4),
                    Text(
                      'trending_now'.tr,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFF57C00),
                      ),
                    ),
                  ]),
                ),
                const SizedBox(height: 8),
                Text(
                  'top_picks_this_week'.tr,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: context.textPrimary,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'products_loved'.trArgs([bestSellers.length.toString()]),
                  style:
                      TextStyle(fontSize: 12, color: context.textSecondary),
                ),
              ],
            ),
          ),
          // ── Trophy icon ──
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: context.primaryLightColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text('🏆', style: TextStyle(fontSize: 36)),
            ),
          ),
        ],
      ),
    );
  }
}