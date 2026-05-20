import 'package:drift/drift.dart';
import '../../domain/entities.dart';
import '../../domain/repositories.dart';
import '../../core/database/app_database.dart';

class UserRepositoryImpl implements UserRepository {
  final AppDatabase _db;

  UserRepositoryImpl(this._db);

  @override
  Future<UserProfile?> getUserProfile() async {
    final rows = await _db.select(_db.userProfileTable).get();
    if (rows.isEmpty) return null;
    final r = rows.first;
    return UserProfile(
      id: r.id,
      currentStage: r.currentStage,
      unlockedStages:
          r.unlockedStages.split(',').where((s) => s.isNotEmpty).toList(),
      completedStages:
          r.completedStages.split(',').where((s) => s.isNotEmpty).toList(),
      createdAt: r.createdAt,
      updatedAt: r.updatedAt,
    );
  }

  @override
  Future<void> saveUserProfile(UserProfile profile) async {
    await _db.into(_db.userProfileTable).insertOnConflictUpdate(
        UserProfileTableCompanion(
          id: Value(profile.id),
          currentStage: Value(profile.currentStage),
          unlockedStages: Value(profile.unlockedStages.join(',')),
          completedStages: Value(profile.completedStages.join(',')),
          createdAt: Value(profile.createdAt),
          updatedAt: Value(profile.updatedAt),
        ));
  }

  @override
  Future<void> updateCurrentStage(String stageId) async {
    final p = await getUserProfile();
    if (p == null) return;
    await saveUserProfile(
        p.copyWith(currentStage: stageId, updatedAt: DateTime.now()));
  }

  @override
  Future<void> unlockStage(String stageId) async {
    final p = await getUserProfile();
    if (p == null) return;
    final list = {...p.unlockedStages, stageId}.toList();
    await saveUserProfile(
        p.copyWith(unlockedStages: list, updatedAt: DateTime.now()));
  }

  @override
  Future<void> completeStage(String stageId) async {
    final p = await getUserProfile();
    if (p == null) return;
    final completed = {...p.completedStages, stageId}.toList();
    final nextStage = _nextStage(stageId);
    final unlocked = {...p.unlockedStages};
    if (nextStage != null) unlocked.add(nextStage);
    await saveUserProfile(p.copyWith(
        completedStages: completed,
        unlockedStages: unlocked.toList(),
        updatedAt: DateTime.now()));
  }

  String? _nextStage(String current) {
    const map = {'CET4': 'CET6', 'CET6': 'KAOYAN'};
    return map[current];
  }
}
