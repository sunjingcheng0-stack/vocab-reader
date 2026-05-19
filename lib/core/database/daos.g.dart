// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daos.dart';

// ignore_for_file: type=lint
mixin _$ArticleDaoMixin on DatabaseAccessor<AppDatabase> {
  $ArticleTableTable get articleTable => attachedDatabase.articleTable;
  $ArticleWordTableTable get articleWordTable =>
      attachedDatabase.articleWordTable;
  $WordTableTable get wordTable => attachedDatabase.wordTable;
}
mixin _$WordDaoMixin on DatabaseAccessor<AppDatabase> {
  $ArticleTableTable get articleTable => attachedDatabase.articleTable;
  $WordTableTable get wordTable => attachedDatabase.wordTable;
  $ArticleWordTableTable get articleWordTable =>
      attachedDatabase.articleWordTable;
}
mixin _$UserDaoMixin on DatabaseAccessor<AppDatabase> {
  $UserWordTableTable get userWordTable => attachedDatabase.userWordTable;
  $ArticleTableTable get articleTable => attachedDatabase.articleTable;
  $WordTableTable get wordTable => attachedDatabase.wordTable;
}
