import 'package:drift/drift.dart';

class UserProfileTable extends Table {
  TextColumn get id => text()();
  TextColumn get currentStage => text()();
  TextColumn get unlockedStages => text()();
  TextColumn get completedStages => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class ExtensionModuleTable extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get icon => text()();
  IntColumn get wordCount => integer()();
  IntColumn get articleCount => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class UserExtensionModuleTable extends Table {
  TextColumn get moduleId => text()();
  IntColumn get enabled => integer()();
  DateTimeColumn get unlockedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {moduleId};
}

class ArticleTable extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get scopeType => text()();
  TextColumn get scopeId => text()();
  TextColumn get content => text()();
  IntColumn get estimatedWords => integer()();
  IntColumn get dayNumber => integer()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class WordTable extends Table {
  TextColumn get id => text()();
  TextColumn get word => text()();
  TextColumn get phonetic => text()();
  TextColumn get pos => text()();
  TextColumn get definition => text()();
  TextColumn get etymology => text().nullable()();
  TextColumn get collocation => text().nullable()();
  TextColumn get scopeType => text()();
  TextColumn get scopeId => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class ArticleWordTable extends Table {
  TextColumn get articleId => text()();
  TextColumn get wordId => text()();
  IntColumn get orderInArticle => integer()();
  TextColumn get sentenceContext => text()();

  @override
  Set<Column> get primaryKey => {articleId, wordId};
}

class UserWordTable extends Table {
  TextColumn get wordId => text()();
  TextColumn get scopeType => text()();
  TextColumn get scopeId => text()();
  TextColumn get status => text()();
  DateTimeColumn get nextReviewAt => dateTime()();
  IntColumn get reviewCount => integer()();
  RealColumn get easeFactor => real()();
  IntColumn get interval => integer()();
  DateTimeColumn get lastReviewedAt => dateTime().nullable()();
  TextColumn get sourceArticleId => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {wordId, scopeType, scopeId};
}
