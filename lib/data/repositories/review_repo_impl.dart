import 'package:drift/drift.dart';
import '../../domain/entities.dart';
import '../../domain/repositories.dart';
import '../../core/database/app_database.dart';

class ReviewRepositoryImpl implements ReviewRepository {
  final AppDatabase _db;

  ReviewRepositoryImpl(this._db);

  @override
  Future<List<UserWord>> getDueReviews(ScopeType scopeType, String scopeId) async {
    final rows = await _db.userDao.getDueReviews(scopeType.name, scopeId);
    return rows.map(_toUserWord).toList();
  }

  @override
  Future<int> getDueCount(ScopeType scopeType, String scopeId) =>
      _db.userDao.getDueCount(scopeType.name, scopeId);

  @override
  Future<int> getLearnedWordCount(ScopeType scopeType, String scopeId) async {
    final learning = await _db.userDao
        .getWordCountByStatus(scopeType.name, scopeId, 'learning');
    final known = await _db.userDao
        .getWordCountByStatus(scopeType.name, scopeId, 'known');
    final mastered = await _db.userDao
        .getWordCountByStatus(scopeType.name, scopeId, 'mastered');
    return learning + known + mastered;
  }

  @override
  Future<void> markWordLearned({
    required String wordId,
    required ScopeType scopeType,
    required String scopeId,
    String? sourceArticleId,
  }) async {
    final existing =
        await _db.userDao.getUserWord(wordId, scopeType.name, scopeId);
    if (existing != null) return;

    await _db.into(_db.userWordTable).insert(UserWordTableCompanion(
          wordId: Value(wordId),
          scopeType: Value(scopeType.name),
          scopeId: Value(scopeId),
          status: const Value('learning'),
          nextReviewAt: Value(DateTime.now().add(const Duration(days: 1))),
          reviewCount: const Value(0),
          easeFactor: const Value(2.5),
          interval: const Value(1),
          sourceArticleId: Value(sourceArticleId),
          createdAt: Value(DateTime.now()),
        ));
  }

  @override
  Future<void> processReviewResult({
    required String wordId,
    required ScopeType scopeType,
    required String scopeId,
    required bool remembered,
  }) async {
    final existing =
        await _db.userDao.getUserWord(wordId, scopeType.name, scopeId);
    if (existing == null) return;

    double ef = existing.easeFactor;
    int interval = existing.interval;
    int reviewCount = existing.reviewCount + 1;

    if (remembered) {
      if (reviewCount == 1) {
        interval = 1;
      } else if (reviewCount == 2) {
        interval = 3;
      } else {
        interval = (interval * ef).round();
      }
      ef = (ef + 0.15).clamp(1.3, 3.0);
    } else {
      interval = 1;
      ef = (ef - 0.2).clamp(1.3, 3.0);
    }

    final newStatus = remembered && reviewCount >= 3 ? 'mastered' : 'learning';

    await (_db.update(_db.userWordTable)
          ..where((t) =>
              t.wordId.equals(wordId) &
              t.scopeType.equals(scopeType.name) &
              t.scopeId.equals(scopeId)))
        .write(UserWordTableCompanion(
          status: Value(newStatus),
          nextReviewAt: Value(DateTime.now().add(Duration(days: interval))),
          reviewCount: Value(reviewCount),
          easeFactor: Value(ef),
          interval: Value(interval),
          lastReviewedAt: Value(DateTime.now()),
        ));
  }

  @override
  Future<List<UserWord>> getUserWordsForScope(
      ScopeType scopeType, String scopeId,
      {WordStatus? status}) async {
    final rows = await _db.userDao.getUserWordsForScope(scopeType.name, scopeId);
    var result = rows.map(_toUserWord).toList();
    if (status != null) {
      result = result.where((w) => w.status == status).toList();
    }
    return result;
  }

  @override
  Future<List<UserWord>> getAllUserWords() async {
    final rows = await _db.userDao.getAllUserWords();
    return rows.map(_toUserWord).toList();
  }

  @override
  Future<void> batchImportStageWords() async {
    final words = await _db.wordDao.getAllWords();
    await _db.batch((batch) {
      for (final w in words) {
        batch.insert(_db.userWordTable, UserWordTableCompanion(
          wordId: Value(w.id),
          scopeType: Value(w.scopeType),
          scopeId: Value(w.scopeId),
          status: const Value('new_'),
          nextReviewAt: Value(DateTime.now().add(const Duration(days: 1))),
          reviewCount: const Value(0),
          easeFactor: const Value(2.5),
          interval: const Value(1),
          createdAt: Value(DateTime.now()),
        ), mode: InsertMode.insertOrIgnore);
      }
    });
  }

  UserWord _toUserWord(UserWordTableData row) => UserWord(
        wordId: row.wordId,
        scopeType: ScopeType.values.firstWhere((e) => e.name == row.scopeType),
        scopeId: row.scopeId,
        status: _parseStatus(row.status),
        nextReviewAt: row.nextReviewAt,
        reviewCount: row.reviewCount,
        easeFactor: row.easeFactor,
        interval: row.interval,
        lastReviewedAt: row.lastReviewedAt,
        sourceArticleId: row.sourceArticleId,
        createdAt: row.createdAt,
      );

  WordStatus _parseStatus(String s) {
    switch (s) {
      case 'learning':
        return WordStatus.learning;
      case 'known':
        return WordStatus.known;
      case 'mastered':
        return WordStatus.mastered;
      default:
        return WordStatus.new_;
    }
  }
}
