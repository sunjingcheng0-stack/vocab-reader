import 'package:flutter/material.dart';

/// A shimmer bar element driven by [animation].
class _ShimmerBar extends AnimatedWidget {
  final double width;
  final double height;
  final double borderRadius;
  final bool isDark;

  const _ShimmerBar({
    required Animation<double> animation,
    required this.width,
    required this.height,
    this.borderRadius = 8,
    required this.isDark,
  }) : super(listenable: animation);

  @override
  Widget build(BuildContext context) {
    final av = (listenable as Animation<double>).value;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          begin: Alignment(av * 2 - 2, 0),
          end: Alignment(av * 2, 0),
          stops: const [0.0, 0.5, 1.0],
          colors: isDark
              ? [Colors.grey[850]!, Colors.grey[700]!, Colors.grey[850]!]
              : [Colors.grey[300]!, Colors.grey[100]!, Colors.grey[300]!],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// HomeScreen
// ---------------------------------------------------------------------------

class HomeScreenSkeleton extends StatefulWidget {
  const HomeScreenSkeleton({super.key});

  @override
  State<HomeScreenSkeleton> createState() => _HomeScreenSkeletonState();
}

class _HomeScreenSkeletonState extends State<HomeScreenSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this)
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final anim = _ctrl;
    return Scaffold(
      appBar: AppBar(
        title: _ShimmerBar(animation: anim, width: 80, height: 20, borderRadius: 4, isDark: isDark),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _ShimmerBar(animation: anim, width: 24, height: 24, borderRadius: 12, isDark: isDark),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Stats banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? Colors.grey[850] : Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                _ShimmerBar(animation: anim, width: double.infinity, height: 16, borderRadius: 4, isDark: isDark),
                const SizedBox(height: 8),
                _ShimmerBar(animation: anim, width: double.infinity, height: 6, borderRadius: 3, isDark: isDark),
                const SizedBox(height: 12),
                _ShimmerBar(animation: anim, width: 180, height: 14, borderRadius: 4, isDark: isDark),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // 阶段内容
          _ShimmerBar(animation: anim, width: 80, height: 14, borderRadius: 4, isDark: isDark),
          const SizedBox(height: 8),
          // Article cards
          ...List.generate(3, (i) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[850] : Colors.grey[100],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ShimmerBar(animation: anim, width: double.infinity, height: 18, borderRadius: 4, isDark: isDark),
                  const SizedBox(height: 8),
                  _ShimmerBar(animation: anim, width: 120, height: 14, borderRadius: 4, isDark: isDark),
                  const SizedBox(height: 8),
                  _ShimmerBar(animation: anim, width: double.infinity, height: 4, borderRadius: 2, isDark: isDark),
                ],
              ),
            ),
          )),
          const SizedBox(height: 24),
          // 扩展模块
          _ShimmerBar(animation: anim, width: 80, height: 14, borderRadius: 4, isDark: isDark),
          const SizedBox(height: 8),
          // Module card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? Colors.grey[850] : Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(children: [
              _ShimmerBar(animation: anim, width: 32, height: 32, borderRadius: 8, isDark: isDark),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ShimmerBar(animation: anim, width: 120, height: 16, borderRadius: 4, isDark: isDark),
                    const SizedBox(height: 4),
                    _ShimmerBar(animation: anim, width: 80, height: 12, borderRadius: 4, isDark: isDark),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// ReadingScreen
// ---------------------------------------------------------------------------

class ReadingScreenSkeleton extends StatefulWidget {
  const ReadingScreenSkeleton({super.key});

  @override
  State<ReadingScreenSkeleton> createState() => _ReadingScreenSkeletonState();
}

class _ReadingScreenSkeletonState extends State<ReadingScreenSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this)
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final anim = _ctrl;
    return Scaffold(
      appBar: AppBar(
        title: _ShimmerBar(animation: anim, width: 120, height: 20, borderRadius: 4, isDark: isDark),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Title
          _ShimmerBar(animation: anim, width: double.infinity, height: 24, borderRadius: 4, isDark: isDark),
          const SizedBox(height: 20),
          // Paragraph 1
          ...List.generate(4, (i) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _ShimmerBar(
              animation: anim,
              width: double.infinity,
              height: 14,
              borderRadius: 4,
              isDark: isDark,
            ),
          )),
          const SizedBox(height: 12),
          // Paragraph 2
          ...List.generate(5, (i) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _ShimmerBar(
              animation: anim,
              width: i == 4 ? 200 : double.infinity,
              height: 14,
              borderRadius: 4,
              isDark: isDark,
            ),
          )),
          const SizedBox(height: 12),
          // Paragraph 3
          ...List.generate(3, (i) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _ShimmerBar(
              animation: anim,
              width: double.infinity,
              height: 14,
              borderRadius: 4,
              isDark: isDark,
            ),
          )),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// ReviewScreen
