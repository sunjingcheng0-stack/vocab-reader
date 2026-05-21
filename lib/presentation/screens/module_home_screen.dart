import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities.dart';
import '../providers.dart';
import '../widgets/glass_theme.dart';
import '../widgets/skeleton_widgets.dart';

class ModuleHomeScreen extends ConsumerWidget {
  final String moduleId;
  const ModuleHomeScreen({super.key, required this.moduleId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modulesAsync = ref.watch(allModulesProvider);
    final articlesAsync = ref.watch(moduleArticlesProvider(moduleId));
    final learnedAsync = ref.watch(moduleLearnedCountProvider(moduleId));
    final dueAsync = ref.watch(moduleDueCountProvider(moduleId));

    return Scaffold(
      appBar: GlassAppBar(
        title: modulesAsync.when(
          data: (modules) {
            final m = modules.where((m) => m.id == moduleId).firstOrNull;
            return Text(m?.name ?? moduleId);
          },
          error: (_, __) => Text(moduleId),
          loading: () => const Text('...'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.book),
            onPressed: () => context.push(
                '/wordbook?scopeType=module&scopeId=$moduleId'),
          ),
          IconButton(
            icon: const Icon(Icons.replay),
            onPressed: () => context.push(
                '/review?scopeType=module&scopeId=$moduleId'),
          ),
        ],
      ),
      body: articlesAsync.when(
        data: (articles) {
          if (articles.isEmpty) {
            return const Center(child: Text('暂无文章'));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Module header
              modulesAsync.when(
                data: (modules) {
                  final m = modules.where((m) => m.id == moduleId).firstOrNull;
                  if (m == null) return const SizedBox();
                  return GlassContainer(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    child: Row(children: [
                      Text(m.icon, style: const TextStyle(fontSize: 36)),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(m.description,
                                style: TextStyle(
                                    color: Colors.grey[600], fontSize: 14)),
                            const SizedBox(height: 6),
                            learnedAsync.when(
                              data: (learned) => Text(
                                  '单词进度  $learned / ${m.wordCount}',
                                  style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey[500])),
                              error: (_, __) => const SizedBox(),
                              loading: () => const SizedBox(),
                            ),
                          ],
                        ),
                      ),
                    ]),
                  );
                },
                error: (_, __) => const SizedBox(),
                loading: () => const SizedBox(),
              ),
              const SizedBox(height: 12),
              // Review banner
              dueAsync.when(
                data: (count) => count > 0
                    ? Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: GlassContainer(
                          onTap: () => context.push(
                              '/review?scopeType=module&scopeId=$moduleId'),
                          padding: const EdgeInsets.all(16),
                          child: Row(children: [
                            Icon(Icons.replay, size: 24,
                                color: Colors.orange[700]),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text('今日复习 · $count 词到期',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.orange[700])),
                            ),
                            Icon(Icons.chevron_right,
                                color: Colors.grey[400]),
                          ]),
                        ),
                      )
                    : const SizedBox(),
                error: (_, __) => const SizedBox(),
                loading: () => const SizedBox(),
              ),
              // Article list header
              Text('文章列表',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: Colors.grey[500])),
              const SizedBox(height: 8),
              ...articles.map((article) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _ArticleCard(
                        article: article, moduleId: moduleId),
                  )),
            ],
          );
        },
        error: (e, __) => Center(
            child: Text('加载失败: $e',
                style: TextStyle(color: Colors.red))),
        loading: () => const ModuleHomeScreenSkeleton(),
      ),
    );
  }
}

class _ArticleCard extends ConsumerWidget {
  final Article article;
  final String moduleId;

  const _ArticleCard({required this.article, required this.moduleId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: Future.wait([
        ref.read(articleRepositoryProvider).getReadWordCount(
            article.id, ScopeType.module, moduleId),
        ref.read(wordRepositoryProvider)
            .getWordsForArticle(article.id),
      ]),
      builder: (context, snapshot) {
        final learned = snapshot.data?[0] as int? ?? 0;
        final words = snapshot.data?[1] as List<Word>? ?? [];
        final total = words.length;
        final progress = total > 0 ? learned / total : 0.0;

        return GlassContainer(
          width: double.infinity,
          onTap: () => context.push(
              '/reading/${article.id}?scopeType=module&scopeId=$moduleId'),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(article.title,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text('$total 词 · ${article.estimatedWords} 词',
                  style: TextStyle(
                      color: Colors.grey[600], fontSize: 13)),
              if (total > 0) ...[
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                      value: progress, minHeight: 4),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
