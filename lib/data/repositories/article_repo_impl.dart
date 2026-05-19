import '../../domain/entities.dart';
import '../../domain/repositories.dart';
import '../../core/database/app_database.dart';

class ArticleRepositoryImpl implements ArticleRepository {
  final AppDatabase _db;

  ArticleRepositoryImpl(this._db);

  @override
  Future<List<Article>> getArticlesForScope(ScopeType scopeType, String scopeId) async {
    final rows = await _db.articleDao.getArticlesForScope(scopeType.name, scopeId);
    return rows.map(_toArticle).toList();
  }

  @override
  Future<Article?> getArticleById(String id) async {
    final row = await _db.articleDao.getArticleById(id);
    return row != null ? _toArticle(row) : null;
  }

  @override
  Future<int> getReadWordCount(String articleId, ScopeType scopeType, String scopeId) async {
    final words = await _db.wordDao.getWordsForArticle(articleId);
    int count = 0;
    for (final w in words) {
      final uw = await _db.userDao.getUserWord(w.id, scopeType.name, scopeId);
      if (uw != null) count++;
    }
    return count;
  }

  @override
  Future<int> getArticleCountForScope(ScopeType scopeType, String scopeId) =>
      _db.articleDao.getArticleCountForScope(scopeType.name, scopeId);

  @override
  Future<bool> isArticleCompleted(String articleId, ScopeType scopeType, String scopeId) async {
    final words = await _db.wordDao.getWordsForArticle(articleId);
    if (words.isEmpty) return true;
    int learned = 0;
    for (final w in words) {
      final uw = await _db.userDao.getUserWord(w.id, scopeType.name, scopeId);
      if (uw != null) learned++;
    }
    return learned >= words.length;
  }

  Article _toArticle(ArticleTableData row) => Article(
        id: row.id,
        title: row.title,
        scopeType: ScopeType.values.firstWhere((e) => e.name == row.scopeType),
        scopeId: row.scopeId,
        content: row.content,
        estimatedWords: row.estimatedWords,
        dayNumber: row.dayNumber,
        createdAt: row.createdAt,
      );
}
