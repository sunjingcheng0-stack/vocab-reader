import 'dart:io';
import 'package:flutter/services.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'tables.dart';
import 'daos.dart';

part 'app_database.g.dart';

/// Checks whether the existing DB looks like a real (pre-populated) database
/// vs. an empty Drift-created one (just schema, no word data).
Future<bool> _isEmptyDb(File file) async {
  // An empty Drift-only DB is ~8KB; our pre-populated DB is ~240KB+
  try {
    final size = await file.length();
    return size < 50000;
  } catch (_) {
    return true;
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'vocab_reader.db'));
    final marker = File('${file.path}.initialized');

    final needsCopy = !await marker.exists() || await _isEmptyDb(file);

    if (needsCopy) {
      if (await file.exists()) {
        for (final ext in ['-wal', '-shm', '-journal']) {
          final f = File('${file.path}$ext');
          if (await f.exists()) await f.delete();
        }
      }
      final assetData =
          await rootBundle.load('assets/database/vocab_reader.db');
      await file.writeAsBytes(assetData.buffer.asUint8List());
      await marker.writeAsString('1');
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
