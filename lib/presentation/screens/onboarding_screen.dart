import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities.dart';
import '../providers.dart';
import '../widgets/glass_theme.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(flex: 2),
              Text(
                'VocabReader',
                style: theme.textTheme.headlineLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                '在阅读中记单词',
                style: theme.textTheme.titleMedium
                    ?.copyWith(color: Colors.grey[600]),
              ),
              const Spacer(),
              Text(
                '选择你当前的学习阶段',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              _StageCard(
                emoji: '📗',
                name: '英语四级',
                desc: '≈4500 词 · 30 篇文章',
                color: const Color(0xFF4CAF50),
                onTap: () => _selectStage(ref, context, 'CET4'),
              ),
              const SizedBox(height: 12),
              _StageCard(
                emoji: '📘',
                name: '英语六级',
                desc: '≈6000 词 · 40 篇文章',
                color: const Color(0xFF2196F3),
                onTap: () => _selectStage(ref, context, 'CET6'),
              ),
              const SizedBox(height: 12),
              _StageCard(
                emoji: '📙',
                name: '考研英语',
                desc: '≈5500 词 · 40 篇文章',
                color: const Color(0xFF9C27B0),
                onTap: () => _selectStage(ref, context, 'KAOYAN'),
              ),
              const Spacer(),
              Text(
                '提示：之后可在设置中随时切换阶段',
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: Colors.grey),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectStage(
      WidgetRef ref, BuildContext context, String stage) async {
    final userRepo = ref.read(userRepositoryProvider);
    await userRepo.saveUserProfile(UserProfile(
      id: 'default',
      currentStage: stage,
      unlockedStages: [stage],
      completedStages: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ));
    // Import all CET4/CET6/KAOYAN words into user word list
    await ref.read(reviewRepositoryProvider).batchImportStageWords();
    if (context.mounted) context.go('/home');
  }
}

class _StageCard extends StatelessWidget {
  final String emoji, name, desc;
  final Color color;
  final VoidCallback onTap;

  const _StageCard({
    required this.emoji,
    required this.name,
    required this.desc,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      onTap: onTap,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 40)),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(desc, style: TextStyle(color: Colors.grey[600])),
            ],
          ),
        ],
      ),
    );
  }
}
