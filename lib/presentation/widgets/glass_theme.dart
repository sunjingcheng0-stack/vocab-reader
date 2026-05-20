import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'liquid_ink.dart';

/// iOS 液态玻璃风格容器
class GlassContainer extends StatelessWidget {
  final Widget child;
  final double blur;
  final double opacity;
  final Color tint;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? borderRadius;
  final double? width;
  final double? height;
  final VoidCallback? onTap;
  final List<BoxShadow>? shadows;

  const GlassContainer({
    super.key,
    required this.child,
    this.blur = 20,
    this.opacity = 0.15,
    this.tint = Colors.white,
    this.padding,
    this.margin,
    this.borderRadius,
    this.width,
    this.height,
    this.onTap,
    this.shadows,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveTint = isDark ? Colors.grey[900]! : tint;
    final effectiveOpacity = isDark ? 0.3 : opacity;
    final borderColor = isDark
        ? Colors.white.withAlpha(25)
        : Colors.white.withAlpha(120);

    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? BorderRadius.circular(14),
        boxShadow: shadows ??
            [
              BoxShadow(
                color: Colors.black.withAlpha(20),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.circular(14),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Container(
            decoration: BoxDecoration(
              color: effectiveTint.withAlpha((255 * effectiveOpacity).round()),
              border: Border.all(color: borderColor),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withAlpha(60),
                  Colors.white.withAlpha(10),
                ],
              ),
            ),
            padding: padding,
            child: onTap != null
                ? LiquidInk(onTap: onTap, child: child)
                : child,
          ),
        ),
      ),
    );
  }
}

/// 液态玻璃按钮 — 模仿 iOS 风格的毛玻璃按钮
class GlassButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final double height;
  final double? width;
  final double blur;
  final Color? tint;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;

  const GlassButton({
    super.key,
    required this.child,
    this.onPressed,
    this.onLongPress,
    this.height = 52,
    this.width,
    this.blur = 24,
    this.tint,
    this.padding,
    this.borderRadius,
  });

  factory GlassButton.text(
      {Key? key,
      required String label,
      required VoidCallback? onPressed,
      IconData? icon,
      double height = 52,
      double? width}) {
    return GlassButton(
      key: key,
      onPressed: onPressed,
      height: height,
      width: width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 20, color: Colors.white),
            const SizedBox(width: 8),
          ],
          Text(label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveTint = tint ?? (isDark ? Colors.grey[900]! : Colors.white);
    final bgOpacity = isDark ? 0.25 : 0.18;
    final borderColor = isDark
        ? Colors.white.withAlpha(30)
        : Colors.white.withAlpha(150);

    return SizedBox(
      width: width,
      height: height,
      child: ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.circular(16),
        child: LiquidInk(
          onTap: onPressed,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
            child: Container(
                decoration: BoxDecoration(
                  color:
                      effectiveTint.withAlpha((255 * bgOpacity).round()),
                  border: Border.all(color: borderColor),
                  borderRadius:
                      borderRadius ?? BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withAlpha(70),
                      Colors.white.withAlpha(8),
                    ],
                  ),
                ),
                padding: padding ??
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                child: child,
              ),
            ),
          ),
        ),
      );
    }
}

/// 液态玻璃 AppBar — 带毛玻璃效果的 AppBar
class GlassAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final List<Widget>? actions;
  final Widget? leading;
  final double elevation;

  const GlassAppBar({
    super.key,
    this.title,
    this.actions,
    this.leading,
    this.elevation = 0,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            color: (isDark ? Colors.black : Colors.white).withAlpha(180),
            border: Border(
              bottom: BorderSide(
                color: (isDark ? Colors.white : Colors.black).withAlpha(15),
              ),
            ),
          ),
          child: AppBar(
            title: title,
            actions: actions,
            leading: leading,
            elevation: elevation,
            backgroundColor: Colors.transparent,
            scrolledUnderElevation: 0,
          ),
        ),
      ),
    );
  }
}

/// 纸质护眼模式背景纹理 — 极淡的噪点效果
class PaperTexture extends StatelessWidget {
  const PaperTexture({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: RepaintBoundary(
          child: CustomPaint(
            painter: _NoisePainter(seed: 42),
          ),
        ),
      ),
    );
  }
}

class _NoisePainter extends CustomPainter {
  final int seed;
  _NoisePainter({required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    final rng = Random(seed);
    final paint = Paint();
    final count = (size.width * size.height / 3000).round();
    for (int i = 0; i < count; i++) {
      final x = rng.nextDouble() * size.width;
      final y = rng.nextDouble() * size.height;
      final alpha = rng.nextDouble() * 18 + 6;
      paint.color = Colors.grey.withAlpha(alpha.round());
      canvas.drawCircle(Offset(x, y), rng.nextDouble() * 1.2 + 0.3, paint);
    }
  }

  @override
  bool shouldRepaint(_NoisePainter old) => old.seed != seed;
}
