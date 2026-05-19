import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'tables.dart';
import 'daos.dart';

part 'app_database.g.dart';

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'vocab_reader.db'));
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
