import 'package:drift/drift.dart';
import 'tables.dart';
import 'app_database.dart';

part 'daos.g.dart';

@DriftAccessor(tables: [
  ArticleTable,
  ArticleWordTable,
  WordTable,
])
class ArticleDao extends DatabaseAccessor<AppDatabase> with _$ArticleDaoMixin {
  ArticleDao(super.db);

  Future<List<ArticleTableData>> getArticlesForScope(
      String scopeType, String scopeId) {
    return (select(articleTable)
          ..where((t) =>
              t.scopeType.equals(scopeType) & t.scopeId.equals(scopeId))
          ..orderBy([(t) => OrderingTerm(expression: t.dayNumber)]))
        .get();
  }

  Future<ArticleTableData?> getArticleById(String id) {
    return (select(articleTable)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<int> getArticleCountForScope(String scopeType, String scopeId) {
    return (select(articleTable)
          ..where((t) =>
              t.scopeType.equals(scopeType) & t.scopeId.equals(scopeId)))
        .get()
        .then((r) => r.length);
  }

  Future<List<ArticleWordTableData>> getArticleWords(String articleId) {
    return (select(articleWordTable)
          ..where((t) => t.articleId.equals(articleId))
          ..orderBy([(t) => OrderingTerm(expression: t.orderInArticle)]))
        .get();
  }
}

@DriftAccessor(tables: [
  ArticleTable,
  WordTable,
  ArticleWordTable,
])
class WordDao extends DatabaseAccessor<AppDatabase> with _$WordDaoMixin {
  WordDao(super.db);

  Future<WordTableData?> getWordById(String id) {
    return (select(wordTable)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<WordTableData?> findWord(
      String text, String scopeType, String scopeId) {
    return (select(wordTable)
          ..where((t) =>
              t.word.lower().equals(text.toLowerCase()) &
              t.scopeType.equals(scopeType) &
              t.scopeId.equals(scopeId)))
        .getSingleOrNull();
  }

  Future<WordTableData?> findWordAnyScope(String text) {
    return (select(wordTable)
          ..where((t) => t.word.lower().equals(text.toLowerCase()))
          ..limit(1))
        .getSingleOrNull();
  }

  Future<List<WordTableData>> getWordsForArticle(String articleId) async {
    final rows = await (select(articleWordTable)
          ..where((t) => t.articleId.equals(articleId))
          ..orderBy([(t) => OrderingTerm(expression: t.orderInArticle)]))
        .get();
    if (rows.isEmpty) return [];
    final wordIds = rows.map((r) => r.wordId).toList();
    return (select(wordTable)..where((t) => t.id.isIn(wordIds))).get();
  }

  Future<List<WordTableData>> getWordsByScope(
      String scopeType, String scopeId) {
    return (select(wordTable)
          ..where((t) =>
              t.scopeType.equals(scopeType) & t.scopeId.equals(scopeId)))
        .get();
  }

  Future<List<WordTableData>> getAllWords() {
    return select(wordTable).get();
  }

  Future<List<String>> getSentenceContexts(String wordId) async {
    final rows = (select(articleWordTable)
          ..where((t) => t.wordId.equals(wordId))
          ..orderBy([(t) => OrderingTerm(expression: t.orderInArticle)]))
        .get();
    return (await rows).map((r) => r.sentenceContext).toList();
  }
}

@DriftAccessor(tables: [
  UserWordTable,
  ArticleTable,
  WordTable,
])
class UserDao extends DatabaseAccessor<AppDatabase> with _$UserDaoMixin {
  UserDao(super.db);

  Future<List<UserWordTableData>> getDueReviews(
      String scopeType, String scopeId) {
    final now = DateTime.now();
    return (select(userWordTable)
          ..where((t) =>
              t.scopeType.equals(scopeType) &
              t.scopeId.equals(scopeId) &
              t.nextReviewAt.isSmallerOrEqual(Variable(now)) &
              t.status.equals('mastered').not())
          ..orderBy([(t) => OrderingTerm(expression: t.nextReviewAt)]))
        .get();
  }

  Future<int> getDueCount(String scopeType, String scopeId) {
    return getDueReviews(scopeType, scopeId).then((r) => r.length);
  }

  Future<int> getWordCountByStatus(
      String scopeType, String scopeId, String status) {
    return (select(userWordTable)
          ..where((t) =>
              t.scopeType.equals(scopeType) &
              t.scopeId.equals(scopeId) &
              t.status.equals(status)))
        .get()
        .then((r) => r.length);
  }

  Future<UserWordTableData?> getUserWord(
      String wordId, String scopeType, String scopeId) {
    return (select(userWordTable)
          ..where((t) =>
              t.wordId.equals(wordId) &
              t.scopeType.equals(scopeType) &
              t.scopeId.equals(scopeId)))
        .getSingleOrNull();
  }

  Future<List<UserWordTableData>> getUserWordsForScope(
      String scopeType, String scopeId) {
    return (select(userWordTable)
          ..where((t) =>
              t.scopeType.equals(scopeType) & t.scopeId.equals(scopeId))
          ..orderBy([(t) => OrderingTerm(expression: t.nextReviewAt)]))
        .get();
  }

  Future<List<UserWordTableData>> getAllUserWords() {
    return (select(userWordTable)
          ..orderBy([(t) => OrderingTerm(expression: t.nextReviewAt)]))
        .get();
  }
}
