import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers.dart';
import '../../domain/entities.dart';
import '../widgets/glass_theme.dart';
import '../widgets/skeleton_widgets.dart';

final homeArticlesProvider =
    FutureProvider.autoDispose.family<List<Article>, String>((ref, scopeId) {
  return ref
      .watch(articleRepositoryProvider)
      .getArticlesForScope(ScopeType.stage, scopeId);
});

final enabledModulesProvider =
    FutureProvider.autoDispose<List<ExtensionModule>>((ref) {
  return ref.watch(moduleRepositoryProvider).getEnabledModules();
});

final dueCountProvider =
    FutureProvider.autoDispose.family<int, String>((ref, scopeId) {
  return ref
      .watch(reviewRepositoryProvider)
      .getDueCount(ScopeType.stage, scopeId);
});

final totalWordsProvider =
    FutureProvider.autoDispose.family<int, String>((ref, scopeId) {
  return ref
      .watch(wordRepositoryProvider)
      .getWordsByScope(ScopeType.stage, scopeId)
      .then((w) => w.length);
});

final learnedWordsProvider =
    FutureProvider.autoDispose.family<int, String>((ref, scopeId) {
  return ref
      .watch(reviewRepositoryProvider)
      .getLearnedWordCount(ScopeType.stage, scopeId);
});

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool _importTriggered = false;

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(userProfileProvider);
    return profileAsync.when(
      data: (profile) {
        if (profile == null) {
          return const HomeScreenSkeleton();
        }
        // One-time migration: import all CET4/CET6/KAOYAN words for existing users
        if (!_importTriggered) {
          _importTriggered = true;
          ref.read(reviewRepositoryProvider).batchImportStageWords();
        }
        return Scaffold(
          appBar: GlassAppBar(
            title: _StageSelector(currentStage: profile.currentStage),
            actions: [
              IconButton(
                icon: const Icon(Icons.book),
                onPressed: () => context.push(
                    '/wordbook?scopeType=stage&scopeId=${profile.currentStage}'),
              ),
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () {
                  context.go('/settings');
                  ref.invalidate(enabledModulesProvider);
                  ref.invalidate(userProfileProvider);
                },
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _StatsSection(scopeId: profile.currentStage),
              const SizedBox(height: 16),
              Text('阶段内容',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: Colors.grey[500])),
              const SizedBox(height: 8),
              _ArticleListSection(scopeId: profile.currentStage),
              const SizedBox(height: 24),
              Text('扩展模块',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: Colors.grey[500])),
              const SizedBox(height: 8),
              _ModuleListSection(),
            ],
          ),
        );
      },
      error: (_, __) => Scaffold(
        body: Center(
          child: Text('加载失败', style: TextStyle(color: Colors.red)),
        ),
      ),
      loading: () => const HomeScreenSkeleton(),
    );
  }
}

class _StageSelector extends ConsumerWidget {
  final String currentStage;
  const _StageSelector({required this.currentStage});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<String>(
      initialValue: currentStage,
      onSelected: (stage) async {
        await ref.read(userRepositoryProvider).updateCurrentStage(stage);
        if (context.mounted) context.go('/home');
      },
      itemBuilder: (context) =>
          ['CET4', 'CET6', 'KAOYAN'].map((s) => PopupMenuItem(
                value: s,
                child: Text(_stageName(s)),
              )).toList(),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(_stageName(currentStage),
              style: Theme.of(context).textTheme.titleMedium),
          const Icon(Icons.arrow_drop_down),
        ],
      ),
    );
  }

  String _stageName(String id) {
    switch (id) {
      case 'CET4':
        return '四级';
      case 'CET6':
        return '六级';
      case 'KAOYAN':
        return '考研';
      default:
        return id;
    }
  }
}

class _StatsSection extends ConsumerWidget {
  final String scopeId;
  const _StatsSection({required this.scopeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalWords = ref.watch(totalWordsProvider(scopeId));
    final learnedWords = ref.watch(learnedWordsProvider(scopeId));
    final dueCount = ref.watch(dueCountProvider(scopeId));

    return GlassContainer(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // 单词进度行
          Row(children: [
            const Icon(Icons.menu_book, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: totalWords.when(
                data: (total) => learnedWords.when(
                  data: (learned) => Row(
                    children: [
                      Text('单词进度',
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[700])),
                      const Spacer(),
                      Text('$learned / $total',
                          style: TextStyle(
                              fontSize: 13, color: Colors.grey[500])),
                    ],
                  ),
                  error: (_, __) => const SizedBox(),
                  loading: () => const SizedBox(),
                ),
                error: (_, __) => const SizedBox(),
                loading: () => const SizedBox(),
              ),
            ),
          ]),
          const SizedBox(height: 8),
          // 单词进度条
          totalWords.when(
            data: (total) => learnedWords.when(
              data: (learned) => ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: total > 0 ? learned / total : 0.0,
                  minHeight: 6,
                  backgroundColor: Colors.grey[200],
                ),
              ),
              error: (_, __) => const SizedBox(),
              loading: () => const SizedBox(),
            ),
            error: (_, __) => const SizedBox(),
            loading: () => const SizedBox(),
          ),
          const SizedBox(height: 12),
          // 分割线
          const Divider(height: 1),
          const SizedBox(height: 12),
          // 复习到期
          dueCount.when(
            data: (count) => GestureDetector(
              onTap: count > 0
                  ? () => context.go(
                      '/review?scopeType=stage&scopeId=$scopeId')
                  : null,
              child: Row(children: [
                Icon(Icons.replay, size: 20,
                    color: count > 0 ? Colors.orange : Colors.grey),
                const SizedBox(width: 8),
                Text(
                  count > 0 ? '今日复习 · $count 词到期' : '复习全部完成',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: count > 0
                        ? Colors.orange[700]
                        : Colors.grey[500],
                  ),
                ),
                const Spacer(),
                if (count > 0)
                  const Icon(Icons.chevron_right, color: Colors.grey),
              ]),
            ),
            error: (_, __) => const SizedBox(),
            loading: () => const SizedBox(),
          ),
        ],
      ),
    );
  }
}

