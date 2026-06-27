import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// A drop-in replacement for [Image.asset] that:
///   • Shows a shimmer placeholder while the image loads.
///   • Falls back to an icon + label if the asset is missing or fails.
///
/// Usage:
///   AppImage(asset: Assets.cetaphilMoisturizer, fit: BoxFit.cover)
class AppImage extends StatelessWidget {
  final String asset;
  final BoxFit fit;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final IconData fallbackIcon;
  final Color? fallbackBg;

  const AppImage({
    super.key,
    required this.asset,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.borderRadius,
    this.fallbackIcon = Icons.image_outlined,
    this.fallbackBg,
  });

  @override
  Widget build(BuildContext context) {
    Widget img = Image.asset(
      asset,
      fit: fit,
      width: width,
      height: height,
      errorBuilder: (_, __, ___) => _Fallback(icon: fallbackIcon, bg: fallbackBg),
      frameBuilder: (ctx, child, frame, wasSyncLoaded) {
        if (wasSyncLoaded || frame != null) return child;
        return _Shimmer(width: width, height: height);
      },
    );

    if (borderRadius != null) {
      img = ClipRRect(borderRadius: borderRadius!, child: img);
    }

    return img;
  }
}

// ── Shimmer placeholder ────────────────────────────────────────────────────────

class _Shimmer extends StatefulWidget {
  final double? width;
  final double? height;
  const _Shimmer({this.width, this.height});

  @override
  State<_Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<_Shimmer> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.3, end: 0.7).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Container(
        width: widget.width,
        height: widget.height,
        color: Color.lerp(const Color(0xFFE5E7EB), const Color(0xFFF3F4F6), _anim.value),
      ),
    );
  }
}

// ── Fallback widget ────────────────────────────────────────────────────────────

class _Fallback extends StatelessWidget {
  final IconData icon;
  final Color? bg;
  const _Fallback({required this.icon, this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: bg ?? const Color(0xFFF3F4F6),
      child: Center(
        child: Icon(icon, color: AppTheme.textLight, size: 32),
      ),
    );
  }
}
