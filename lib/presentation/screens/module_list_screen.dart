import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities.dart';
import '../providers.dart';
import '../widgets/glass_theme.dart';
import '../widgets/skeleton_widgets.dart';

class ModuleListScreen extends ConsumerWidget {
  const ModuleListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modulesAsync = ref.watch(allModulesProvider);

    return Scaffold(
      appBar: GlassAppBar(title: const Text('扩展模块')),
      body: modulesAsync.when(
        data: (modules) => modules.isEmpty
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.extension_off, size: 64,
                        color: Colors.grey[300]),
                    const SizedBox(height: 16),
                    Text('暂无可用模块',
                        style: TextStyle(color: Colors.grey[500])),
                    const SizedBox(height: 24),
                    GlassButton(
                      onPressed: () => context.go('/settings'),
                      child: const Text('去设置查看',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              )
            : ListView(
                padding: const EdgeInsets.all(16),
                children: modules
                    .map((m) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: _ModuleCard(module: m),
                        ))
                    .toList(),
              ),
        error: (e, __) => Center(
            child: Text('加载失败: $e',
                style: TextStyle(color: Colors.red))),
        loading: () => const ModuleListScreenSkeleton(),
      ),
    );
  }
}

class _ModuleCard extends ConsumerWidget {
  final ExtensionModule module;
  const _ModuleCard({required this.module});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final enabledAsync = ref.watch(moduleEnabledProvider(module.id));
    final learnedAsync = ref.watch(moduleLearnedCountProvider(module.id));

    return enabledAsync.when(
      data: (enabled) => GlassContainer(
        width: double.infinity,
        onTap: enabled
            ? () => context.push('/module/${module.id}')
            : null,
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          Text(module.icon, style: const TextStyle(fontSize: 32)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(module.name,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(
                    '${module.wordCount} 词 · ${module.articleCount} 篇文章',
                    style: TextStyle(
                        color: Colors.grey[600], fontSize: 13)),
              ],
            ),
          ),
          learnedAsync.when(
            data: (learned) {
              if (learned > 0) {
                return Text('已学 $learned',
                    style: TextStyle(
                        color: Colors.grey[500], fontSize: 12));
              }
              return Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: enabled
                      ? Theme.of(context)
                          .colorScheme
                          .primary
                          .withAlpha(25)
                      : Colors.grey.withAlpha(25),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(enabled ? '可学习' : '未解锁',
                    style: TextStyle(
                        fontSize: 11,
                        color: enabled
                            ? Theme.of(context).colorScheme.primary
                            : Colors.grey[500])),
              );
            },
            error: (_, __) => const SizedBox(),
            loading: () => const SizedBox(),
          ),
        ]),
      ),
      error: (_, __) => const SizedBox(),
      loading: () => GlassContainer(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          Text(module.icon, style: const TextStyle(fontSize: 32)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(module.name,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(
                    '${module.wordCount} 词 · ${module.articleCount} 篇文章',
                    style: TextStyle(
                        color: Colors.grey[600], fontSize: 13)),
              ],
            ),
          ),
          const SizedBox(width: 24, height: 24,
              child: CircularProgressIndicator(strokeWidth: 2)),
        ]),
      ),
    );
  }
}
