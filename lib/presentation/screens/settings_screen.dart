import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities.dart';
import '../../domain/repositories.dart';
import '../providers.dart';
import '../widgets/glass_theme.dart';
import '../widgets/skeleton_widgets.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moduleRepo = ref.watch(moduleRepositoryProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: const GlassAppBar(title: Text('设置')),
      body: FutureBuilder(
        future: moduleRepo.getAllModules(),
        builder: (context, snapshot) {
          final allModules = snapshot.data as List<ExtensionModule>? ?? [];
          final profileAsync = ref.watch(userProfileProvider);

          return profileAsync.when(
            data: (profile) => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text('📚 学习阶段',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                ...['CET4', 'CET6', 'KAOYAN'].map((stage) => _StageStatusTile(
                      stage: stage,
                      isUnlocked:
                          profile?.unlockedStages.contains(stage) ?? false,
                      isCompleted:
                          profile?.completedStages.contains(stage) ?? false,
                      isCurrent: profile?.currentStage == stage,
                      onTap: profile?.unlockedStages.contains(stage) == true
                          ? () async {
                              await ref
                                  .read(userRepositoryProvider)
                                  .updateCurrentStage(stage);
                              if (context.mounted) {
                                Navigator.of(context).pop();
                              }
                            }
                          : null,
                    )),
                const SizedBox(height: 32),
                const Divider(),
                const SizedBox(height: 16),
                Text('📦 扩展模块',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                ...allModules.map((m) => _ModuleTile(
                      module: m, moduleRepo: moduleRepo)),
                const SizedBox(height: 32),
                const Divider(),
                _ThemeSelector(),
              ],
            ),
            error: (_, __) => const Center(child: Text('加载失败')),
            loading: () => const SettingsScreenSkeleton(),
          );
        },
      ),
    );
  }
}

class _StageStatusTile extends StatelessWidget {
  final String stage;
  final bool isUnlocked;
  final bool isCompleted;
  final bool isCurrent;
  final VoidCallback? onTap;

  const _StageStatusTile({
    required this.stage,
    required this.isUnlocked,
    required this.isCompleted,
    required this.isCurrent,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final label = stage == 'CET4'
        ? '英语四级'
        : stage == 'CET6'
            ? '英语六级'
            : '考研英语';
    final icon = isCompleted ? '✅' : isUnlocked ? '📖' : '🔒';
    final status = isCurrent
        ? '· 进行中'
        : isCompleted
            ? '· 已完成'
            : isUnlocked
                ? '· 已解锁'
                : '· 未解锁';
    return GlassContainer(
      width: double.infinity,
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600)),
                Text(status,
                    style: TextStyle(
                        fontSize: 13,
                        color: isCurrent
                            ? Theme.of(context).colorScheme.primary
                            : Colors.grey[600])),
              ],
            ),
          ),
          if (isUnlocked && !isCurrent)
            const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}

class _ModuleTile extends ConsumerStatefulWidget {
  final ExtensionModule module;
  final ModuleRepository moduleRepo;

  const _ModuleTile({required this.module, required this.moduleRepo});

  @override
  ConsumerState<_ModuleTile> createState() => _ModuleTileState();
}

class _ModuleTileState extends ConsumerState<_ModuleTile> {
  bool? _enabled;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() async {
    try {
      final e = await widget.moduleRepo.isModuleEnabled(widget.module.id);
      if (mounted) setState(() => _enabled = e);
    } catch (_) {
      if (mounted) setState(() => _enabled = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final enabled = _enabled ?? false;
    return GlassContainer(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: SwitchListTile(
        title: Text('${widget.module.icon} ${widget.module.name}'),
        subtitle: Text(
            '${widget.module.wordCount} 词 · ${widget.module.articleCount} 篇文章'),
        value: enabled,
        onChanged: (v) async {
          setState(() => _enabled = v);
          try {
            await widget.moduleRepo.setModuleEnabled(widget.module.id, v);
          } catch (e) {
            if (mounted) {
              setState(() => _enabled = !v);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('保存失败: $e')),
              );
            }
          }
        },
      ),
    );
  }
}

class _ThemeSelector extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentMode = ref.watch(themeModeProvider);
    final theme = Theme.of(context);

    String label;
    IconData icon;
    switch (currentMode) {
      case AppThemeMode.light:
        label = '浅色';
        icon = Icons.light_mode;
      case AppThemeMode.dark:
        label = '深色';
        icon = Icons.dark_mode;
      case AppThemeMode.paper:
        label = '纸质护眼';
        icon = Icons.auto_stories;
    }

    return GlassContainer(
      width: double.infinity,
      onTap: () => _showPicker(context, ref, currentMode),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(children: [
        const Icon(Icons.palette),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('主题',
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 2),
              Row(children: [
                Icon(icon, size: 16, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text(label,
                    style: TextStyle(
                        fontSize: 13, color: Colors.grey[500])),
              ]),
            ],
          ),
        ),
        const Icon(Icons.chevron_right, color: Colors.grey),
      ]),
    );
  }

  void _showPicker(BuildContext context, WidgetRef ref, AppThemeMode current) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            Text('选择主题', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            ...AppThemeMode.values.map((mode) {
              String name;
              IconData iconData;
              switch (mode) {
                case AppThemeMode.light:
                  name = '浅色';
                  iconData = Icons.light_mode;
                case AppThemeMode.dark:
                  name = '深色';
                  iconData = Icons.dark_mode;
                case AppThemeMode.paper:
                  name = '纸质护眼';
                  iconData = Icons.auto_stories;
              }
              return ListTile(
                leading: Icon(iconData),
                title: Text(name),
                trailing: mode == current
                    ? Icon(Icons.check, color: Theme.of(context).colorScheme.primary)
                    : null,
                onTap: () {
                  ref.read(themeModeProvider.notifier).setMode(mode);
                  Navigator.of(ctx).pop();
                },
              );
            }),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
