import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_theme.dart';
import '../controllers/settings_controller.dart';

class ThemeRipple {
  static OverlayEntry? _entry;

  static Future<void> toggle({
    required BuildContext context,
    required Offset origin,
  }) async {
    if (_entry != null) return;

    final settings = Get.find<SettingsController>();
    final toDark = !settings.darkModeEnabled.value;
    final size = MediaQuery.of(context).size;

    final maxRadius = [
      origin.distance,
      (origin - Offset(size.width, 0)).distance,
      (origin - Offset(0, size.height)).distance,
      (origin - Offset(size.width, size.height)).distance,
    ].reduce((a, b) => a > b ? a : b);

    final completer = ValueNotifier<bool>(false);

    _entry = OverlayEntry(
      builder: (_) => _RippleOverlay(
        origin: origin,
        maxRadius: maxRadius,
        color: toDark ? AppTheme.darkBg : AppTheme.bg,
        onFullyExpanded: completer,
      ),
    );

    Overlay.of(context).insert(_entry!);

    // ─── انتظر لحد ما الـ ripple يغطي الشاشة ───
    await Future.delayed(const Duration(milliseconds: 350));
    settings.darkModeEnabled.value = toDark;
    Get.changeThemeMode(toDark ? ThemeMode.dark : ThemeMode.light);

    // ─── بعدين ابدأ الـ fade out ───
    completer.value = true;

    await Future.delayed(const Duration(milliseconds: 300));
    _entry?.remove();
    _entry = null;
  }
}

class _RippleOverlay extends StatefulWidget {
  final Offset origin;
  final double maxRadius;
  final Color color;
  final ValueNotifier<bool> onFullyExpanded;

  const _RippleOverlay({
    required this.origin,
    required this.maxRadius,
    required this.color,
    required this.onFullyExpanded,
  });

  @override
  State<_RippleOverlay> createState() => _RippleOverlayState();
}

class _RippleOverlayState extends State<_RippleOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _expand;
  late final Animation<double> _fade;
  bool _isFadingOut = false;

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _expand = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);

    _ctrl.forward();

    // ─── لما الثيم يتغير، ابدأ الـ fade out ───
    widget.onFullyExpanded.addListener(() {
      if (!mounted) return;
      setState(() => _isFadingOut = true);
      _ctrl
        ..duration = const Duration(milliseconds: 300)
        ..reverse();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        final radius = _isFadingOut
            ? widget.maxRadius // مساحة ثابتة أثناء الـ fade out
            : widget.maxRadius * _expand.value;

        final opacity = _isFadingOut ? _fade.value : 1.0;

        return Opacity(
          opacity: opacity,
          child: ClipPath(
            clipper: _CircleClipper(
              center: widget.origin,
              radius: radius,
            ),
            child: Container(color: widget.color),
          ),
        );
      },
    );
  }
}

class _CircleClipper extends CustomClipper<Path> {
  final Offset center;
  final double radius;

  _CircleClipper({required this.center, required this.radius});

  @override
  Path getClip(Size size) =>
      Path()..addOval(Rect.fromCircle(center: center, radius: radius));

  @override
  bool shouldReclip(_CircleClipper old) => old.radius != radius;
}