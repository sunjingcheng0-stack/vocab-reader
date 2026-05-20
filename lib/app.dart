import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'presentation/providers.dart';
import 'presentation/widgets/glass_theme.dart';

class VocabReaderApp extends ConsumerWidget {
  const VocabReaderApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);

    ThemeData? theme;
    ThemeData? darkTheme;
    ThemeMode mode;

    switch (themeMode) {
      case AppThemeMode.light:
        theme = AppTheme.light;
        darkTheme = AppTheme.dark;
        mode = ThemeMode.light;
      case AppThemeMode.dark:
        theme = AppTheme.light;
        darkTheme = AppTheme.dark;
        mode = ThemeMode.dark;
      case AppThemeMode.paper:
        theme = AppTheme.paper;
        darkTheme = AppTheme.dark;
        mode = ThemeMode.light;
    }

    return MaterialApp.router(
      title: 'VocabReader',
      theme: theme,
      darkTheme: darkTheme,
      themeMode: mode,
      routerConfig: router,
      builder: (context, child) {
        if (themeMode == AppThemeMode.paper) {
          return Stack(
            children: [
              child ?? const SizedBox(),
              const PaperTexture(),
            ],
          );
        }
        return child ?? const SizedBox();
      },
    );
  }
}
