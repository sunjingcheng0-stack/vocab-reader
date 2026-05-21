import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/database/app_database.dart';
import '../domain/entities.dart';
import '../domain/repositories.dart';
import '../data/repositories/article_repo_impl.dart';
import '../data/repositories/word_repo_impl.dart';
import '../data/repositories/review_repo_impl.dart';
import '../data/repositories/user_repo_impl.dart';
import '../data/repositories/module_repo_impl.dart';

enum AppThemeMode { light, dark, paper }

final sharedPreferencesProvider =
    Provider<SharedPreferences>((ref) => throw UnimplementedError());

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, AppThemeMode>(
    (ref) => ThemeModeNotifier(ref.watch(sharedPreferencesProvider)));

class ThemeModeNotifier extends StateNotifier<AppThemeMode> {
  final SharedPreferences _prefs;
  ThemeModeNotifier(this._prefs)
      : super(_load(_prefs));

  static AppThemeMode _load(SharedPreferences prefs) {
    final val = prefs.getString('themeMode') ?? 'light';
    return AppThemeMode.values.firstWhere(
        (e) => e.name == val,
        orElse: () => AppThemeMode.light);
  }

  void setMode(AppThemeMode mode) {
    state = mode;
    _prefs.setString('themeMode', mode.name);
  }
}

final databaseProvider = Provider<AppDatabase>((ref) => AppDatabase());

final userProfileProvider =
    FutureProvider.autoDispose<UserProfile?>((ref) {
  return ref.watch(userRepositoryProvider).getUserProfile().catchError((e) {
    print('ERROR userProfileProvider: $e');
    throw e;
  });
});

final articleRepositoryProvider = Provider<ArticleRepository>(
    (ref) => ArticleRepositoryImpl(ref.watch(databaseProvider)));

final wordRepositoryProvider = Provider<WordRepository>(
    (ref) => WordRepositoryImpl(ref.watch(databaseProvider)));

final reviewRepositoryProvider = Provider<ReviewRepository>(
    (ref) => ReviewRepositoryImpl(ref.watch(databaseProvider)));

final userRepositoryProvider = Provider<UserRepository>(
    (ref) => UserRepositoryImpl(ref.watch(databaseProvider)));

final moduleRepositoryProvider = Provider<ModuleRepository>(
    (ref) => ModuleRepositoryImpl(ref.watch(databaseProvider)));

final allModulesProvider =
    FutureProvider.autoDispose<List<ExtensionModule>>((ref) {
  return ref.watch(moduleRepositoryProvider).getAllModules();
});

final moduleEnabledProvider =
    FutureProvider.autoDispose.family<bool, String>((ref, moduleId) {
  return ref.watch(moduleRepositoryProvider).isModuleEnabled(moduleId);
});

final moduleLearnedCountProvider =
    FutureProvider.autoDispose.family<int, String>((ref, moduleId) {
  return ref.watch(moduleRepositoryProvider).getLearnedWordCount(moduleId);
});

final moduleDueCountProvider =
    FutureProvider.autoDispose.family<int, String>((ref, moduleId) {
  return ref.watch(reviewRepositoryProvider).getDueCount(ScopeType.module, moduleId);
});

final moduleArticlesProvider =
    FutureProvider.autoDispose.family<List<Article>, String>((ref, moduleId) {
  return ref.watch(articleRepositoryProvider).getArticlesForScope(ScopeType.module, moduleId);
});
