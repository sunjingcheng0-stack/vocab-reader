import 'entities.dart';

abstract class ArticleRepository {
  Future<List<Article>> getArticlesForScope(ScopeType scopeType, String scopeId);
  Future<Article?> getArticleById(String id);
  Future<int> getReadWordCount(String articleId, ScopeType scopeType, String scopeId);
  Future<int> getArticleCountForScope(ScopeType scopeType, String scopeId);
  Future<bool> isArticleCompleted(String articleId, ScopeType scopeType, String scopeId);
}

abstract class WordRepository {
  Future<Word?> getWordById(String id);
  Future<Word?> findWord(String text, ScopeType scopeType, String scopeId);
  Future<List<String>> getSentenceContexts(String wordId);
  Future<List<Word>> getWordsForArticle(String articleId);
  Future<List<Word>> getWordsByScope(ScopeType scopeType, String scopeId);
  Future<List<Word>> getAllWords();
}

abstract class ReviewRepository {
  Future<List<UserWord>> getDueReviews(ScopeType scopeType, String scopeId);
  Future<int> getDueCount(ScopeType scopeType, String scopeId);
  Future<int> getLearnedWordCount(ScopeType scopeType, String scopeId);
  Future<void> markWordLearned({
    required String wordId,
    required ScopeType scopeType,
    required String scopeId,
    String? sourceArticleId,
  });
  Future<void> processReviewResult({
    required String wordId,
    required ScopeType scopeType,
    required String scopeId,
    required bool remembered,
  });
  Future<List<UserWord>> getUserWordsForScope(
    ScopeType scopeType, String scopeId, {WordStatus? status});
  Future<List<UserWord>> getAllUserWords();
  /// Import all words from CET4/CET6/KAOYAN scopes as user words (idempotent).
  Future<void> batchImportStageWords();
}

abstract class UserRepository {
  Future<UserProfile?> getUserProfile();
  Future<void> saveUserProfile(UserProfile profile);
  Future<void> updateCurrentStage(String stageId);
  Future<void> unlockStage(String stageId);
  Future<void> completeStage(String stageId);
}

abstract class ModuleRepository {
  Future<List<ExtensionModule>> getAllModules();
  Future<List<ExtensionModule>> getEnabledModules();
  Future<bool> isModuleEnabled(String moduleId);
  Future<void> setModuleEnabled(String moduleId, bool enabled);
  Future<int> getLearnedWordCount(String moduleId);
}
