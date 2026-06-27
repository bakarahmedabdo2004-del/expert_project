import 'package:flutter/material.dart';
import 'package:app_links_edited/widgets/app_image.dart';

class DeviceCard extends StatelessWidget {
  final String label;
  final String? sublabel;
  final String asset;
  final Color overlayColor;
  final double height;
  final VoidCallback? onTap;

  const DeviceCard({
    super.key,
    required this.label,
    this.sublabel,
    required this.asset,
    required this.overlayColor,
    required this.height,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, 
    child: ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppImage(asset: asset, fit: BoxFit.cover, fallbackBg: overlayColor),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    overlayColor.withValues(alpha: 0.15),
                    overlayColor.withValues(alpha: 0.75),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Positioned(
              bottom: 12, left: 12, right: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  if (sublabel != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      sublabel!,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.75),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    ));
  }
}