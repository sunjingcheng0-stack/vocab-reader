import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/onboarding_screen.dart';
import '../../presentation/screens/home_screen.dart';
import '../../presentation/screens/reading_screen.dart';
import '../../presentation/screens/review_screen.dart';
import '../../presentation/screens/wordbook_screen.dart';
import '../../presentation/screens/settings_screen.dart';
import '../../presentation/screens/module_home_screen.dart';
import '../../presentation/screens/module_list_screen.dart';
import '../../presentation/widgets/liquid_glass_nav_bar.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

/// Builds a GoRoute with a slide transition (350ms, easeInOutCubic).
GoRoute _slideRoute(
  String path,
  Widget Function(BuildContext, GoRouterState) buildChild, {
  bool fullScreen = false,
}) {
  return GoRoute(
    path: path,
    parentNavigatorKey: fullScreen ? _rootNavigatorKey : null,
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: buildChild(context, state),
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.25, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOutCubic,
        )),
        child: child,
      ),
      transitionDuration: const Duration(milliseconds: 350),
    ),
  );
}

/// Builds a GoRoute with a fade transition (400ms).
GoRoute _fadeRoute(
  String path,
  Widget Function(BuildContext, GoRouterState) buildChild,
) {
  return GoRoute(
    path: path,
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: buildChild(context, state),
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          FadeTransition(opacity: animation, child: child),
      transitionDuration: const Duration(milliseconds: 400),
    ),
  );
}

/// 带 Liquid Glass 导航栏的脚手架
class ScaffoldWithNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
        child: LiquidGlassNavBar(
          currentIndex: navigationShell.currentIndex,
          onTap: (index) => navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          ),
          items: const [
            LiquidGlassNavItem(icon: Icons.home_outlined, label: '首页'),
            LiquidGlassNavItem(icon: Icons.replay_outlined, label: '复习'),
            LiquidGlassNavItem(icon: Icons.book_outlined, label: '单词本'),
            LiquidGlassNavItem(icon: Icons.extension_outlined, label: '模块'),
            LiquidGlassNavItem(icon: Icons.settings_outlined, label: '设置'),
          ],
        ),
      ),
    );
  }
}

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/onboarding',
    routes: [
      _fadeRoute('/onboarding', (context, state) => const OnboardingScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              _fadeRoute('/home', (context, state) => const HomeScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _slideRoute('/review', (context, state) {
                final scopeType =
                    state.uri.queryParameters['scopeType'] ?? 'stage';
                final scopeId =
                    state.uri.queryParameters['scopeId'] ?? 'CET4';
                return ReviewScreen(
                    scopeType: scopeType, scopeId: scopeId);
              }),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _slideRoute(
                  '/wordbook', (context, state) => const WordbookScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _slideRoute(
                  '/module', (context, state) => const ModuleListScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              _slideRoute(
                  '/settings', (context, state) => const SettingsScreen()),
            ],
          ),
        ],
      ),
      _slideRoute('/reading/:articleId', (context, state) {
        final articleId = state.pathParameters['articleId']!;
        final scopeType =
            state.uri.queryParameters['scopeType'] ?? 'stage';
        final scopeId =
            state.uri.queryParameters['scopeId'] ?? 'CET4';
        return ReadingScreen(
          articleId: articleId,
          scopeType: scopeType,
          scopeId: scopeId,
        );
      }, fullScreen: true),
      _slideRoute('/module/:moduleId', (context, state) {
        final moduleId = state.pathParameters['moduleId']!;
        return ModuleHomeScreen(moduleId: moduleId);
      }, fullScreen: true),
    ],
  );
});
