import '../core/database/app_database.dart';
import 'cet4_data.dart';
import 'extension_modules_data.dart';

Future<void> seedDatabase(AppDatabase db) async {
  final existing = await db.select(db.articleTable).get();
  if (existing.isNotEmpty) return;

  for (final m in ExtensionModulesData.modules) {
    await db.into(db.extensionModuleTable).insert(m);
  }

  for (final a in Cet4Data.articles) {
    await db.into(db.articleTable).insert(a);
  }
  for (final w in Cet4Data.words) {
    await db.into(db.wordTable).insert(w);
  }
  for (final aw in Cet4Data.articleWords) {
    await db.into(db.articleWordTable).insert(aw);
  }
}
