enum ScopeType { stage, module }

enum WordStatus { new_, learning, known, mastered }

class UserProfile {
  final String id;
  final String currentStage;
  final List<String> unlockedStages;
  final List<String> completedStages;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserProfile({
    required this.id,
    required this.currentStage,
    required this.unlockedStages,
    required this.completedStages,
    required this.createdAt,
    required this.updatedAt,
  });

  UserProfile copyWith({
    String? currentStage,
    List<String>? unlockedStages,
    List<String>? completedStages,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id,
      currentStage: currentStage ?? this.currentStage,
      unlockedStages: unlockedStages ?? this.unlockedStages,
      completedStages: completedStages ?? this.completedStages,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ExtensionModule {
  final String id;
  final String name;
  final String description;
  final String icon;
  final int wordCount;
  final int articleCount;

  const ExtensionModule({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.wordCount,
    required this.articleCount,
  });
}

class Article {
  final String id;
  final String title;
  final ScopeType scopeType;
  final String scopeId;
  final String content;
  final int estimatedWords;
  final int dayNumber;
  final DateTime createdAt;

  const Article({
    required this.id,
    required this.title,
    required this.scopeType,
    required this.scopeId,
    required this.content,
    required this.estimatedWords,
    required this.dayNumber,
    required this.createdAt,
  });
}

class Word {
  final String id;
  final String word;
  final String phonetic;
  final String pos;
  final String definition;
  final String? etymology;
  final String? collocation;
  final ScopeType scopeType;
  final String scopeId;

  const Word({
    required this.id,
    required this.word,
    required this.phonetic,
    required this.pos,
    required this.definition,
    this.etymology,
    this.collocation,
    required this.scopeType,
    required this.scopeId,
  });
}

class ArticleWord {
  final String articleId;
  final String wordId;
  final int orderInArticle;
  final String sentenceContext;

  const ArticleWord({
    required this.articleId,
    required this.wordId,
    required this.orderInArticle,
    required this.sentenceContext,
  });
}

class UserWord {
  final String wordId;
  final ScopeType scopeType;
  final String scopeId;
  final WordStatus status;
  final DateTime nextReviewAt;
  final int reviewCount;
  final double easeFactor;
  final int interval;
  final DateTime? lastReviewedAt;
  final String? sourceArticleId;
  final DateTime createdAt;

  const UserWord({
    required this.wordId,
    required this.scopeType,
    required this.scopeId,
    required this.status,
    required this.nextReviewAt,
    required this.reviewCount,
    required this.easeFactor,
    required this.interval,
    this.lastReviewedAt,
    this.sourceArticleId,
    required this.createdAt,
  });

  UserWord copyWith({
    WordStatus? status,
    DateTime? nextReviewAt,
    int? reviewCount,
    double? easeFactor,
    int? interval,
    DateTime? lastReviewedAt,
  }) {
    return UserWord(
      wordId: wordId,
      scopeType: scopeType,
      scopeId: scopeId,
      status: status ?? this.status,
      nextReviewAt: nextReviewAt ?? this.nextReviewAt,
      reviewCount: reviewCount ?? this.reviewCount,
      easeFactor: easeFactor ?? this.easeFactor,
      interval: interval ?? this.interval,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      sourceArticleId: sourceArticleId,
      createdAt: createdAt,
    );
  }
}
