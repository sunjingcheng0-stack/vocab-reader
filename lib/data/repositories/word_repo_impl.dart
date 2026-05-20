import '../../domain/entities.dart';
import '../../domain/repositories.dart';
import '../../core/database/app_database.dart';

class WordRepositoryImpl implements WordRepository {
  final AppDatabase _db;

  WordRepositoryImpl(this._db);

  @override
  Future<Word?> getWordById(String id) async {
    final row = await _db.wordDao.getWordById(id);
    if (row == null) return null;
    return _toWord(row);
  }

  @override
  Future<List<String>> getSentenceContexts(String wordId) async {
    return _db.wordDao.getSentenceContexts(wordId);
  }

  @override
  Future<Word?> findWord(String text, ScopeType scopeType, String scopeId) async {
    // Search within the current scope first
    var row = await _db.wordDao.findWord(text, scopeType.name, scopeId);
    // Fallback: search across all scopes
    row ??= await _db.wordDao.findWordAnyScope(text);
    if (row == null) return null;
    return _toWord(row);
  }

  @override
  Future<List<Word>> getWordsForArticle(String articleId) async {
    final rows = await _db.wordDao.getWordsForArticle(articleId);
    return rows.map(_toWord).toList();
  }

  @override
  Future<List<Word>> getWordsByScope(ScopeType scopeType, String scopeId) async {
    final rows = await _db.wordDao.getWordsByScope(scopeType.name, scopeId);
    return rows.map(_toWord).toList();
  }

  @override
  Future<List<Word>> getAllWords() async {
    final rows = await _db.wordDao.getAllWords();
    return rows.map(_toWord).toList();
  }

  Word _toWord(WordTableData row) => Word(
        id: row.id,
        word: row.word,
        phonetic: row.phonetic,
        pos: row.pos,
        definition: row.definition,
        etymology: row.etymology,
        collocation: row.collocation,
        scopeType: row.scopeType == 'stage' ? ScopeType.stage : ScopeType.module,
        scopeId: row.scopeId,
      );
}
