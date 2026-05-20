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
    return Scaffold(
      appBar: GlassAppBar(
        title: FutureBuilder(
          future: ref.read(moduleRepositoryProvider).getAllModules(),
          builder: (context, snapshot) {
            final module = snapshot.data
                ?.where((m) => m.id == moduleId)
                .firstOrNull;
            return Text(module?.name ?? moduleId);
          },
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
      body: FutureBuilder<List<Article>>(
        future: ref
            .read(articleRepositoryProvider)
            .getArticlesForScope(ScopeType.module, moduleId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const ModuleHomeScreenSkeleton();
          }
          final articles = snapshot.data!;
          if (articles.isEmpty) {
            return const Center(child: Text('暂无文章'));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _ModuleReviewBanner(moduleId: moduleId),
              const SizedBox(height: 16),
              ...articles.map((article) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: GlassContainer(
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
                                  ?.copyWith(
                                      fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text('${article.estimatedWords} 词',
                              style: TextStyle(
                                  color: Colors.grey[600])),
                        ],
                      ),
                    ),
                  )),
            ],
          );
        },
      ),
    );
  }
}

class _ModuleReviewBanner extends ConsumerWidget {
  final String moduleId;
  const _ModuleReviewBanner({required this.moduleId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dueCount = ref.watch(FutureProvider.autoDispose((_) =>
        ref
            .read(reviewRepositoryProvider)
            .getDueCount(ScopeType.module, moduleId)));
    return dueCount.when(
      data: (count) => count > 0
          ? GlassContainer(
              onTap: () => context.push(
                  '/review?scopeType=module&scopeId=$moduleId'),
              padding: const EdgeInsets.all(16),
              child: const Row(children: [
                Icon(Icons.replay, size: 28),
                SizedBox(width: 12),
                Expanded(
                    child: Text('今日复习',
                        style: TextStyle(
                            fontWeight: FontWeight.w600))),
                Icon(Icons.chevron_right),
              ]),
            )
          : const SizedBox(),
      error: (_, __) => const SizedBox(),
      loading: () => const SizedBox(),
    );
  }
}
