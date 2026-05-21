import 'dart:io';
import 'package:flutter/services.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'tables.dart';
import 'daos.dart';

part 'app_database.g.dart';

/// Bump this when the bundled DB is updated to force re-copy on next launch.
const _dbVersion = 4;

/// Checks whether the existing DB is outdated or too small (schema-only).
Future<bool> _shouldReplaceDb(File file, File marker) async {
  if (!await marker.exists()) return true;
  try {
    // Check version marker
    final markerContent = await marker.readAsString();
    final version = int.tryParse(markerContent.trim());
    if (version == null || version < _dbVersion) return true;
    // Check file size (empty Drift-only DB is ~8KB; our real DB is ~6MB)
    final size = await file.length();
    if (size < 1024 * 1024) return true; // < 1MB → too small
    return false;
  } catch (_) {
    return true;
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'vocab_reader.db'));
    final marker = File('${file.path}.marker');

    if (await _shouldReplaceDb(file, marker)) {
      for (final ext in ['', '-wal', '-shm', '-journal']) {
        final f = File('${file.path}$ext');
        if (await f.exists()) await f.delete();
      }
      final assetData =
          await rootBundle.load('assets/database/vocab_reader.db');
      await file.writeAsBytes(assetData.buffer.asUint8List());
      await marker.writeAsString('$_dbVersion');
    }

    return NativeDatabase(file);
  });
}

@DriftDatabase(
  tables: [
    UserProfileTable,
    ExtensionModuleTable,
    UserExtensionModuleTable,
    ArticleTable,
    WordTable,
    ArticleWordTable,
    UserWordTable,
  ],
  daos: [ArticleDao, WordDao, UserDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}
