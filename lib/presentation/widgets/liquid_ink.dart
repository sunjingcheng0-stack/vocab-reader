import 'dart:math';
import 'package:flutter/material.dart';

/// 液态水团效果 — 按压时出现一团水渍，随手指移动拉伸变形，抬起时回弹消散
class LiquidInk extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;

  const LiquidInk({super.key, required this.child, this.onTap});

  @override
  State<LiquidInk> createState() => _LiquidInkState();
}

class _LiquidInkState extends State<LiquidInk>
    with SingleTickerProviderStateMixin {
  Offset? _touchPos;
  Offset _moveDir = Offset.zero;
  double _moveDist = 0;
  bool _active = false;

  late AnimationController _animCtrl;
  Animation<double>? _fadeAnim;
  Offset? _fadePos;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(vsync: this);
    _animCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  void _startFadeOut() {
    _fadePos = _touchPos;
    _active = false;
    _fadeAnim = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutCubic),
    );
    _animCtrl
      ..duration = const Duration(milliseconds: 500)
      ..forward(from: 0);
  }

  void _onPointerDown(PointerDownEvent e) {
    setState(() {
      _touchPos = e.localPosition;
      _moveDir = Offset.zero;
      _moveDist = 0;
      _active = true;
    });
    _animCtrl.reset();
  }

  void _onPointerMove(PointerMoveEvent e) {
    if (!_active || _touchPos == null) return;
    final delta = e.localPosition - _touchPos!;
    setState(() {
      _moveDir = delta;
      _moveDist = delta.distance;
    });
  }

  void _onPointerUp(PointerUpEvent e) {
    _startFadeOut();
  }

  void _onPointerCancel(PointerCancelEvent e) {
    _startFadeOut();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: widget.onTap,
      child: Listener(
        onPointerDown: _onPointerDown,
        onPointerMove: _onPointerMove,
        onPointerUp: _onPointerUp,
        onPointerCancel: _onPointerCancel,
        child: RepaintBoundary(
          child: CustomPaint(
            painter: _WaterPainter(
              touchPos: _active ? _touchPos : _fadePos,
              moveDir: _moveDir,
              moveDist: _moveDist,
              opacity: _active ? 1.0 : (_fadeAnim?.value ?? 0),
              isDark: isDark,
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

class _WaterPainter extends CustomPainter {
  final Offset? touchPos;
  final Offset moveDir;
  final double moveDist;
  final double opacity;
  final bool isDark;

  _WaterPainter({
    required this.touchPos,
    required this.moveDir,
    required this.moveDist,
    required this.opacity,
    required this.isDark,
  });

  Color _inkColor(int alpha) =>
      isDark ? Colors.white.withAlpha(alpha) : Colors.black.withAlpha(alpha);

  @override
  void paint(Canvas canvas, Size size) {
    if (touchPos == null || opacity <= 0.01) return;

    final alpha = (255 * opacity * 0.35).round().clamp(0, 255);
    if (alpha <= 0) return;

    final baseRadius = 24.0;
    final paint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16)
      ..shader = RadialGradient(
        center: const Alignment(0, 0),
        radius: 0.5,
        colors: [
          _inkColor(alpha),
          _inkColor((alpha * 0.4).round()),
          _inkColor(0),
        ],
      ).createShader(Rect.fromCircle(center: touchPos!, radius: baseRadius + 12));

    // 主圆
    canvas.drawCircle(touchPos!, baseRadius, paint);

    // 沿移动方向拉长 — 按移动距离叠加拖尾圆
    if (moveDist > 3) {
      final dir = moveDir / moveDist;
      final steps = (moveDist / 12).clamp(1, 5).toInt();
      for (int i = 1; i <= steps; i++) {
        final t = i / (steps + 1);
        final offset = dir * (t * moveDist * 0.5);
        final pos = touchPos! - offset;
        final radius = baseRadius * (1 - t * 0.45);
        final trailPaint = Paint()
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 16 * (1 - t * 0.3))
          ..shader = RadialGradient(
            center: const Alignment(0, 0),
            radius: 0.5,
            colors: [
              _inkColor((alpha * (1 - t * 0.4)).round()),
              _inkColor((alpha * (1 - t * 0.6)).round()),
              _inkColor(0),
            ],
          ).createShader(
              Rect.fromCircle(center: pos, radius: radius + 8));
        canvas.drawCircle(pos, radius, trailPaint);
      }
    }
  }

  @override
  bool shouldRepaint(_WaterPainter old) =>
      old.touchPos != touchPos ||
      old.moveDir != moveDir ||
      old.moveDist != moveDist ||
      old.opacity != opacity ||
      old.isDark != isDark;
}
