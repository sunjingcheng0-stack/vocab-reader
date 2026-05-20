import 'package:drift/drift.dart';
import '../../domain/entities.dart';
import '../../domain/repositories.dart';
import '../../core/database/app_database.dart';

class ModuleRepositoryImpl implements ModuleRepository {
  final AppDatabase _db;

  ModuleRepositoryImpl(this._db);

  @override
  Future<List<ExtensionModule>> getAllModules() async {
    final rows = await _db.select(_db.extensionModuleTable).get();
    return rows
        .map((r) => ExtensionModule(
              id: r.id,
              name: r.name,
              description: r.description,
              icon: r.icon,
              wordCount: r.wordCount,
              articleCount: r.articleCount,
            ))
        .toList();
  }

  @override
  Future<List<ExtensionModule>> getEnabledModules() async {
    final enabledRows = await (_db.select(_db.userExtensionModuleTable)
          ..where((t) => t.enabled.equals(1)))
        .get();
    if (enabledRows.isEmpty) return [];
    final moduleIds = enabledRows.map((r) => r.moduleId).toList();
    final modules = await _db.select(_db.extensionModuleTable).get();
    return modules
        .where((m) => moduleIds.contains(m.id))
        .map((r) => ExtensionModule(
              id: r.id,
              name: r.name,
              description: r.description,
              icon: r.icon,
              wordCount: r.wordCount,
              articleCount: r.articleCount,
            ))
        .toList();
  }

  @override
  Future<bool> isModuleEnabled(String moduleId) async {
    final row = await (_db.select(_db.userExtensionModuleTable)
          ..where((t) => t.moduleId.equals(moduleId)))
        .getSingleOrNull();
    return row?.enabled == 1;
  }

  @override
  Future<void> setModuleEnabled(String moduleId, bool enabled) async {
    await _db.into(_db.userExtensionModuleTable).insertOnConflictUpdate(
        UserExtensionModuleTableCompanion(
          moduleId: Value(moduleId),
          enabled: Value(enabled ? 1 : 0),
          unlockedAt: Value(DateTime.now()),
        ));
  }

  @override
  Future<int> getLearnedWordCount(String moduleId) async {
    final learning = await _db.userDao
        .getWordCountByStatus('module', moduleId, 'learning');
    final mastered = await _db.userDao
        .getWordCountByStatus('module', moduleId, 'mastered');
    return learning + mastered;
  }
}