// ---------------------------------------------------------------------------

class ReviewScreenSkeleton extends StatefulWidget {
  const ReviewScreenSkeleton({super.key});

  @override
  State<ReviewScreenSkeleton> createState() => _ReviewScreenSkeletonState();
}

class _ReviewScreenSkeletonState extends State<ReviewScreenSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this)
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final anim = _ctrl;
    return Scaffold(
      appBar: AppBar(title: const Text('复习')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Progress
            _ShimmerBar(animation: anim, width: 80, height: 14, borderRadius: 4, isDark: isDark),
            const SizedBox(height: 8),
            _ShimmerBar(animation: anim, width: double.infinity, height: 4, borderRadius: 2, isDark: isDark),
            const Spacer(),
            // Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[850] : Colors.grey[100],
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  _ShimmerBar(animation: anim, width: 160, height: 32, borderRadius: 4, isDark: isDark),
                  const SizedBox(height: 8),
                  _ShimmerBar(animation: anim, width: 100, height: 15, borderRadius: 4, isDark: isDark),
                ],
              ),
            ),
            const Spacer(),
            // Button
            _ShimmerBar(animation: anim, width: double.infinity, height: 56, borderRadius: 28, isDark: isDark),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SettingsScreen
// ---------------------------------------------------------------------------

class SettingsScreenSkeleton extends StatefulWidget {
  const SettingsScreenSkeleton({super.key});

  @override
  State<SettingsScreenSkeleton> createState() => _SettingsScreenSkeletonState();
}

class _SettingsScreenSkeletonState extends State<SettingsScreenSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this)
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final anim = _ctrl;
    return Scaffold(
      appBar: AppBar(title: const Text('设置')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Section header
          _ShimmerBar(animation: anim, width: 100, height: 18, borderRadius: 4, isDark: isDark),
          const SizedBox(height: 12),
          // Stage tiles
          ...List.generate(3, (i) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[850] : Colors.grey[100],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(children: [
                _ShimmerBar(animation: anim, width: 24, height: 24, borderRadius: 12, isDark: isDark),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ShimmerBar(animation: anim, width: 100, height: 16, borderRadius: 4, isDark: isDark),
                      const SizedBox(height: 4),
                      _ShimmerBar(animation: anim, width: 80, height: 13, borderRadius: 4, isDark: isDark),
                    ],
                  ),
                ),
              ]),
            ),
          )),
          const SizedBox(height: 32),
          _ShimmerBar(animation: anim, width: double.infinity, height: 1, borderRadius: 0, isDark: isDark),
          const SizedBox(height: 16),
          // Module section header
          _ShimmerBar(animation: anim, width: 100, height: 18, borderRadius: 4, isDark: isDark),
          const SizedBox(height: 12),
          // Module toggles
          ...List.generate(2, (i) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[850] : Colors.grey[100],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(children: [
                _ShimmerBar(animation: anim, width: 32, height: 32, borderRadius: 8, isDark: isDark),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ShimmerBar(animation: anim, width: 120, height: 16, borderRadius: 4, isDark: isDark),
                      const SizedBox(height: 4),
                      _ShimmerBar(animation: anim, width: 100, height: 12, borderRadius: 4, isDark: isDark),
                    ],
                  ),
                ),
                _ShimmerBar(animation: anim, width: 40, height: 24, borderRadius: 12, isDark: isDark),
              ]),
            ),
          )),
          const SizedBox(height: 32),
          _ShimmerBar(animation: anim, width: double.infinity, height: 1, borderRadius: 0, isDark: isDark),
          const SizedBox(height: 16),
          // Theme tile
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isDark ? Colors.grey[850] : Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(children: [
              _ShimmerBar(animation: anim, width: 24, height: 24, borderRadius: 12, isDark: isDark),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ShimmerBar(animation: anim, width: 60, height: 16, borderRadius: 4, isDark: isDark),
                    const SizedBox(height: 4),
                    _ShimmerBar(animation: anim, width: 80, height: 13, borderRadius: 4, isDark: isDark),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// WordbookScreen
// ---------------------------------------------------------------------------

class WordbookScreenSkeleton extends StatefulWidget {
  const WordbookScreenSkeleton({super.key});

  @override
  State<WordbookScreenSkeleton> createState() => _WordbookScreenSkeletonState();
}

class _WordbookScreenSkeletonState extends State<WordbookScreenSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this)
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final anim = _ctrl;
    return Scaffold(
      appBar: AppBar(title: const Text('单词本')),
      body: Column(
        children: [
          // TabBar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(children: [
              _ShimmerBar(animation: anim, width: 80, height: 32, borderRadius: 8, isDark: isDark),
              const SizedBox(width: 12),
              _ShimmerBar(animation: anim, width: 100, height: 32, borderRadius: 8, isDark: isDark),
              const SizedBox(width: 12),
              _ShimmerBar(animation: anim, width: 100, height: 32, borderRadius: 8, isDark: isDark),
            ]),
          ),
          const SizedBox(height: 8),
          // Word list
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: List.generate(8, (i) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[850] : Colors.grey[100],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _ShimmerBar(animation: anim, width: 120, height: 17, borderRadius: 4, isDark: isDark),
                          const SizedBox(height: 4),
                          _ShimmerBar(animation: anim, width: double.infinity, height: 14, borderRadius: 4, isDark: isDark),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    _ShimmerBar(animation: anim, width: 50, height: 12, borderRadius: 4, isDark: isDark),
                  ]),
                ),
              )),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// ModuleHomeScreen