class _ArticleListSection extends ConsumerWidget {
  final String scopeId;
  const _ArticleListSection({required this.scopeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final articles = ref.watch(homeArticlesProvider(scopeId));
    return articles.when(
      data: (list) => Column(
        children: list
            .map((article) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _ArticleProgressCard(
                    article: article,
                    scopeId: scopeId,
                  ),
                ))
            .toList(),
      ),
      error: (_, __) =>
          Text('加载失败', style: TextStyle(color: Colors.red)),
      loading: () => Column(
        children: List.generate(3, (i) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: _SkeletonArticleCard(isDark: Theme.of(context).brightness == Brightness.dark),
        )),
      ),
    );
  }
}

class _SkeletonArticleCard extends StatelessWidget {
  final bool isDark;
  const _SkeletonArticleCard({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final c = isDark ? Colors.grey[850]! : Colors.grey[300]!;
    final c2 = isDark ? Colors.grey[800]! : Colors.grey[200]!;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 18, decoration: BoxDecoration(color: c2, borderRadius: BorderRadius.circular(4))),
          const SizedBox(height: 8),
          Container(width: 120, height: 14, decoration: BoxDecoration(color: c2, borderRadius: BorderRadius.circular(4))),
          const SizedBox(height: 8),
          Container(height: 4, decoration: BoxDecoration(color: c2, borderRadius: BorderRadius.circular(2))),
        ],
      ),
    );
  }
}

class _ArticleProgressCard extends ConsumerWidget {
  final Article article;
  final String scopeId;
  const _ArticleProgressCard(
      {required this.article, required this.scopeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: Future.wait([
        ref
            .read(articleRepositoryProvider)
            .getReadWordCount(article.id, ScopeType.stage, scopeId),
        ref
            .read(wordRepositoryProvider)
            .getWordsForArticle(article.id),
        ref
            .read(articleRepositoryProvider)
            .getArticlesForScope(ScopeType.stage, scopeId),
      ]),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox();
        final learned = snapshot.data![0] as int;
        final words = snapshot.data![1] as List<Word>;
        final allArticles = snapshot.data![2] as List<Article>;

        final idx = allArticles.indexWhere((a) => a.id == article.id);
        bool isLocked = false;
        if (idx > 0) {
          isLocked = !(snapshot.connectionState == ConnectionState.done);
        }

        final total = words.length;
        final progress = total > 0 ? learned / total : 0.0;

        return GlassContainer(
          width: double.infinity,
          onTap: isLocked
              ? null
              : () => context.push(
                  '/reading/${article.id}?scopeType=stage&scopeId=$scopeId'),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(
                  child: Text(article.title,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: isLocked ? Colors.grey : null,
                          )),
                ),
                if (isLocked)
                  const Icon(Icons.lock, size: 20, color: Colors.grey),
              ]),
              const SizedBox(height: 8),
              Text('$total 词 · ${article.estimatedWords} 词',
                  style:
                      TextStyle(color: Colors.grey[600], fontSize: 13)),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                    value: progress, minHeight: 4),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ModuleListSection extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modules = ref.watch(enabledModulesProvider);
    return modules.when(
      data: (list) => list.isEmpty
          ? GlassContainer(
              width: double.infinity,
              onTap: () {
                context.go('/settings');
                ref.invalidate(enabledModulesProvider);
              },
              padding: const EdgeInsets.all(16),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, color: Colors.grey),
                  SizedBox(width: 8),
                  Text('添加更多模块',
                      style: TextStyle(color: Colors.grey)),
                ],
              ),
            )
          : Column(
              children: list
                  .map((m) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _ModuleProgressCard(module: m),
                      ))
                  .toList(),
            ),
      error: (_, __) => const SizedBox(),
      loading: () => const SizedBox(),
    );
  }
}

class _ModuleProgressCard extends ConsumerWidget {
  final ExtensionModule module;
  const _ModuleProgressCard({required this.module});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future:
          ref.read(moduleRepositoryProvider).getLearnedWordCount(module.id),
      builder: (context, snapshot) {
        final learned = snapshot.data ?? 0;
        return GlassContainer(
          width: double.infinity,
          onTap: () => context.push('/module/${module.id}'),
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Text(module.icon,
                style: const TextStyle(fontSize: 32)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(module.name,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(
                              fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(
                      '${module.wordCount} 词 · ${module.articleCount} 篇文章',
                      style: TextStyle(
                          color: Colors.grey[600], fontSize: 13)),
                ],
              ),
            ),
            if (learned > 0)
              Text('已学 $learned',
                  style: TextStyle(
                      color: Colors.grey[500], fontSize: 12)),
          ]),
        );
      },
    );
  }
}
