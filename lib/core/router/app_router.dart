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

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/onboarding',
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/reading/:articleId',
        builder: (context, state) {
          final articleId = state.pathParameters['articleId']!;
          final scopeType = state.uri.queryParameters['scopeType'] ?? 'stage';
          final scopeId = state.uri.queryParameters['scopeId'] ?? 'CET4';
          return ReadingScreen(
            articleId: articleId,
            scopeType: scopeType,
            scopeId: scopeId,
          );
        },
      ),
      GoRoute(
        path: '/review',
        builder: (context, state) {
          final scopeType = state.uri.queryParameters['scopeType'] ?? 'stage';
          final scopeId = state.uri.queryParameters['scopeId'] ?? 'CET4';
          return ReviewScreen(scopeType: scopeType, scopeId: scopeId);
        },
      ),
      GoRoute(
        path: '/wordbook',
        builder: (context, state) {
          final scopeType = state.uri.queryParameters['scopeType'] ?? 'stage';
          final scopeId = state.uri.queryParameters['scopeId'] ?? 'CET4';
          return WordbookScreen(scopeType: scopeType, scopeId: scopeId);
        },
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/module/:moduleId',
        builder: (context, state) {
          final moduleId = state.pathParameters['moduleId']!;
          return ModuleHomeScreen(moduleId: moduleId);
        },
      ),
    ],
  );
});