// ---------------------------------------------------------------------------

class ModuleHomeScreenSkeleton extends StatefulWidget {
  const ModuleHomeScreenSkeleton({super.key});

  @override
  State<ModuleHomeScreenSkeleton> createState() => _ModuleHomeScreenSkeletonState();
}

class _ModuleHomeScreenSkeletonState extends State<ModuleHomeScreenSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this)
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final anim = _ctrl;
    return Scaffold(
      appBar: AppBar(
        title: _ShimmerBar(animation: anim, width: 100, height: 20, borderRadius: 4, isDark: isDark),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: _ShimmerBar(animation: anim, width: 24, height: 24, borderRadius: 12, isDark: isDark),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _ShimmerBar(animation: anim, width: 24, height: 24, borderRadius: 12, isDark: isDark),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Review banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? Colors.grey[850] : Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(children: [
              _ShimmerBar(animation: anim, width: 28, height: 28, borderRadius: 14, isDark: isDark),
              const SizedBox(width: 12),
              _ShimmerBar(animation: anim, width: 100, height: 16, borderRadius: 4, isDark: isDark),
              const Spacer(),
              _ShimmerBar(animation: anim, width: 24, height: 24, borderRadius: 12, isDark: isDark),
            ]),
          ),
          const SizedBox(height: 16),
          // Articles
          ...List.generate(2, (i) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[850] : Colors.grey[100],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ShimmerBar(animation: anim, width: double.infinity, height: 18, borderRadius: 4, isDark: isDark),
                  const SizedBox(height: 4),
                  _ShimmerBar(animation: anim, width: 80, height: 14, borderRadius: 4, isDark: isDark),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// ModuleListScreen
// ---------------------------------------------------------------------------

class ModuleListScreenSkeleton extends StatefulWidget {
  const ModuleListScreenSkeleton({super.key});

  @override
  State<ModuleListScreenSkeleton> createState() => _ModuleListScreenSkeletonState();
}

class _ModuleListScreenSkeletonState extends State<ModuleListScreenSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this)
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final anim = _ctrl;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: List.generate(3, (i) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? Colors.grey[850] : Colors.grey[100],
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(children: [
            _ShimmerBar(animation: anim, width: 32, height: 32, borderRadius: 8, isDark: isDark),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ShimmerBar(animation: anim, width: 120, height: 16, borderRadius: 4, isDark: isDark),
                  const SizedBox(height: 4),
                  _ShimmerBar(animation: anim, width: 100, height: 13, borderRadius: 4, isDark: isDark),
                ],
              ),
            ),
            _ShimmerBar(animation: anim, width: 50, height: 24, borderRadius: 12, isDark: isDark),
          ]),
        ),
      )),
    );
  }
}
