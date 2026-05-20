import 'dart:ui';
import 'package:flutter/material.dart';

/// iOS 26 Liquid Glass 底部导航栏
/// 可拖拽胶囊 + 拖动时色散效果
class LiquidGlassNavBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<LiquidGlassNavItem> items;

  const LiquidGlassNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  State<LiquidGlassNavBar> createState() => _LiquidGlassNavBarState();
}

class _LiquidGlassNavBarState extends State<LiquidGlassNavBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _snapCtrl;
  double _visualPos = 0;
  double _snapFrom = 0;
  double _snapTo = 0;
  double _dispersion = 0;
  double _dispersionDir = 0;
  double _itemWidth = 0;
  final double _pad = 6;
  bool _isDragging = false;
  bool _initialized = false;
  int? _pendingIndex;

  @override
  void initState() {
    super.initState();
    _snapCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _snapCtrl.addListener(_onSnapTick);
    _snapCtrl.addStatusListener(_onSnapDone);
  }

  void _onSnapDone(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      final idx = _pendingIndex;
      _pendingIndex = null;
      if (idx != null && mounted) {
        widget.onTap(idx);
        setState(() => _dispersion = 0);
      }
    }
  }

  void _onSnapTick() {
    setState(() {
      _visualPos = _snapFrom + (_snapTo - _snapFrom) * _snapCtrl.value;
      _dispersion = (1 - _snapCtrl.value) * 0.25;
    });
  }

  void _startSnap(int index) {
    _snapFrom = _visualPos;
    _snapTo = _pad + index * _itemWidth;
    _snapCtrl.forward(from: 0);
  }

  @override
  void didUpdateWidget(LiquidGlassNavBar old) {
    super.didUpdateWidget(old);
    if (widget.currentIndex != old.currentIndex && !_isDragging && _pendingIndex == null) {
      _snapCtrl.stop();
      _visualPos = _pad + widget.currentIndex * _itemWidth;
    }
  }

  void _onTapUp(TapUpDetails d) {
    final index = ((d.localPosition.dx - _pad) / _itemWidth)
        .floor()
        .clamp(0, widget.items.length - 1);
    if (index == widget.currentIndex && _pendingIndex != null) return;
    _pendingIndex = index;
    _startSnap(index);
  }

  void _onDragStart(DragStartDetails d) {
    _isDragging = true;
    _pendingIndex = null;
    _snapCtrl.stop();
  }

  void _onDragUpdate(DragUpdateDetails d) {
    setState(() {
      final maxX = _pad + (widget.items.length - 1) * _itemWidth;
      _visualPos = (_visualPos + d.delta.dx).clamp(_pad, maxX);
      _dispersionDir = d.delta.dx.sign;
      _dispersion = (d.delta.dx.abs() / 6).clamp(0, 1);
    });
  }

  void _onDragEnd(DragEndDetails d) {
    _isDragging = false;
    final raw = (_visualPos - _pad) / _itemWidth;
    final idx = raw.round().clamp(0, widget.items.length - 1);
    if (idx != widget.currentIndex) {
      // Snap to target position first, then notify parent
      setState(() {
        _visualPos = _pad + idx * _itemWidth;
        _dispersion = 0;
      });
      widget.onTap(idx);
    } else {
      _startSnap(idx);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = (isDark ? Colors.white : Colors.black).withAlpha(28);

    return ClipRRect(
      borderRadius: BorderRadius.circular(34),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: GestureDetector(
          onTapUp: _onTapUp,
          onHorizontalDragStart: _onDragStart,
          onHorizontalDragUpdate: _onDragUpdate,
          onHorizontalDragEnd: _onDragEnd,
          child: Container(
            height: 72,
            decoration: BoxDecoration(
              color: bgColor,
              border: Border.all(
                color: (isDark ? Colors.white : Colors.black).withAlpha(15),
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                _itemWidth =
                    (constraints.maxWidth - _pad * 2) / widget.items.length;

                if (!_initialized && !_isDragging) {
                  _visualPos = _pad + widget.currentIndex * _itemWidth;
                  _initialized = true;
                }

                return Stack(
                  children: [
                    // 可拖拽选中胶囊
                    Positioned(
                      top: _pad,
                      bottom: _pad,
                      left: _visualPos,
                      width: _itemWidth,
                      child: RepaintBoundary(
                        child: CustomPaint(
                          painter: _DispersionPainter(
                            intensity: _dispersion,
                            direction: _dispersionDir,
                            isDark: isDark,
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              color: (isDark ? Colors.white : Colors.black)
                                  .withAlpha(32),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.white.withAlpha(20),
                                  Colors.white.withAlpha(5),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    // 图标 + 标签（不可交互 — 由 GestureDetector 统一处理）
                    Row(
                      children: List.generate(widget.items.length, (i) {
                        final selected = i == widget.currentIndex;
                        final iconColor = selected
                            ? Theme.of(context).colorScheme.primary
                            : (isDark ? Colors.white54 : Colors.black38);
                        return Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(widget.items[i].icon,
                                  size: 24, color: iconColor),
                              const SizedBox(height: 3),
                              Text(
                                widget.items[i].label,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight:
                                      selected ? FontWeight.w600 : null,
                                  color: iconColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class LiquidGlassNavItem {
  final IconData icon;
  final String label;
  const LiquidGlassNavItem({required this.icon, required this.label});
}

/// 色散绘制器 — RGB 通道偏移模拟水团折射
class _DispersionPainter extends CustomPainter {
  final double intensity;
  final double direction;
  final bool isDark;

  _DispersionPainter({
    required this.intensity,
    required this.direction,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final radius = size.height / 2;
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(radius));

    // 静止时 — 干净的内层高光线
    if (intensity < 0.02) {
      final innerRect = rect.deflate(2);
      canvas.drawRRect(
        RRect.fromRectAndRadius(innerRect, Radius.circular(radius - 2)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.8
          ..color = (isDark ? Colors.white : Colors.white).withAlpha(35),
      );
      return;
    }

    final offset = (intensity * 3).clamp(0.5, 6.0);
    final dx = direction * offset;
    final blur = (intensity * 5 + 2).clamp(2.0, 10.0);
    final cAlpha = (255 * intensity * 0.5).round().clamp(30, 180);
    final wAlpha = (255 * intensity * 0.3).round().clamp(20, 100);

    // 背景光晕（扩散的 RGB 偏移）
    canvas.save();
    canvas.translate(dx * 0.8, 0);
    canvas.drawRRect(
      rrect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur)
        ..color = Colors.red.withAlpha(cAlpha),
    );
    canvas.restore();

    canvas.save();
    canvas.translate(-dx * 0.8, 0);
    canvas.drawRRect(
      rrect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur)
        ..color = Colors.blue.withAlpha(cAlpha),
    );
    canvas.restore();

    // 中间白色高光描边
    canvas.drawRRect(
      rrect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur * 0.5)
        ..color = Colors.white.withAlpha(wAlpha),
    );
  }

  @override
  bool shouldRepaint(_DispersionPainter old) =>
      old.intensity != intensity ||
      old.direction != direction ||
      old.isDark != isDark;
}
