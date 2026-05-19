import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/database/app_database.dart';
import '../domain/repositories.dart';
import '../data/repositories/article_repo_impl.dart';
import '../data/repositories/word_repo_impl.dart';
import '../data/repositories/review_repo_impl.dart';
import '../data/repositories/user_repo_impl.dart';
import '../data/repositories/module_repo_impl.dart';

final databaseProvider = Provider<AppDatabase>((ref) => AppDatabase());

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
