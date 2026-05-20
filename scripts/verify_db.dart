import 'package:sqlite3/sqlite3.dart';

void main() {
  final db = sqlite3.open('assets/database/vocab_reader.db');
  print('Tables: ${db.select("SELECT name FROM sqlite_master WHERE type='table' ORDER BY name").map((r) => r[0]).join(', ')}');

  final profile = db.select('SELECT * FROM user_profile_table');
  print('User profile rows: ${profile.length}');
  if (profile.isNotEmpty) print('  current_stage: ${profile.first[1]}');

  final modules = db.select('SELECT * FROM user_extension_module_table');
  print('Module toggle rows: ${modules.length}');
  for (final r in modules) {
    print('  ${r[0]}: enabled=${r[1]}');
  }

  final wordCount = db.select('SELECT COUNT(*) FROM word_table')[0][0];
  final articleCount = db.select('SELECT COUNT(*) FROM article_table')[0][0];
  print('Words: $wordCount, Articles: $articleCount');

  db.dispose();
}
