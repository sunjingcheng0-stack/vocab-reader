// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UserProfileTableTable extends UserProfileTable
    with TableInfo<$UserProfileTableTable, UserProfileTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfileTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentStageMeta = const VerificationMeta(
    'currentStage',
  );
  @override
  late final GeneratedColumn<String> currentStage = GeneratedColumn<String>(
    'current_stage',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unlockedStagesMeta = const VerificationMeta(
    'unlockedStages',
  );
  @override
  late final GeneratedColumn<String> unlockedStages = GeneratedColumn<String>(
    'unlocked_stages',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedStagesMeta = const VerificationMeta(
    'completedStages',
  );
  @override
  late final GeneratedColumn<String> completedStages = GeneratedColumn<String>(
    'completed_stages',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    currentStage,
    unlockedStages,
    completedStages,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profile_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfileTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('current_stage')) {
      context.handle(
        _currentStageMeta,
        currentStage.isAcceptableOrUnknown(
          data['current_stage']!,
          _currentStageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentStageMeta);
    }
    if (data.containsKey('unlocked_stages')) {
      context.handle(
        _unlockedStagesMeta,
        unlockedStages.isAcceptableOrUnknown(
          data['unlocked_stages']!,
          _unlockedStagesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unlockedStagesMeta);
    }
    if (data.containsKey('completed_stages')) {
      context.handle(
        _completedStagesMeta,
        completedStages.isAcceptableOrUnknown(
          data['completed_stages']!,
          _completedStagesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedStagesMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfileTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfileTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      currentStage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}current_stage'],
      )!,
      unlockedStages: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unlocked_stages'],
      )!,
      completedStages: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}completed_stages'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserProfileTableTable createAlias(String alias) {
    return $UserProfileTableTable(attachedDatabase, alias);
  }
}

class UserProfileTableData extends DataClass
    implements Insertable<UserProfileTableData> {
  final String id;
  final String currentStage;
  final String unlockedStages;
  final String completedStages;
  final DateTime createdAt;
  final DateTime updatedAt;
  const UserProfileTableData({
    required this.id,
    required this.currentStage,
    required this.unlockedStages,
    required this.completedStages,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['current_stage'] = Variable<String>(currentStage);
    map['unlocked_stages'] = Variable<String>(unlockedStages);
    map['completed_stages'] = Variable<String>(completedStages);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserProfileTableCompanion toCompanion(bool nullToAbsent) {
    return UserProfileTableCompanion(
      id: Value(id),
      currentStage: Value(currentStage),
      unlockedStages: Value(unlockedStages),
      completedStages: Value(completedStages),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserProfileTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfileTableData(
      id: serializer.fromJson<String>(json['id']),
      currentStage: serializer.fromJson<String>(json['currentStage']),
      unlockedStages: serializer.fromJson<String>(json['unlockedStages']),
      completedStages: serializer.fromJson<String>(json['completedStages']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'currentStage': serializer.toJson<String>(currentStage),
      'unlockedStages': serializer.toJson<String>(unlockedStages),
      'completedStages': serializer.toJson<String>(completedStages),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserProfileTableData copyWith({
    String? id,
    String? currentStage,
    String? unlockedStages,
    String? completedStages,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => UserProfileTableData(
    id: id ?? this.id,
    currentStage: currentStage ?? this.currentStage,
    unlockedStages: unlockedStages ?? this.unlockedStages,
    completedStages: completedStages ?? this.completedStages,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserProfileTableData copyWithCompanion(UserProfileTableCompanion data) {
    return UserProfileTableData(
      id: data.id.present ? data.id.value : this.id,
      currentStage: data.currentStage.present
          ? data.currentStage.value
          : this.currentStage,
      unlockedStages: data.unlockedStages.present
          ? data.unlockedStages.value
          : this.unlockedStages,
      completedStages: data.completedStages.present
          ? data.completedStages.value
          : this.completedStages,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileTableData(')
          ..write('id: $id, ')
          ..write('currentStage: $currentStage, ')
          ..write('unlockedStages: $unlockedStages, ')
          ..write('completedStages: $completedStages, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    currentStage,
    unlockedStages,
    completedStages,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfileTableData &&
          other.id == this.id &&
          other.currentStage == this.currentStage &&
          other.unlockedStages == this.unlockedStages &&
          other.completedStages == this.completedStages &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserProfileTableCompanion extends UpdateCompanion<UserProfileTableData> {
  final Value<String> id;
  final Value<String> currentStage;
  final Value<String> unlockedStages;
  final Value<String> completedStages;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserProfileTableCompanion({
    this.id = const Value.absent(),
    this.currentStage = const Value.absent(),
    this.unlockedStages = const Value.absent(),
    this.completedStages = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProfileTableCompanion.insert({
    required String id,
    required String currentStage,
    required String unlockedStages,
    required String completedStages,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       currentStage = Value(currentStage),
       unlockedStages = Value(unlockedStages),
       completedStages = Value(completedStages),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<UserProfileTableData> custom({
    Expression<String>? id,
    Expression<String>? currentStage,
    Expression<String>? unlockedStages,
    Expression<String>? completedStages,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (currentStage != null) 'current_stage': currentStage,
      if (unlockedStages != null) 'unlocked_stages': unlockedStages,
      if (completedStages != null) 'completed_stages': completedStages,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProfileTableCompanion copyWith({
    Value<String>? id,
    Value<String>? currentStage,
    Value<String>? unlockedStages,
    Value<String>? completedStages,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserProfileTableCompanion(
      id: id ?? this.id,
      currentStage: currentStage ?? this.currentStage,
      unlockedStages: unlockedStages ?? this.unlockedStages,
      completedStages: completedStages ?? this.completedStages,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (currentStage.present) {
      map['current_stage'] = Variable<String>(currentStage.value);
    }
    if (unlockedStages.present) {
      map['unlocked_stages'] = Variable<String>(unlockedStages.value);
    }
    if (completedStages.present) {
      map['completed_stages'] = Variable<String>(completedStages.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileTableCompanion(')
          ..write('id: $id, ')
          ..write('currentStage: $currentStage, ')
          ..write('unlockedStages: $unlockedStages, ')
          ..write('completedStages: $completedStages, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExtensionModuleTableTable extends ExtensionModuleTable
    with TableInfo<$ExtensionModuleTableTable, ExtensionModuleTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExtensionModuleTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wordCountMeta = const VerificationMeta(
    'wordCount',
  );
  @override
  late final GeneratedColumn<int> wordCount = GeneratedColumn<int>(
    'word_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _articleCountMeta = const VerificationMeta(
    'articleCount',
  );
  @override
  late final GeneratedColumn<int> articleCount = GeneratedColumn<int>(
    'article_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    icon,
    wordCount,
    articleCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'extension_module_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExtensionModuleTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('word_count')) {
      context.handle(
        _wordCountMeta,
        wordCount.isAcceptableOrUnknown(data['word_count']!, _wordCountMeta),
      );
    } else if (isInserting) {
      context.missing(_wordCountMeta);
    }
    if (data.containsKey('article_count')) {
      context.handle(
        _articleCountMeta,
        articleCount.isAcceptableOrUnknown(
          data['article_count']!,
          _articleCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_articleCountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExtensionModuleTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExtensionModuleTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      wordCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}word_count'],
      )!,
      articleCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}article_count'],
      )!,
    );
  }

  @override
  $ExtensionModuleTableTable createAlias(String alias) {
    return $ExtensionModuleTableTable(attachedDatabase, alias);
  }
}

class ExtensionModuleTableData extends DataClass
    implements Insertable<ExtensionModuleTableData> {
  final String id;
  final String name;
  final String description;
  final String icon;
  final int wordCount;
  final int articleCount;
  const ExtensionModuleTableData({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.wordCount,
    required this.articleCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['icon'] = Variable<String>(icon);
    map['word_count'] = Variable<int>(wordCount);
    map['article_count'] = Variable<int>(articleCount);
    return map;
  }

  ExtensionModuleTableCompanion toCompanion(bool nullToAbsent) {
    return ExtensionModuleTableCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      icon: Value(icon),
      wordCount: Value(wordCount),
      articleCount: Value(articleCount),
    );
  }

  factory ExtensionModuleTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExtensionModuleTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      icon: serializer.fromJson<String>(json['icon']),
      wordCount: serializer.fromJson<int>(json['wordCount']),
      articleCount: serializer.fromJson<int>(json['articleCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'icon': serializer.toJson<String>(icon),
      'wordCount': serializer.toJson<int>(wordCount),
      'articleCount': serializer.toJson<int>(articleCount),
    };
  }

  ExtensionModuleTableData copyWith({
    String? id,
    String? name,
    String? description,
    String? icon,
    int? wordCount,
    int? articleCount,
  }) => ExtensionModuleTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    icon: icon ?? this.icon,
    wordCount: wordCount ?? this.wordCount,
    articleCount: articleCount ?? this.articleCount,
  );
  ExtensionModuleTableData copyWithCompanion(
    ExtensionModuleTableCompanion data,
  ) {
    return ExtensionModuleTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      icon: data.icon.present ? data.icon.value : this.icon,
      wordCount: data.wordCount.present ? data.wordCount.value : this.wordCount,
      articleCount: data.articleCount.present
          ? data.articleCount.value
          : this.articleCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExtensionModuleTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('icon: $icon, ')
          ..write('wordCount: $wordCount, ')
          ..write('articleCount: $articleCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, description, icon, wordCount, articleCount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExtensionModuleTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.icon == this.icon &&
          other.wordCount == this.wordCount &&
          other.articleCount == this.articleCount);
}

class ExtensionModuleTableCompanion
    extends UpdateCompanion<ExtensionModuleTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> description;
  final Value<String> icon;
  final Value<int> wordCount;
  final Value<int> articleCount;
  final Value<int> rowid;
  const ExtensionModuleTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.icon = const Value.absent(),
    this.wordCount = const Value.absent(),
    this.articleCount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExtensionModuleTableCompanion.insert({
    required String id,
    required String name,
    required String description,
    required String icon,
    required int wordCount,
    required int articleCount,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       description = Value(description),
       icon = Value(icon),
       wordCount = Value(wordCount),
       articleCount = Value(articleCount);
  static Insertable<ExtensionModuleTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? icon,
    Expression<int>? wordCount,
    Expression<int>? articleCount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (icon != null) 'icon': icon,
      if (wordCount != null) 'word_count': wordCount,
      if (articleCount != null) 'article_count': articleCount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExtensionModuleTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? description,
    Value<String>? icon,
    Value<int>? wordCount,
    Value<int>? articleCount,
    Value<int>? rowid,
  }) {
    return ExtensionModuleTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      wordCount: wordCount ?? this.wordCount,
      articleCount: articleCount ?? this.articleCount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (wordCount.present) {
      map['word_count'] = Variable<int>(wordCount.value);
    }
    if (articleCount.present) {
      map['article_count'] = Variable<int>(articleCount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExtensionModuleTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('icon: $icon, ')
          ..write('wordCount: $wordCount, ')
          ..write('articleCount: $articleCount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserExtensionModuleTableTable extends UserExtensionModuleTable
    with
        TableInfo<
          $UserExtensionModuleTableTable,
          UserExtensionModuleTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserExtensionModuleTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _moduleIdMeta = const VerificationMeta(
    'moduleId',
  );
  @override
  late final GeneratedColumn<String> moduleId = GeneratedColumn<String>(
    'module_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<int> enabled = GeneratedColumn<int>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unlockedAtMeta = const VerificationMeta(
    'unlockedAt',
  );
  @override
  late final GeneratedColumn<DateTime> unlockedAt = GeneratedColumn<DateTime>(
    'unlocked_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [moduleId, enabled, unlockedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_extension_module_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserExtensionModuleTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('module_id')) {
      context.handle(
        _moduleIdMeta,
        moduleId.isAcceptableOrUnknown(data['module_id']!, _moduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleIdMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    } else if (isInserting) {
      context.missing(_enabledMeta);
    }
    if (data.containsKey('unlocked_at')) {
      context.handle(
        _unlockedAtMeta,
        unlockedAt.isAcceptableOrUnknown(data['unlocked_at']!, _unlockedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_unlockedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {moduleId};
  @override
  UserExtensionModuleTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserExtensionModuleTableData(
      moduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_id'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}enabled'],
      )!,
      unlockedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}unlocked_at'],
      )!,
    );
  }

  @override
  $UserExtensionModuleTableTable createAlias(String alias) {
    return $UserExtensionModuleTableTable(attachedDatabase, alias);
  }
}

class UserExtensionModuleTableData extends DataClass
    implements Insertable<UserExtensionModuleTableData> {
  final String moduleId;
  final int enabled;
  final DateTime unlockedAt;
  const UserExtensionModuleTableData({
    required this.moduleId,
    required this.enabled,
    required this.unlockedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['module_id'] = Variable<String>(moduleId);
    map['enabled'] = Variable<int>(enabled);
    map['unlocked_at'] = Variable<DateTime>(unlockedAt);
    return map;
  }

  UserExtensionModuleTableCompanion toCompanion(bool nullToAbsent) {
    return UserExtensionModuleTableCompanion(
      moduleId: Value(moduleId),
      enabled: Value(enabled),
      unlockedAt: Value(unlockedAt),
    );
  }

  factory UserExtensionModuleTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserExtensionModuleTableData(
      moduleId: serializer.fromJson<String>(json['moduleId']),
      enabled: serializer.fromJson<int>(json['enabled']),
      unlockedAt: serializer.fromJson<DateTime>(json['unlockedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'moduleId': serializer.toJson<String>(moduleId),
      'enabled': serializer.toJson<int>(enabled),
      'unlockedAt': serializer.toJson<DateTime>(unlockedAt),
    };
  }

  UserExtensionModuleTableData copyWith({
    String? moduleId,
    int? enabled,
    DateTime? unlockedAt,
  }) => UserExtensionModuleTableData(
    moduleId: moduleId ?? this.moduleId,
    enabled: enabled ?? this.enabled,
    unlockedAt: unlockedAt ?? this.unlockedAt,
  );
  UserExtensionModuleTableData copyWithCompanion(
    UserExtensionModuleTableCompanion data,
  ) {
    return UserExtensionModuleTableData(
      moduleId: data.moduleId.present ? data.moduleId.value : this.moduleId,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      unlockedAt: data.unlockedAt.present
          ? data.unlockedAt.value
          : this.unlockedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserExtensionModuleTableData(')
          ..write('moduleId: $moduleId, ')
          ..write('enabled: $enabled, ')
          ..write('unlockedAt: $unlockedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(moduleId, enabled, unlockedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserExtensionModuleTableData &&
          other.moduleId == this.moduleId &&
          other.enabled == this.enabled &&
          other.unlockedAt == this.unlockedAt);
}

class UserExtensionModuleTableCompanion
    extends UpdateCompanion<UserExtensionModuleTableData> {
  final Value<String> moduleId;
  final Value<int> enabled;
  final Value<DateTime> unlockedAt;
  final Value<int> rowid;
  const UserExtensionModuleTableCompanion({
    this.moduleId = const Value.absent(),
    this.enabled = const Value.absent(),
    this.unlockedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserExtensionModuleTableCompanion.insert({
    required String moduleId,
    required int enabled,
    required DateTime unlockedAt,
    this.rowid = const Value.absent(),
  }) : moduleId = Value(moduleId),
       enabled = Value(enabled),
       unlockedAt = Value(unlockedAt);
  static Insertable<UserExtensionModuleTableData> custom({
    Expression<String>? moduleId,
    Expression<int>? enabled,
    Expression<DateTime>? unlockedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (moduleId != null) 'module_id': moduleId,
      if (enabled != null) 'enabled': enabled,
      if (unlockedAt != null) 'unlocked_at': unlockedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserExtensionModuleTableCompanion copyWith({
    Value<String>? moduleId,
    Value<int>? enabled,
    Value<DateTime>? unlockedAt,
    Value<int>? rowid,
  }) {
    return UserExtensionModuleTableCompanion(
      moduleId: moduleId ?? this.moduleId,
      enabled: enabled ?? this.enabled,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (moduleId.present) {
      map['module_id'] = Variable<String>(moduleId.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<int>(enabled.value);
    }
    if (unlockedAt.present) {
      map['unlocked_at'] = Variable<DateTime>(unlockedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserExtensionModuleTableCompanion(')
          ..write('moduleId: $moduleId, ')
          ..write('enabled: $enabled, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ArticleTableTable extends ArticleTable
    with TableInfo<$ArticleTableTable, ArticleTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ArticleTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeTypeMeta = const VerificationMeta(
    'scopeType',
  );
  @override
  late final GeneratedColumn<String> scopeType = GeneratedColumn<String>(
    'scope_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeIdMeta = const VerificationMeta(
    'scopeId',
  );
  @override
  late final GeneratedColumn<String> scopeId = GeneratedColumn<String>(
    'scope_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estimatedWordsMeta = const VerificationMeta(
    'estimatedWords',
  );
  @override
  late final GeneratedColumn<int> estimatedWords = GeneratedColumn<int>(
    'estimated_words',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayNumberMeta = const VerificationMeta(
    'dayNumber',
  );
  @override
  late final GeneratedColumn<int> dayNumber = GeneratedColumn<int>(
    'day_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    scopeType,
    scopeId,
    content,
    estimatedWords,
    dayNumber,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'article_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ArticleTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('scope_type')) {
      context.handle(
        _scopeTypeMeta,
        scopeType.isAcceptableOrUnknown(data['scope_type']!, _scopeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeTypeMeta);
    }
    if (data.containsKey('scope_id')) {
      context.handle(
        _scopeIdMeta,
        scopeId.isAcceptableOrUnknown(data['scope_id']!, _scopeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeIdMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('estimated_words')) {
      context.handle(
        _estimatedWordsMeta,
        estimatedWords.isAcceptableOrUnknown(
          data['estimated_words']!,
          _estimatedWordsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_estimatedWordsMeta);
    }
    if (data.containsKey('day_number')) {
      context.handle(
        _dayNumberMeta,
        dayNumber.isAcceptableOrUnknown(data['day_number']!, _dayNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_dayNumberMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ArticleTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ArticleTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      scopeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope_type'],
      )!,
      scopeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope_id'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      estimatedWords: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimated_words'],
      )!,
      dayNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_number'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ArticleTableTable createAlias(String alias) {
    return $ArticleTableTable(attachedDatabase, alias);
  }
}

class ArticleTableData extends DataClass
    implements Insertable<ArticleTableData> {
  final String id;
  final String title;
  final String scopeType;
  final String scopeId;
  final String content;
  final int estimatedWords;
  final int dayNumber;
  final DateTime createdAt;
  const ArticleTableData({
    required this.id,
    required this.title,
    required this.scopeType,
    required this.scopeId,
    required this.content,
    required this.estimatedWords,
    required this.dayNumber,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['scope_type'] = Variable<String>(scopeType);
    map['scope_id'] = Variable<String>(scopeId);
    map['content'] = Variable<String>(content);
    map['estimated_words'] = Variable<int>(estimatedWords);
    map['day_number'] = Variable<int>(dayNumber);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ArticleTableCompanion toCompanion(bool nullToAbsent) {
    return ArticleTableCompanion(
      id: Value(id),
      title: Value(title),
      scopeType: Value(scopeType),
      scopeId: Value(scopeId),
      content: Value(content),
      estimatedWords: Value(estimatedWords),
      dayNumber: Value(dayNumber),
      createdAt: Value(createdAt),
    );
  }

  factory ArticleTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ArticleTableData(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      scopeType: serializer.fromJson<String>(json['scopeType']),
      scopeId: serializer.fromJson<String>(json['scopeId']),
      content: serializer.fromJson<String>(json['content']),
      estimatedWords: serializer.fromJson<int>(json['estimatedWords']),
      dayNumber: serializer.fromJson<int>(json['dayNumber']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'scopeType': serializer.toJson<String>(scopeType),
      'scopeId': serializer.toJson<String>(scopeId),
      'content': serializer.toJson<String>(content),
      'estimatedWords': serializer.toJson<int>(estimatedWords),
      'dayNumber': serializer.toJson<int>(dayNumber),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ArticleTableData copyWith({
    String? id,
    String? title,
    String? scopeType,
    String? scopeId,
    String? content,
    int? estimatedWords,
    int? dayNumber,
    DateTime? createdAt,
  }) => ArticleTableData(
    id: id ?? this.id,
    title: title ?? this.title,
    scopeType: scopeType ?? this.scopeType,
    scopeId: scopeId ?? this.scopeId,
    content: content ?? this.content,
    estimatedWords: estimatedWords ?? this.estimatedWords,
    dayNumber: dayNumber ?? this.dayNumber,
    createdAt: createdAt ?? this.createdAt,
  );
  ArticleTableData copyWithCompanion(ArticleTableCompanion data) {
    return ArticleTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      scopeType: data.scopeType.present ? data.scopeType.value : this.scopeType,
      scopeId: data.scopeId.present ? data.scopeId.value : this.scopeId,
      content: data.content.present ? data.content.value : this.content,
      estimatedWords: data.estimatedWords.present
          ? data.estimatedWords.value
          : this.estimatedWords,
      dayNumber: data.dayNumber.present ? data.dayNumber.value : this.dayNumber,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ArticleTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('scopeType: $scopeType, ')
          ..write('scopeId: $scopeId, ')
          ..write('content: $content, ')
          ..write('estimatedWords: $estimatedWords, ')
          ..write('dayNumber: $dayNumber, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    scopeType,
    scopeId,
    content,
    estimatedWords,
    dayNumber,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ArticleTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.scopeType == this.scopeType &&
          other.scopeId == this.scopeId &&
          other.content == this.content &&
          other.estimatedWords == this.estimatedWords &&
          other.dayNumber == this.dayNumber &&
          other.createdAt == this.createdAt);
}

class ArticleTableCompanion extends UpdateCompanion<ArticleTableData> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> scopeType;
  final Value<String> scopeId;
  final Value<String> content;
  final Value<int> estimatedWords;
  final Value<int> dayNumber;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ArticleTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.scopeType = const Value.absent(),
    this.scopeId = const Value.absent(),
    this.content = const Value.absent(),
    this.estimatedWords = const Value.absent(),
    this.dayNumber = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ArticleTableCompanion.insert({
    required String id,
    required String title,
    required String scopeType,
    required String scopeId,
    required String content,
    required int estimatedWords,
    required int dayNumber,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       scopeType = Value(scopeType),
       scopeId = Value(scopeId),
       content = Value(content),
       estimatedWords = Value(estimatedWords),
       dayNumber = Value(dayNumber),
       createdAt = Value(createdAt);
  static Insertable<ArticleTableData> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? scopeType,
    Expression<String>? scopeId,
    Expression<String>? content,
    Expression<int>? estimatedWords,
    Expression<int>? dayNumber,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (scopeType != null) 'scope_type': scopeType,
      if (scopeId != null) 'scope_id': scopeId,
      if (content != null) 'content': content,
      if (estimatedWords != null) 'estimated_words': estimatedWords,
      if (dayNumber != null) 'day_number': dayNumber,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ArticleTableCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? scopeType,
    Value<String>? scopeId,
    Value<String>? content,
    Value<int>? estimatedWords,
    Value<int>? dayNumber,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ArticleTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      scopeType: scopeType ?? this.scopeType,
      scopeId: scopeId ?? this.scopeId,
      content: content ?? this.content,
      estimatedWords: estimatedWords ?? this.estimatedWords,
      dayNumber: dayNumber ?? this.dayNumber,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (scopeType.present) {
      map['scope_type'] = Variable<String>(scopeType.value);
    }
    if (scopeId.present) {
      map['scope_id'] = Variable<String>(scopeId.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (estimatedWords.present) {
      map['estimated_words'] = Variable<int>(estimatedWords.value);
    }
    if (dayNumber.present) {
      map['day_number'] = Variable<int>(dayNumber.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ArticleTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('scopeType: $scopeType, ')
          ..write('scopeId: $scopeId, ')
          ..write('content: $content, ')
          ..write('estimatedWords: $estimatedWords, ')
          ..write('dayNumber: $dayNumber, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WordTableTable extends WordTable
    with TableInfo<$WordTableTable, WordTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WordTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wordMeta = const VerificationMeta('word');
  @override
  late final GeneratedColumn<String> word = GeneratedColumn<String>(
    'word',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneticMeta = const VerificationMeta(
    'phonetic',
  );
  @override
  late final GeneratedColumn<String> phonetic = GeneratedColumn<String>(
    'phonetic',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _posMeta = const VerificationMeta('pos');
  @override
  late final GeneratedColumn<String> pos = GeneratedColumn<String>(
    'pos',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _definitionMeta = const VerificationMeta(
    'definition',
  );
  @override
  late final GeneratedColumn<String> definition = GeneratedColumn<String>(
    'definition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _etymologyMeta = const VerificationMeta(
    'etymology',
  );
  @override
  late final GeneratedColumn<String> etymology = GeneratedColumn<String>(
    'etymology',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _collocationMeta = const VerificationMeta(
    'collocation',
  );
  @override
  late final GeneratedColumn<String> collocation = GeneratedColumn<String>(
    'collocation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scopeTypeMeta = const VerificationMeta(
    'scopeType',
  );
  @override
  late final GeneratedColumn<String> scopeType = GeneratedColumn<String>(
    'scope_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeIdMeta = const VerificationMeta(
    'scopeId',
  );
  @override
  late final GeneratedColumn<String> scopeId = GeneratedColumn<String>(
    'scope_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    word,
    phonetic,
    pos,
    definition,
    etymology,
    collocation,
    scopeType,
    scopeId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'word_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<WordTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('word')) {
      context.handle(
        _wordMeta,
        word.isAcceptableOrUnknown(data['word']!, _wordMeta),
      );
    } else if (isInserting) {
      context.missing(_wordMeta);
    }
    if (data.containsKey('phonetic')) {
      context.handle(
        _phoneticMeta,
        phonetic.isAcceptableOrUnknown(data['phonetic']!, _phoneticMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneticMeta);
    }
    if (data.containsKey('pos')) {
      context.handle(
        _posMeta,
        pos.isAcceptableOrUnknown(data['pos']!, _posMeta),
      );
    } else if (isInserting) {
      context.missing(_posMeta);
    }
    if (data.containsKey('definition')) {
      context.handle(
        _definitionMeta,
        definition.isAcceptableOrUnknown(data['definition']!, _definitionMeta),
      );
    } else if (isInserting) {
      context.missing(_definitionMeta);
    }
    if (data.containsKey('etymology')) {
      context.handle(
        _etymologyMeta,
        etymology.isAcceptableOrUnknown(data['etymology']!, _etymologyMeta),
      );
    }
    if (data.containsKey('collocation')) {
      context.handle(
        _collocationMeta,
        collocation.isAcceptableOrUnknown(
          data['collocation']!,
          _collocationMeta,
        ),
      );
    }
    if (data.containsKey('scope_type')) {
      context.handle(
        _scopeTypeMeta,
        scopeType.isAcceptableOrUnknown(data['scope_type']!, _scopeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeTypeMeta);
    }
    if (data.containsKey('scope_id')) {
      context.handle(
        _scopeIdMeta,
        scopeId.isAcceptableOrUnknown(data['scope_id']!, _scopeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WordTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WordTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      word: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word'],
      )!,
      phonetic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phonetic'],
      )!,
      pos: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pos'],
      )!,
      definition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}definition'],
      )!,
      etymology: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etymology'],
      ),
      collocation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collocation'],
      ),
      scopeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope_type'],
      )!,
      scopeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope_id'],
      )!,
    );
  }

  @override
  $WordTableTable createAlias(String alias) {
    return $WordTableTable(attachedDatabase, alias);
  }
}

class WordTableData extends DataClass implements Insertable<WordTableData> {
  final String id;
  final String word;
  final String phonetic;
  final String pos;
  final String definition;
  final String? etymology;
  final String? collocation;
  final String scopeType;
  final String scopeId;
  const WordTableData({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['word'] = Variable<String>(word);
    map['phonetic'] = Variable<String>(phonetic);
    map['pos'] = Variable<String>(pos);
    map['definition'] = Variable<String>(definition);
    if (!nullToAbsent || etymology != null) {
      map['etymology'] = Variable<String>(etymology);
    }
    if (!nullToAbsent || collocation != null) {
      map['collocation'] = Variable<String>(collocation);
    }
    map['scope_type'] = Variable<String>(scopeType);
    map['scope_id'] = Variable<String>(scopeId);
    return map;
  }

  WordTableCompanion toCompanion(bool nullToAbsent) {
    return WordTableCompanion(
      id: Value(id),
      word: Value(word),
      phonetic: Value(phonetic),
      pos: Value(pos),
      definition: Value(definition),
      etymology: etymology == null && nullToAbsent
          ? const Value.absent()
          : Value(etymology),
      collocation: collocation == null && nullToAbsent
          ? const Value.absent()
          : Value(collocation),
      scopeType: Value(scopeType),
      scopeId: Value(scopeId),
    );
  }

  factory WordTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WordTableData(
      id: serializer.fromJson<String>(json['id']),
      word: serializer.fromJson<String>(json['word']),
      phonetic: serializer.fromJson<String>(json['phonetic']),
      pos: serializer.fromJson<String>(json['pos']),
      definition: serializer.fromJson<String>(json['definition']),
      etymology: serializer.fromJson<String?>(json['etymology']),
      collocation: serializer.fromJson<String?>(json['collocation']),
      scopeType: serializer.fromJson<String>(json['scopeType']),
      scopeId: serializer.fromJson<String>(json['scopeId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'word': serializer.toJson<String>(word),
      'phonetic': serializer.toJson<String>(phonetic),
      'pos': serializer.toJson<String>(pos),
      'definition': serializer.toJson<String>(definition),
      'etymology': serializer.toJson<String?>(etymology),
      'collocation': serializer.toJson<String?>(collocation),
      'scopeType': serializer.toJson<String>(scopeType),
      'scopeId': serializer.toJson<String>(scopeId),
    };
  }

  WordTableData copyWith({
    String? id,
    String? word,
    String? phonetic,
    String? pos,
    String? definition,
    Value<String?> etymology = const Value.absent(),
    Value<String?> collocation = const Value.absent(),
    String? scopeType,
    String? scopeId,
  }) => WordTableData(
    id: id ?? this.id,
    word: word ?? this.word,
    phonetic: phonetic ?? this.phonetic,
    pos: pos ?? this.pos,
    definition: definition ?? this.definition,
    etymology: etymology.present ? etymology.value : this.etymology,
    collocation: collocation.present ? collocation.value : this.collocation,
    scopeType: scopeType ?? this.scopeType,
    scopeId: scopeId ?? this.scopeId,
  );
  WordTableData copyWithCompanion(WordTableCompanion data) {
    return WordTableData(
      id: data.id.present ? data.id.value : this.id,
      word: data.word.present ? data.word.value : this.word,
      phonetic: data.phonetic.present ? data.phonetic.value : this.phonetic,
      pos: data.pos.present ? data.pos.value : this.pos,
      definition: data.definition.present
          ? data.definition.value
          : this.definition,
      etymology: data.etymology.present ? data.etymology.value : this.etymology,
      collocation: data.collocation.present
          ? data.collocation.value
          : this.collocation,
      scopeType: data.scopeType.present ? data.scopeType.value : this.scopeType,
      scopeId: data.scopeId.present ? data.scopeId.value : this.scopeId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WordTableData(')
          ..write('id: $id, ')
          ..write('word: $word, ')
          ..write('phonetic: $phonetic, ')
          ..write('pos: $pos, ')
          ..write('definition: $definition, ')
          ..write('etymology: $etymology, ')
          ..write('collocation: $collocation, ')
          ..write('scopeType: $scopeType, ')
          ..write('scopeId: $scopeId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    word,
    phonetic,
    pos,
    definition,
    etymology,
    collocation,
    scopeType,
    scopeId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WordTableData &&
          other.id == this.id &&
          other.word == this.word &&
          other.phonetic == this.phonetic &&
          other.pos == this.pos &&
          other.definition == this.definition &&
          other.etymology == this.etymology &&
          other.collocation == this.collocation &&
          other.scopeType == this.scopeType &&
          other.scopeId == this.scopeId);
}

class WordTableCompanion extends UpdateCompanion<WordTableData> {
  final Value<String> id;
  final Value<String> word;
  final Value<String> phonetic;
  final Value<String> pos;
  final Value<String> definition;
  final Value<String?> etymology;
  final Value<String?> collocation;
  final Value<String> scopeType;
  final Value<String> scopeId;
  final Value<int> rowid;
  const WordTableCompanion({
    this.id = const Value.absent(),
    this.word = const Value.absent(),
    this.phonetic = const Value.absent(),
    this.pos = const Value.absent(),
    this.definition = const Value.absent(),
    this.etymology = const Value.absent(),
    this.collocation = const Value.absent(),
    this.scopeType = const Value.absent(),
    this.scopeId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WordTableCompanion.insert({
    required String id,
    required String word,
    required String phonetic,
    required String pos,
    required String definition,
    this.etymology = const Value.absent(),
    this.collocation = const Value.absent(),
    required String scopeType,
    required String scopeId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       word = Value(word),
       phonetic = Value(phonetic),
       pos = Value(pos),
       definition = Value(definition),
       scopeType = Value(scopeType),
       scopeId = Value(scopeId);
  static Insertable<WordTableData> custom({
    Expression<String>? id,
    Expression<String>? word,
    Expression<String>? phonetic,
    Expression<String>? pos,
    Expression<String>? definition,
    Expression<String>? etymology,
    Expression<String>? collocation,
    Expression<String>? scopeType,
    Expression<String>? scopeId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (word != null) 'word': word,
      if (phonetic != null) 'phonetic': phonetic,
      if (pos != null) 'pos': pos,
      if (definition != null) 'definition': definition,
      if (etymology != null) 'etymology': etymology,
      if (collocation != null) 'collocation': collocation,
      if (scopeType != null) 'scope_type': scopeType,
      if (scopeId != null) 'scope_id': scopeId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WordTableCompanion copyWith({
    Value<String>? id,
    Value<String>? word,
    Value<String>? phonetic,
    Value<String>? pos,
    Value<String>? definition,
    Value<String?>? etymology,
    Value<String?>? collocation,
    Value<String>? scopeType,
    Value<String>? scopeId,
    Value<int>? rowid,
  }) {
    return WordTableCompanion(
      id: id ?? this.id,
      word: word ?? this.word,
      phonetic: phonetic ?? this.phonetic,
      pos: pos ?? this.pos,
      definition: definition ?? this.definition,
      etymology: etymology ?? this.etymology,
      collocation: collocation ?? this.collocation,
      scopeType: scopeType ?? this.scopeType,
      scopeId: scopeId ?? this.scopeId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (word.present) {
      map['word'] = Variable<String>(word.value);
    }
    if (phonetic.present) {
      map['phonetic'] = Variable<String>(phonetic.value);
    }
    if (pos.present) {
      map['pos'] = Variable<String>(pos.value);
    }
    if (definition.present) {
      map['definition'] = Variable<String>(definition.value);
    }
    if (etymology.present) {
      map['etymology'] = Variable<String>(etymology.value);
    }
    if (collocation.present) {
      map['collocation'] = Variable<String>(collocation.value);
    }
    if (scopeType.present) {
      map['scope_type'] = Variable<String>(scopeType.value);
    }
    if (scopeId.present) {
      map['scope_id'] = Variable<String>(scopeId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordTableCompanion(')
          ..write('id: $id, ')
          ..write('word: $word, ')
          ..write('phonetic: $phonetic, ')
          ..write('pos: $pos, ')
          ..write('definition: $definition, ')
          ..write('etymology: $etymology, ')
          ..write('collocation: $collocation, ')
          ..write('scopeType: $scopeType, ')
          ..write('scopeId: $scopeId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ArticleWordTableTable extends ArticleWordTable
    with TableInfo<$ArticleWordTableTable, ArticleWordTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ArticleWordTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _articleIdMeta = const VerificationMeta(
    'articleId',
  );
  @override
  late final GeneratedColumn<String> articleId = GeneratedColumn<String>(
    'article_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wordIdMeta = const VerificationMeta('wordId');
  @override
  late final GeneratedColumn<String> wordId = GeneratedColumn<String>(
    'word_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderInArticleMeta = const VerificationMeta(
    'orderInArticle',
  );
  @override
  late final GeneratedColumn<int> orderInArticle = GeneratedColumn<int>(
    'order_in_article',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sentenceContextMeta = const VerificationMeta(
    'sentenceContext',
  );
  @override
  late final GeneratedColumn<String> sentenceContext = GeneratedColumn<String>(
    'sentence_context',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    articleId,
    wordId,
    orderInArticle,
    sentenceContext,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'article_word_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ArticleWordTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('article_id')) {
      context.handle(
        _articleIdMeta,
        articleId.isAcceptableOrUnknown(data['article_id']!, _articleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_articleIdMeta);
    }
    if (data.containsKey('word_id')) {
      context.handle(
        _wordIdMeta,
        wordId.isAcceptableOrUnknown(data['word_id']!, _wordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_wordIdMeta);
    }
    if (data.containsKey('order_in_article')) {
      context.handle(
        _orderInArticleMeta,
        orderInArticle.isAcceptableOrUnknown(
          data['order_in_article']!,
          _orderInArticleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_orderInArticleMeta);
    }
    if (data.containsKey('sentence_context')) {
      context.handle(
        _sentenceContextMeta,
        sentenceContext.isAcceptableOrUnknown(
          data['sentence_context']!,
          _sentenceContextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sentenceContextMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {articleId, wordId};
  @override
  ArticleWordTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ArticleWordTableData(
      articleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}article_id'],
      )!,
      wordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word_id'],
      )!,
      orderInArticle: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_in_article'],
      )!,
      sentenceContext: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sentence_context'],
      )!,
    );
  }

  @override
  $ArticleWordTableTable createAlias(String alias) {
    return $ArticleWordTableTable(attachedDatabase, alias);
  }
}

class ArticleWordTableData extends DataClass
    implements Insertable<ArticleWordTableData> {
  final String articleId;
  final String wordId;
  final int orderInArticle;
  final String sentenceContext;
  const ArticleWordTableData({
    required this.articleId,
    required this.wordId,
    required this.orderInArticle,
    required this.sentenceContext,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['article_id'] = Variable<String>(articleId);
    map['word_id'] = Variable<String>(wordId);
    map['order_in_article'] = Variable<int>(orderInArticle);
    map['sentence_context'] = Variable<String>(sentenceContext);
    return map;
  }

  ArticleWordTableCompanion toCompanion(bool nullToAbsent) {
    return ArticleWordTableCompanion(
      articleId: Value(articleId),
      wordId: Value(wordId),
      orderInArticle: Value(orderInArticle),
      sentenceContext: Value(sentenceContext),
    );
  }

  factory ArticleWordTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ArticleWordTableData(
      articleId: serializer.fromJson<String>(json['articleId']),
      wordId: serializer.fromJson<String>(json['wordId']),
      orderInArticle: serializer.fromJson<int>(json['orderInArticle']),
      sentenceContext: serializer.fromJson<String>(json['sentenceContext']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'articleId': serializer.toJson<String>(articleId),
      'wordId': serializer.toJson<String>(wordId),
      'orderInArticle': serializer.toJson<int>(orderInArticle),
      'sentenceContext': serializer.toJson<String>(sentenceContext),
    };
  }

  ArticleWordTableData copyWith({
    String? articleId,
    String? wordId,
    int? orderInArticle,
    String? sentenceContext,
  }) => ArticleWordTableData(
    articleId: articleId ?? this.articleId,
    wordId: wordId ?? this.wordId,
    orderInArticle: orderInArticle ?? this.orderInArticle,
    sentenceContext: sentenceContext ?? this.sentenceContext,
  );
  ArticleWordTableData copyWithCompanion(ArticleWordTableCompanion data) {
    return ArticleWordTableData(
      articleId: data.articleId.present ? data.articleId.value : this.articleId,
      wordId: data.wordId.present ? data.wordId.value : this.wordId,
      orderInArticle: data.orderInArticle.present
          ? data.orderInArticle.value
          : this.orderInArticle,
      sentenceContext: data.sentenceContext.present
          ? data.sentenceContext.value
          : this.sentenceContext,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ArticleWordTableData(')
          ..write('articleId: $articleId, ')
          ..write('wordId: $wordId, ')
          ..write('orderInArticle: $orderInArticle, ')
          ..write('sentenceContext: $sentenceContext')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(articleId, wordId, orderInArticle, sentenceContext);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ArticleWordTableData &&
          other.articleId == this.articleId &&
          other.wordId == this.wordId &&
          other.orderInArticle == this.orderInArticle &&
          other.sentenceContext == this.sentenceContext);
}

class ArticleWordTableCompanion extends UpdateCompanion<ArticleWordTableData> {
  final Value<String> articleId;
  final Value<String> wordId;
  final Value<int> orderInArticle;
  final Value<String> sentenceContext;
  final Value<int> rowid;
  const ArticleWordTableCompanion({
    this.articleId = const Value.absent(),
    this.wordId = const Value.absent(),
    this.orderInArticle = const Value.absent(),
    this.sentenceContext = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ArticleWordTableCompanion.insert({
    required String articleId,
    required String wordId,
    required int orderInArticle,
    required String sentenceContext,
    this.rowid = const Value.absent(),
  }) : articleId = Value(articleId),
       wordId = Value(wordId),
       orderInArticle = Value(orderInArticle),
       sentenceContext = Value(sentenceContext);
  static Insertable<ArticleWordTableData> custom({
    Expression<String>? articleId,
    Expression<String>? wordId,
    Expression<int>? orderInArticle,
    Expression<String>? sentenceContext,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (articleId != null) 'article_id': articleId,
      if (wordId != null) 'word_id': wordId,
      if (orderInArticle != null) 'order_in_article': orderInArticle,
      if (sentenceContext != null) 'sentence_context': sentenceContext,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ArticleWordTableCompanion copyWith({
    Value<String>? articleId,
    Value<String>? wordId,
    Value<int>? orderInArticle,
    Value<String>? sentenceContext,
    Value<int>? rowid,
  }) {
    return ArticleWordTableCompanion(
      articleId: articleId ?? this.articleId,
      wordId: wordId ?? this.wordId,
      orderInArticle: orderInArticle ?? this.orderInArticle,
      sentenceContext: sentenceContext ?? this.sentenceContext,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (articleId.present) {
      map['article_id'] = Variable<String>(articleId.value);
    }
    if (wordId.present) {
      map['word_id'] = Variable<String>(wordId.value);
    }
    if (orderInArticle.present) {
      map['order_in_article'] = Variable<int>(orderInArticle.value);
    }
    if (sentenceContext.present) {
      map['sentence_context'] = Variable<String>(sentenceContext.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ArticleWordTableCompanion(')
          ..write('articleId: $articleId, ')
          ..write('wordId: $wordId, ')
          ..write('orderInArticle: $orderInArticle, ')
          ..write('sentenceContext: $sentenceContext, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserWordTableTable extends UserWordTable
    with TableInfo<$UserWordTableTable, UserWordTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserWordTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _wordIdMeta = const VerificationMeta('wordId');
  @override
  late final GeneratedColumn<String> wordId = GeneratedColumn<String>(
    'word_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeTypeMeta = const VerificationMeta(
    'scopeType',
  );
  @override
  late final GeneratedColumn<String> scopeType = GeneratedColumn<String>(
    'scope_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeIdMeta = const VerificationMeta(
    'scopeId',
  );
  @override
  late final GeneratedColumn<String> scopeId = GeneratedColumn<String>(
    'scope_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextReviewAtMeta = const VerificationMeta(
    'nextReviewAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextReviewAt = GeneratedColumn<DateTime>(
    'next_review_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reviewCountMeta = const VerificationMeta(
    'reviewCount',
  );
  @override
  late final GeneratedColumn<int> reviewCount = GeneratedColumn<int>(
    'review_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _easeFactorMeta = const VerificationMeta(
    'easeFactor',
  );
  @override
  late final GeneratedColumn<double> easeFactor = GeneratedColumn<double>(
    'ease_factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalMeta = const VerificationMeta(
    'interval',
  );
  @override
  late final GeneratedColumn<int> interval = GeneratedColumn<int>(
    'interval',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastReviewedAtMeta = const VerificationMeta(
    'lastReviewedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastReviewedAt =
      GeneratedColumn<DateTime>(
        'last_reviewed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sourceArticleIdMeta = const VerificationMeta(
    'sourceArticleId',
  );
  @override
  late final GeneratedColumn<String> sourceArticleId = GeneratedColumn<String>(
    'source_article_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    wordId,
    scopeType,
    scopeId,
    status,
    nextReviewAt,
    reviewCount,
    easeFactor,
    interval,
    lastReviewedAt,
    sourceArticleId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_word_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserWordTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('word_id')) {
      context.handle(
        _wordIdMeta,
        wordId.isAcceptableOrUnknown(data['word_id']!, _wordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_wordIdMeta);
    }
    if (data.containsKey('scope_type')) {
      context.handle(
        _scopeTypeMeta,
        scopeType.isAcceptableOrUnknown(data['scope_type']!, _scopeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeTypeMeta);
    }
    if (data.containsKey('scope_id')) {
      context.handle(
        _scopeIdMeta,
        scopeId.isAcceptableOrUnknown(data['scope_id']!, _scopeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('next_review_at')) {
      context.handle(
        _nextReviewAtMeta,
        nextReviewAt.isAcceptableOrUnknown(
          data['next_review_at']!,
          _nextReviewAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nextReviewAtMeta);
    }
    if (data.containsKey('review_count')) {
      context.handle(
        _reviewCountMeta,
        reviewCount.isAcceptableOrUnknown(
          data['review_count']!,
          _reviewCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reviewCountMeta);
    }
    if (data.containsKey('ease_factor')) {
      context.handle(
        _easeFactorMeta,
        easeFactor.isAcceptableOrUnknown(data['ease_factor']!, _easeFactorMeta),
      );
    } else if (isInserting) {
      context.missing(_easeFactorMeta);
    }
    if (data.containsKey('interval')) {
      context.handle(
        _intervalMeta,
        interval.isAcceptableOrUnknown(data['interval']!, _intervalMeta),
      );
    } else if (isInserting) {
      context.missing(_intervalMeta);
    }
    if (data.containsKey('last_reviewed_at')) {
      context.handle(
        _lastReviewedAtMeta,
        lastReviewedAt.isAcceptableOrUnknown(
          data['last_reviewed_at']!,
          _lastReviewedAtMeta,
        ),
      );
    }
    if (data.containsKey('source_article_id')) {
      context.handle(
        _sourceArticleIdMeta,
        sourceArticleId.isAcceptableOrUnknown(
          data['source_article_id']!,
          _sourceArticleIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {wordId, scopeType, scopeId};
  @override
  UserWordTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserWordTableData(
      wordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word_id'],
      )!,
      scopeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope_type'],
      )!,
      scopeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      nextReviewAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_review_at'],
      )!,
      reviewCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}review_count'],
      )!,
      easeFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ease_factor'],
      )!,
      interval: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval'],
      )!,
      lastReviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_reviewed_at'],
      ),
      sourceArticleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_article_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $UserWordTableTable createAlias(String alias) {
    return $UserWordTableTable(attachedDatabase, alias);
  }
}

class UserWordTableData extends DataClass
    implements Insertable<UserWordTableData> {
  final String wordId;
  final String scopeType;
  final String scopeId;
  final String status;
  final DateTime nextReviewAt;
  final int reviewCount;
  final double easeFactor;
  final int interval;
  final DateTime? lastReviewedAt;
  final String? sourceArticleId;
  final DateTime createdAt;
  const UserWordTableData({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['word_id'] = Variable<String>(wordId);
    map['scope_type'] = Variable<String>(scopeType);
    map['scope_id'] = Variable<String>(scopeId);
    map['status'] = Variable<String>(status);
    map['next_review_at'] = Variable<DateTime>(nextReviewAt);
    map['review_count'] = Variable<int>(reviewCount);
    map['ease_factor'] = Variable<double>(easeFactor);
    map['interval'] = Variable<int>(interval);
    if (!nullToAbsent || lastReviewedAt != null) {
      map['last_reviewed_at'] = Variable<DateTime>(lastReviewedAt);
    }
    if (!nullToAbsent || sourceArticleId != null) {
      map['source_article_id'] = Variable<String>(sourceArticleId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  UserWordTableCompanion toCompanion(bool nullToAbsent) {
    return UserWordTableCompanion(
      wordId: Value(wordId),
      scopeType: Value(scopeType),
      scopeId: Value(scopeId),
      status: Value(status),
      nextReviewAt: Value(nextReviewAt),
      reviewCount: Value(reviewCount),
      easeFactor: Value(easeFactor),
      interval: Value(interval),
      lastReviewedAt: lastReviewedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReviewedAt),
      sourceArticleId: sourceArticleId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceArticleId),
      createdAt: Value(createdAt),
    );
  }

  factory UserWordTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserWordTableData(
      wordId: serializer.fromJson<String>(json['wordId']),
      scopeType: serializer.fromJson<String>(json['scopeType']),
      scopeId: serializer.fromJson<String>(json['scopeId']),
      status: serializer.fromJson<String>(json['status']),
      nextReviewAt: serializer.fromJson<DateTime>(json['nextReviewAt']),
      reviewCount: serializer.fromJson<int>(json['reviewCount']),
      easeFactor: serializer.fromJson<double>(json['easeFactor']),
      interval: serializer.fromJson<int>(json['interval']),
      lastReviewedAt: serializer.fromJson<DateTime?>(json['lastReviewedAt']),
      sourceArticleId: serializer.fromJson<String?>(json['sourceArticleId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'wordId': serializer.toJson<String>(wordId),
      'scopeType': serializer.toJson<String>(scopeType),
      'scopeId': serializer.toJson<String>(scopeId),
      'status': serializer.toJson<String>(status),
      'nextReviewAt': serializer.toJson<DateTime>(nextReviewAt),
      'reviewCount': serializer.toJson<int>(reviewCount),
      'easeFactor': serializer.toJson<double>(easeFactor),
      'interval': serializer.toJson<int>(interval),
      'lastReviewedAt': serializer.toJson<DateTime?>(lastReviewedAt),
      'sourceArticleId': serializer.toJson<String?>(sourceArticleId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  UserWordTableData copyWith({
    String? wordId,
    String? scopeType,
    String? scopeId,
    String? status,
    DateTime? nextReviewAt,
    int? reviewCount,
    double? easeFactor,
    int? interval,
    Value<DateTime?> lastReviewedAt = const Value.absent(),
    Value<String?> sourceArticleId = const Value.absent(),
    DateTime? createdAt,
  }) => UserWordTableData(
    wordId: wordId ?? this.wordId,
    scopeType: scopeType ?? this.scopeType,
    scopeId: scopeId ?? this.scopeId,
    status: status ?? this.status,
    nextReviewAt: nextReviewAt ?? this.nextReviewAt,
    reviewCount: reviewCount ?? this.reviewCount,
    easeFactor: easeFactor ?? this.easeFactor,
    interval: interval ?? this.interval,
    lastReviewedAt: lastReviewedAt.present
        ? lastReviewedAt.value
        : this.lastReviewedAt,
    sourceArticleId: sourceArticleId.present
        ? sourceArticleId.value
        : this.sourceArticleId,
    createdAt: createdAt ?? this.createdAt,
  );
  UserWordTableData copyWithCompanion(UserWordTableCompanion data) {
    return UserWordTableData(
      wordId: data.wordId.present ? data.wordId.value : this.wordId,
      scopeType: data.scopeType.present ? data.scopeType.value : this.scopeType,
      scopeId: data.scopeId.present ? data.scopeId.value : this.scopeId,
      status: data.status.present ? data.status.value : this.status,
      nextReviewAt: data.nextReviewAt.present
          ? data.nextReviewAt.value
          : this.nextReviewAt,
      reviewCount: data.reviewCount.present
          ? data.reviewCount.value
          : this.reviewCount,
      easeFactor: data.easeFactor.present
          ? data.easeFactor.value
          : this.easeFactor,
      interval: data.interval.present ? data.interval.value : this.interval,
      lastReviewedAt: data.lastReviewedAt.present
          ? data.lastReviewedAt.value
          : this.lastReviewedAt,
      sourceArticleId: data.sourceArticleId.present
          ? data.sourceArticleId.value
          : this.sourceArticleId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserWordTableData(')
          ..write('wordId: $wordId, ')
          ..write('scopeType: $scopeType, ')
          ..write('scopeId: $scopeId, ')
          ..write('status: $status, ')
          ..write('nextReviewAt: $nextReviewAt, ')
          ..write('reviewCount: $reviewCount, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('interval: $interval, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('sourceArticleId: $sourceArticleId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    wordId,
    scopeType,
    scopeId,
    status,
    nextReviewAt,
    reviewCount,
    easeFactor,
    interval,
    lastReviewedAt,
    sourceArticleId,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserWordTableData &&
          other.wordId == this.wordId &&
          other.scopeType == this.scopeType &&
          other.scopeId == this.scopeId &&
          other.status == this.status &&
          other.nextReviewAt == this.nextReviewAt &&
          other.reviewCount == this.reviewCount &&
          other.easeFactor == this.easeFactor &&
          other.interval == this.interval &&
          other.lastReviewedAt == this.lastReviewedAt &&
          other.sourceArticleId == this.sourceArticleId &&
          other.createdAt == this.createdAt);
}

class UserWordTableCompanion extends UpdateCompanion<UserWordTableData> {
  final Value<String> wordId;
  final Value<String> scopeType;
  final Value<String> scopeId;
  final Value<String> status;
  final Value<DateTime> nextReviewAt;
  final Value<int> reviewCount;
  final Value<double> easeFactor;
  final Value<int> interval;
  final Value<DateTime?> lastReviewedAt;
  final Value<String?> sourceArticleId;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const UserWordTableCompanion({
    this.wordId = const Value.absent(),
    this.scopeType = const Value.absent(),
    this.scopeId = const Value.absent(),
    this.status = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
    this.reviewCount = const Value.absent(),
    this.easeFactor = const Value.absent(),
    this.interval = const Value.absent(),
    this.lastReviewedAt = const Value.absent(),
    this.sourceArticleId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserWordTableCompanion.insert({
    required String wordId,
    required String scopeType,
    required String scopeId,
    required String status,
    required DateTime nextReviewAt,
    required int reviewCount,
    required double easeFactor,
    required int interval,
    this.lastReviewedAt = const Value.absent(),
    this.sourceArticleId = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : wordId = Value(wordId),
       scopeType = Value(scopeType),
       scopeId = Value(scopeId),
       status = Value(status),
       nextReviewAt = Value(nextReviewAt),
       reviewCount = Value(reviewCount),
       easeFactor = Value(easeFactor),
       interval = Value(interval),
       createdAt = Value(createdAt);
  static Insertable<UserWordTableData> custom({
    Expression<String>? wordId,
    Expression<String>? scopeType,
    Expression<String>? scopeId,
    Expression<String>? status,
    Expression<DateTime>? nextReviewAt,
    Expression<int>? reviewCount,
    Expression<double>? easeFactor,
    Expression<int>? interval,
    Expression<DateTime>? lastReviewedAt,
    Expression<String>? sourceArticleId,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (wordId != null) 'word_id': wordId,
      if (scopeType != null) 'scope_type': scopeType,
      if (scopeId != null) 'scope_id': scopeId,
      if (status != null) 'status': status,
      if (nextReviewAt != null) 'next_review_at': nextReviewAt,
      if (reviewCount != null) 'review_count': reviewCount,
      if (easeFactor != null) 'ease_factor': easeFactor,
      if (interval != null) 'interval': interval,
      if (lastReviewedAt != null) 'last_reviewed_at': lastReviewedAt,
      if (sourceArticleId != null) 'source_article_id': sourceArticleId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserWordTableCompanion copyWith({
    Value<String>? wordId,
    Value<String>? scopeType,
    Value<String>? scopeId,
    Value<String>? status,
    Value<DateTime>? nextReviewAt,
    Value<int>? reviewCount,
    Value<double>? easeFactor,
    Value<int>? interval,
    Value<DateTime?>? lastReviewedAt,
    Value<String?>? sourceArticleId,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return UserWordTableCompanion(
      wordId: wordId ?? this.wordId,
      scopeType: scopeType ?? this.scopeType,
      scopeId: scopeId ?? this.scopeId,
      status: status ?? this.status,
      nextReviewAt: nextReviewAt ?? this.nextReviewAt,
      reviewCount: reviewCount ?? this.reviewCount,
      easeFactor: easeFactor ?? this.easeFactor,
      interval: interval ?? this.interval,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      sourceArticleId: sourceArticleId ?? this.sourceArticleId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (wordId.present) {
      map['word_id'] = Variable<String>(wordId.value);
    }
    if (scopeType.present) {
      map['scope_type'] = Variable<String>(scopeType.value);
    }
    if (scopeId.present) {
      map['scope_id'] = Variable<String>(scopeId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (nextReviewAt.present) {
      map['next_review_at'] = Variable<DateTime>(nextReviewAt.value);
    }
    if (reviewCount.present) {
      map['review_count'] = Variable<int>(reviewCount.value);
    }
    if (easeFactor.present) {
      map['ease_factor'] = Variable<double>(easeFactor.value);
    }
    if (interval.present) {
      map['interval'] = Variable<int>(interval.value);
    }
    if (lastReviewedAt.present) {
      map['last_reviewed_at'] = Variable<DateTime>(lastReviewedAt.value);
    }
    if (sourceArticleId.present) {
      map['source_article_id'] = Variable<String>(sourceArticleId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserWordTableCompanion(')
          ..write('wordId: $wordId, ')
          ..write('scopeType: $scopeType, ')
          ..write('scopeId: $scopeId, ')
          ..write('status: $status, ')
          ..write('nextReviewAt: $nextReviewAt, ')
          ..write('reviewCount: $reviewCount, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('interval: $interval, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('sourceArticleId: $sourceArticleId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserProfileTableTable userProfileTable = $UserProfileTableTable(
    this,
  );
  late final $ExtensionModuleTableTable extensionModuleTable =
      $ExtensionModuleTableTable(this);
  late final $UserExtensionModuleTableTable userExtensionModuleTable =
      $UserExtensionModuleTableTable(this);
  late final $ArticleTableTable articleTable = $ArticleTableTable(this);
  late final $WordTableTable wordTable = $WordTableTable(this);
  late final $ArticleWordTableTable articleWordTable = $ArticleWordTableTable(
    this,
  );
  late final $UserWordTableTable userWordTable = $UserWordTableTable(this);
  late final ArticleDao articleDao = ArticleDao(this as AppDatabase);
  late final WordDao wordDao = WordDao(this as AppDatabase);
  late final UserDao userDao = UserDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userProfileTable,
    extensionModuleTable,
    userExtensionModuleTable,
    articleTable,
    wordTable,
    articleWordTable,
    userWordTable,
  ];
}

typedef $$UserProfileTableTableCreateCompanionBuilder =
    UserProfileTableCompanion Function({
      required String id,
      required String currentStage,
      required String unlockedStages,
      required String completedStages,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UserProfileTableTableUpdateCompanionBuilder =
    UserProfileTableCompanion Function({
      Value<String> id,
      Value<String> currentStage,
      Value<String> unlockedStages,
      Value<String> completedStages,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UserProfileTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfileTableTable> {
  $$UserProfileTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currentStage => $composableBuilder(
    column: $table.currentStage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unlockedStages => $composableBuilder(
    column: $table.unlockedStages,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get completedStages => $composableBuilder(
    column: $table.completedStages,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfileTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfileTableTable> {
  $$UserProfileTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currentStage => $composableBuilder(
    column: $table.currentStage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unlockedStages => $composableBuilder(
    column: $table.unlockedStages,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completedStages => $composableBuilder(
    column: $table.completedStages,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfileTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfileTableTable> {
  $$UserProfileTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get currentStage => $composableBuilder(
    column: $table.currentStage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unlockedStages => $composableBuilder(
    column: $table.unlockedStages,
    builder: (column) => column,
  );

  GeneratedColumn<String> get completedStages => $composableBuilder(
    column: $table.completedStages,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserProfileTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfileTableTable,
          UserProfileTableData,
          $$UserProfileTableTableFilterComposer,
          $$UserProfileTableTableOrderingComposer,
          $$UserProfileTableTableAnnotationComposer,
          $$UserProfileTableTableCreateCompanionBuilder,
          $$UserProfileTableTableUpdateCompanionBuilder,
          (
            UserProfileTableData,
            BaseReferences<
              _$AppDatabase,
              $UserProfileTableTable,
              UserProfileTableData
            >,
          ),
          UserProfileTableData,
          PrefetchHooks Function()
        > {
  $$UserProfileTableTableTableManager(
    _$AppDatabase db,
    $UserProfileTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfileTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfileTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfileTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> currentStage = const Value.absent(),
                Value<String> unlockedStages = const Value.absent(),
                Value<String> completedStages = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfileTableCompanion(
                id: id,
                currentStage: currentStage,
                unlockedStages: unlockedStages,
                completedStages: completedStages,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String currentStage,
                required String unlockedStages,
                required String completedStages,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserProfileTableCompanion.insert(
                id: id,
                currentStage: currentStage,
                unlockedStages: unlockedStages,
                completedStages: completedStages,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfileTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfileTableTable,
      UserProfileTableData,
      $$UserProfileTableTableFilterComposer,
      $$UserProfileTableTableOrderingComposer,
      $$UserProfileTableTableAnnotationComposer,
      $$UserProfileTableTableCreateCompanionBuilder,
      $$UserProfileTableTableUpdateCompanionBuilder,
      (
        UserProfileTableData,
        BaseReferences<
          _$AppDatabase,
          $UserProfileTableTable,
          UserProfileTableData
        >,
      ),
      UserProfileTableData,
      PrefetchHooks Function()
    >;
typedef $$ExtensionModuleTableTableCreateCompanionBuilder =
    ExtensionModuleTableCompanion Function({
      required String id,
      required String name,
      required String description,
      required String icon,
      required int wordCount,
      required int articleCount,
      Value<int> rowid,
    });
typedef $$ExtensionModuleTableTableUpdateCompanionBuilder =
    ExtensionModuleTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> description,
      Value<String> icon,
      Value<int> wordCount,
      Value<int> articleCount,
      Value<int> rowid,
    });

class $$ExtensionModuleTableTableFilterComposer
    extends Composer<_$AppDatabase, $ExtensionModuleTableTable> {
  $$ExtensionModuleTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wordCount => $composableBuilder(
    column: $table.wordCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get articleCount => $composableBuilder(
    column: $table.articleCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExtensionModuleTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ExtensionModuleTableTable> {
  $$ExtensionModuleTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wordCount => $composableBuilder(
    column: $table.wordCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get articleCount => $composableBuilder(
    column: $table.articleCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExtensionModuleTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExtensionModuleTableTable> {
  $$ExtensionModuleTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get wordCount =>
      $composableBuilder(column: $table.wordCount, builder: (column) => column);

  GeneratedColumn<int> get articleCount => $composableBuilder(
    column: $table.articleCount,
    builder: (column) => column,
  );
}

class $$ExtensionModuleTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExtensionModuleTableTable,
          ExtensionModuleTableData,
          $$ExtensionModuleTableTableFilterComposer,
          $$ExtensionModuleTableTableOrderingComposer,
          $$ExtensionModuleTableTableAnnotationComposer,
          $$ExtensionModuleTableTableCreateCompanionBuilder,
          $$ExtensionModuleTableTableUpdateCompanionBuilder,
          (
            ExtensionModuleTableData,
            BaseReferences<
              _$AppDatabase,
              $ExtensionModuleTableTable,
              ExtensionModuleTableData
            >,
          ),
          ExtensionModuleTableData,
          PrefetchHooks Function()
        > {
  $$ExtensionModuleTableTableTableManager(
    _$AppDatabase db,
    $ExtensionModuleTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExtensionModuleTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExtensionModuleTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ExtensionModuleTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<int> wordCount = const Value.absent(),
                Value<int> articleCount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExtensionModuleTableCompanion(
                id: id,
                name: name,
                description: description,
                icon: icon,
                wordCount: wordCount,
                articleCount: articleCount,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String description,
                required String icon,
                required int wordCount,
                required int articleCount,
                Value<int> rowid = const Value.absent(),
              }) => ExtensionModuleTableCompanion.insert(
                id: id,
                name: name,
                description: description,
                icon: icon,
                wordCount: wordCount,
                articleCount: articleCount,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExtensionModuleTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExtensionModuleTableTable,
      ExtensionModuleTableData,
      $$ExtensionModuleTableTableFilterComposer,
      $$ExtensionModuleTableTableOrderingComposer,
      $$ExtensionModuleTableTableAnnotationComposer,
      $$ExtensionModuleTableTableCreateCompanionBuilder,
      $$ExtensionModuleTableTableUpdateCompanionBuilder,
      (
        ExtensionModuleTableData,
        BaseReferences<
          _$AppDatabase,
          $ExtensionModuleTableTable,
          ExtensionModuleTableData
        >,
      ),
      ExtensionModuleTableData,
      PrefetchHooks Function()
    >;
typedef $$UserExtensionModuleTableTableCreateCompanionBuilder =
    UserExtensionModuleTableCompanion Function({
      required String moduleId,
      required int enabled,
      required DateTime unlockedAt,
      Value<int> rowid,
    });
typedef $$UserExtensionModuleTableTableUpdateCompanionBuilder =
    UserExtensionModuleTableCompanion Function({
      Value<String> moduleId,
      Value<int> enabled,
      Value<DateTime> unlockedAt,
      Value<int> rowid,
    });

class $$UserExtensionModuleTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserExtensionModuleTableTable> {
  $$UserExtensionModuleTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserExtensionModuleTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserExtensionModuleTableTable> {
  $$UserExtensionModuleTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserExtensionModuleTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserExtensionModuleTableTable> {
  $$UserExtensionModuleTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get moduleId =>
      $composableBuilder(column: $table.moduleId, builder: (column) => column);

  GeneratedColumn<int> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => column,
  );
}

class $$UserExtensionModuleTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserExtensionModuleTableTable,
          UserExtensionModuleTableData,
          $$UserExtensionModuleTableTableFilterComposer,
          $$UserExtensionModuleTableTableOrderingComposer,
          $$UserExtensionModuleTableTableAnnotationComposer,
          $$UserExtensionModuleTableTableCreateCompanionBuilder,
          $$UserExtensionModuleTableTableUpdateCompanionBuilder,
          (
            UserExtensionModuleTableData,
            BaseReferences<
              _$AppDatabase,
              $UserExtensionModuleTableTable,
              UserExtensionModuleTableData
            >,
          ),
          UserExtensionModuleTableData,
          PrefetchHooks Function()
        > {
  $$UserExtensionModuleTableTableTableManager(
    _$AppDatabase db,
    $UserExtensionModuleTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserExtensionModuleTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$UserExtensionModuleTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$UserExtensionModuleTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> moduleId = const Value.absent(),
                Value<int> enabled = const Value.absent(),
                Value<DateTime> unlockedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserExtensionModuleTableCompanion(
                moduleId: moduleId,
                enabled: enabled,
                unlockedAt: unlockedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String moduleId,
                required int enabled,
                required DateTime unlockedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserExtensionModuleTableCompanion.insert(
                moduleId: moduleId,
                enabled: enabled,
                unlockedAt: unlockedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserExtensionModuleTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserExtensionModuleTableTable,
      UserExtensionModuleTableData,
      $$UserExtensionModuleTableTableFilterComposer,
      $$UserExtensionModuleTableTableOrderingComposer,
      $$UserExtensionModuleTableTableAnnotationComposer,
      $$UserExtensionModuleTableTableCreateCompanionBuilder,
      $$UserExtensionModuleTableTableUpdateCompanionBuilder,
      (
        UserExtensionModuleTableData,
        BaseReferences<
          _$AppDatabase,
          $UserExtensionModuleTableTable,
          UserExtensionModuleTableData
        >,
      ),
      UserExtensionModuleTableData,
      PrefetchHooks Function()
    >;
typedef $$ArticleTableTableCreateCompanionBuilder =
    ArticleTableCompanion Function({
      required String id,
      required String title,
      required String scopeType,
      required String scopeId,
      required String content,
      required int estimatedWords,
      required int dayNumber,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ArticleTableTableUpdateCompanionBuilder =
    ArticleTableCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> scopeType,
      Value<String> scopeId,
      Value<String> content,
      Value<int> estimatedWords,
      Value<int> dayNumber,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$ArticleTableTableFilterComposer
    extends Composer<_$AppDatabase, $ArticleTableTable> {
  $$ArticleTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scopeType => $composableBuilder(
    column: $table.scopeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scopeId => $composableBuilder(
    column: $table.scopeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimatedWords => $composableBuilder(
    column: $table.estimatedWords,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayNumber => $composableBuilder(
    column: $table.dayNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ArticleTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ArticleTableTable> {
  $$ArticleTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scopeType => $composableBuilder(
    column: $table.scopeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scopeId => $composableBuilder(
    column: $table.scopeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimatedWords => $composableBuilder(
    column: $table.estimatedWords,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayNumber => $composableBuilder(
    column: $table.dayNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ArticleTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ArticleTableTable> {
  $$ArticleTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get scopeType =>
      $composableBuilder(column: $table.scopeType, builder: (column) => column);

  GeneratedColumn<String> get scopeId =>
      $composableBuilder(column: $table.scopeId, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<int> get estimatedWords => $composableBuilder(
    column: $table.estimatedWords,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dayNumber =>
      $composableBuilder(column: $table.dayNumber, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ArticleTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ArticleTableTable,
          ArticleTableData,
          $$ArticleTableTableFilterComposer,
          $$ArticleTableTableOrderingComposer,
          $$ArticleTableTableAnnotationComposer,
          $$ArticleTableTableCreateCompanionBuilder,
          $$ArticleTableTableUpdateCompanionBuilder,
          (
            ArticleTableData,
            BaseReferences<_$AppDatabase, $ArticleTableTable, ArticleTableData>,
          ),
          ArticleTableData,
          PrefetchHooks Function()
        > {
  $$ArticleTableTableTableManager(_$AppDatabase db, $ArticleTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ArticleTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ArticleTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ArticleTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> scopeType = const Value.absent(),
                Value<String> scopeId = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<int> estimatedWords = const Value.absent(),
                Value<int> dayNumber = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ArticleTableCompanion(
                id: id,
                title: title,
                scopeType: scopeType,
                scopeId: scopeId,
                content: content,
                estimatedWords: estimatedWords,
                dayNumber: dayNumber,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String scopeType,
                required String scopeId,
                required String content,
                required int estimatedWords,
                required int dayNumber,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ArticleTableCompanion.insert(
                id: id,
                title: title,
                scopeType: scopeType,
                scopeId: scopeId,
                content: content,
                estimatedWords: estimatedWords,
                dayNumber: dayNumber,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ArticleTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ArticleTableTable,
      ArticleTableData,
      $$ArticleTableTableFilterComposer,
      $$ArticleTableTableOrderingComposer,
      $$ArticleTableTableAnnotationComposer,
      $$ArticleTableTableCreateCompanionBuilder,
      $$ArticleTableTableUpdateCompanionBuilder,
      (
        ArticleTableData,
        BaseReferences<_$AppDatabase, $ArticleTableTable, ArticleTableData>,
      ),
      ArticleTableData,
      PrefetchHooks Function()
    >;
typedef $$WordTableTableCreateCompanionBuilder =
    WordTableCompanion Function({
      required String id,
      required String word,
      required String phonetic,
      required String pos,
      required String definition,
      Value<String?> etymology,
      Value<String?> collocation,
      required String scopeType,
      required String scopeId,
      Value<int> rowid,
    });
typedef $$WordTableTableUpdateCompanionBuilder =
    WordTableCompanion Function({
      Value<String> id,
      Value<String> word,
      Value<String> phonetic,
      Value<String> pos,
      Value<String> definition,
      Value<String?> etymology,
      Value<String?> collocation,
      Value<String> scopeType,
      Value<String> scopeId,
      Value<int> rowid,
    });

class $$WordTableTableFilterComposer
    extends Composer<_$AppDatabase, $WordTableTable> {
  $$WordTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phonetic => $composableBuilder(
    column: $table.phonetic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pos => $composableBuilder(
    column: $table.pos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etymology => $composableBuilder(
    column: $table.etymology,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get collocation => $composableBuilder(
    column: $table.collocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scopeType => $composableBuilder(
    column: $table.scopeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scopeId => $composableBuilder(
    column: $table.scopeId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WordTableTableOrderingComposer
    extends Composer<_$AppDatabase, $WordTableTable> {
  $$WordTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phonetic => $composableBuilder(
    column: $table.phonetic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pos => $composableBuilder(
    column: $table.pos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etymology => $composableBuilder(
    column: $table.etymology,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get collocation => $composableBuilder(
    column: $table.collocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scopeType => $composableBuilder(
    column: $table.scopeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scopeId => $composableBuilder(
    column: $table.scopeId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WordTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $WordTableTable> {
  $$WordTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get word =>
      $composableBuilder(column: $table.word, builder: (column) => column);

  GeneratedColumn<String> get phonetic =>
      $composableBuilder(column: $table.phonetic, builder: (column) => column);

  GeneratedColumn<String> get pos =>
      $composableBuilder(column: $table.pos, builder: (column) => column);

  GeneratedColumn<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => column,
  );

  GeneratedColumn<String> get etymology =>
      $composableBuilder(column: $table.etymology, builder: (column) => column);

  GeneratedColumn<String> get collocation => $composableBuilder(
    column: $table.collocation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scopeType =>
      $composableBuilder(column: $table.scopeType, builder: (column) => column);

  GeneratedColumn<String> get scopeId =>
      $composableBuilder(column: $table.scopeId, builder: (column) => column);
}

class $$WordTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WordTableTable,
          WordTableData,
          $$WordTableTableFilterComposer,
          $$WordTableTableOrderingComposer,
          $$WordTableTableAnnotationComposer,
          $$WordTableTableCreateCompanionBuilder,
          $$WordTableTableUpdateCompanionBuilder,
          (
            WordTableData,
            BaseReferences<_$AppDatabase, $WordTableTable, WordTableData>,
          ),
          WordTableData,
          PrefetchHooks Function()
        > {
  $$WordTableTableTableManager(_$AppDatabase db, $WordTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WordTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WordTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WordTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> word = const Value.absent(),
                Value<String> phonetic = const Value.absent(),
                Value<String> pos = const Value.absent(),
                Value<String> definition = const Value.absent(),
                Value<String?> etymology = const Value.absent(),
                Value<String?> collocation = const Value.absent(),
                Value<String> scopeType = const Value.absent(),
                Value<String> scopeId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WordTableCompanion(
                id: id,
                word: word,
                phonetic: phonetic,
                pos: pos,
                definition: definition,
                etymology: etymology,
                collocation: collocation,
                scopeType: scopeType,
                scopeId: scopeId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String word,
                required String phonetic,
                required String pos,
                required String definition,
                Value<String?> etymology = const Value.absent(),
                Value<String?> collocation = const Value.absent(),
                required String scopeType,
                required String scopeId,
                Value<int> rowid = const Value.absent(),
              }) => WordTableCompanion.insert(
                id: id,
                word: word,
                phonetic: phonetic,
                pos: pos,
                definition: definition,
                etymology: etymology,
                collocation: collocation,
                scopeType: scopeType,
                scopeId: scopeId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WordTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WordTableTable,
      WordTableData,
      $$WordTableTableFilterComposer,
      $$WordTableTableOrderingComposer,
      $$WordTableTableAnnotationComposer,
      $$WordTableTableCreateCompanionBuilder,
      $$WordTableTableUpdateCompanionBuilder,
      (
        WordTableData,
        BaseReferences<_$AppDatabase, $WordTableTable, WordTableData>,
      ),
      WordTableData,
      PrefetchHooks Function()
    >;
typedef $$ArticleWordTableTableCreateCompanionBuilder =
    ArticleWordTableCompanion Function({
      required String articleId,
      required String wordId,
      required int orderInArticle,
      required String sentenceContext,
      Value<int> rowid,
    });
typedef $$ArticleWordTableTableUpdateCompanionBuilder =
    ArticleWordTableCompanion Function({
      Value<String> articleId,
      Value<String> wordId,
      Value<int> orderInArticle,
      Value<String> sentenceContext,
      Value<int> rowid,
    });

class $$ArticleWordTableTableFilterComposer
    extends Composer<_$AppDatabase, $ArticleWordTableTable> {
  $$ArticleWordTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get articleId => $composableBuilder(
    column: $table.articleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get wordId => $composableBuilder(
    column: $table.wordId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderInArticle => $composableBuilder(
    column: $table.orderInArticle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sentenceContext => $composableBuilder(
    column: $table.sentenceContext,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ArticleWordTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ArticleWordTableTable> {
  $$ArticleWordTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get articleId => $composableBuilder(
    column: $table.articleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get wordId => $composableBuilder(
    column: $table.wordId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderInArticle => $composableBuilder(
    column: $table.orderInArticle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sentenceContext => $composableBuilder(
    column: $table.sentenceContext,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ArticleWordTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ArticleWordTableTable> {
  $$ArticleWordTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get articleId =>
      $composableBuilder(column: $table.articleId, builder: (column) => column);

  GeneratedColumn<String> get wordId =>
      $composableBuilder(column: $table.wordId, builder: (column) => column);

  GeneratedColumn<int> get orderInArticle => $composableBuilder(
    column: $table.orderInArticle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sentenceContext => $composableBuilder(
    column: $table.sentenceContext,
    builder: (column) => column,
  );
}

class $$ArticleWordTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ArticleWordTableTable,
          ArticleWordTableData,
          $$ArticleWordTableTableFilterComposer,
          $$ArticleWordTableTableOrderingComposer,
          $$ArticleWordTableTableAnnotationComposer,
          $$ArticleWordTableTableCreateCompanionBuilder,
          $$ArticleWordTableTableUpdateCompanionBuilder,
          (
            ArticleWordTableData,
            BaseReferences<
              _$AppDatabase,
              $ArticleWordTableTable,
              ArticleWordTableData
            >,
          ),
          ArticleWordTableData,
          PrefetchHooks Function()
        > {
  $$ArticleWordTableTableTableManager(
    _$AppDatabase db,
    $ArticleWordTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ArticleWordTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ArticleWordTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ArticleWordTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> articleId = const Value.absent(),
                Value<String> wordId = const Value.absent(),
                Value<int> orderInArticle = const Value.absent(),
                Value<String> sentenceContext = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ArticleWordTableCompanion(
                articleId: articleId,
                wordId: wordId,
                orderInArticle: orderInArticle,
                sentenceContext: sentenceContext,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String articleId,
                required String wordId,
                required int orderInArticle,
                required String sentenceContext,
                Value<int> rowid = const Value.absent(),
              }) => ArticleWordTableCompanion.insert(
                articleId: articleId,
                wordId: wordId,
                orderInArticle: orderInArticle,
                sentenceContext: sentenceContext,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ArticleWordTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ArticleWordTableTable,
      ArticleWordTableData,
      $$ArticleWordTableTableFilterComposer,
      $$ArticleWordTableTableOrderingComposer,
      $$ArticleWordTableTableAnnotationComposer,
      $$ArticleWordTableTableCreateCompanionBuilder,
      $$ArticleWordTableTableUpdateCompanionBuilder,
      (
        ArticleWordTableData,
        BaseReferences<
          _$AppDatabase,
          $ArticleWordTableTable,
          ArticleWordTableData
        >,
      ),
      ArticleWordTableData,
      PrefetchHooks Function()
    >;
typedef $$UserWordTableTableCreateCompanionBuilder =
    UserWordTableCompanion Function({
      required String wordId,
      required String scopeType,
      required String scopeId,
      required String status,
      required DateTime nextReviewAt,
      required int reviewCount,
      required double easeFactor,
      required int interval,
      Value<DateTime?> lastReviewedAt,
      Value<String?> sourceArticleId,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$UserWordTableTableUpdateCompanionBuilder =
    UserWordTableCompanion Function({
      Value<String> wordId,
      Value<String> scopeType,
      Value<String> scopeId,
      Value<String> status,
      Value<DateTime> nextReviewAt,
      Value<int> reviewCount,
      Value<double> easeFactor,
      Value<int> interval,
      Value<DateTime?> lastReviewedAt,
      Value<String?> sourceArticleId,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$UserWordTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserWordTableTable> {
  $$UserWordTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get wordId => $composableBuilder(
    column: $table.wordId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scopeType => $composableBuilder(
    column: $table.scopeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scopeId => $composableBuilder(
    column: $table.scopeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get interval => $composableBuilder(
    column: $table.interval,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceArticleId => $composableBuilder(
    column: $table.sourceArticleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserWordTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserWordTableTable> {
  $$UserWordTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get wordId => $composableBuilder(
    column: $table.wordId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scopeType => $composableBuilder(
    column: $table.scopeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scopeId => $composableBuilder(
    column: $table.scopeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get interval => $composableBuilder(
    column: $table.interval,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceArticleId => $composableBuilder(
    column: $table.sourceArticleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserWordTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserWordTableTable> {
  $$UserWordTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get wordId =>
      $composableBuilder(column: $table.wordId, builder: (column) => column);

  GeneratedColumn<String> get scopeType =>
      $composableBuilder(column: $table.scopeType, builder: (column) => column);

  GeneratedColumn<String> get scopeId =>
      $composableBuilder(column: $table.scopeId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get interval =>
      $composableBuilder(column: $table.interval, builder: (column) => column);

  GeneratedColumn<DateTime> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceArticleId => $composableBuilder(
    column: $table.sourceArticleId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$UserWordTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserWordTableTable,
          UserWordTableData,
          $$UserWordTableTableFilterComposer,
          $$UserWordTableTableOrderingComposer,
          $$UserWordTableTableAnnotationComposer,
          $$UserWordTableTableCreateCompanionBuilder,
          $$UserWordTableTableUpdateCompanionBuilder,
          (
            UserWordTableData,
            BaseReferences<
              _$AppDatabase,
              $UserWordTableTable,
              UserWordTableData
            >,
          ),
          UserWordTableData,
          PrefetchHooks Function()
        > {
  $$UserWordTableTableTableManager(_$AppDatabase db, $UserWordTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserWordTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserWordTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserWordTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> wordId = const Value.absent(),
                Value<String> scopeType = const Value.absent(),
                Value<String> scopeId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> nextReviewAt = const Value.absent(),
                Value<int> reviewCount = const Value.absent(),
                Value<double> easeFactor = const Value.absent(),
                Value<int> interval = const Value.absent(),
                Value<DateTime?> lastReviewedAt = const Value.absent(),
                Value<String?> sourceArticleId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserWordTableCompanion(
                wordId: wordId,
                scopeType: scopeType,
                scopeId: scopeId,
                status: status,
                nextReviewAt: nextReviewAt,
                reviewCount: reviewCount,
                easeFactor: easeFactor,
                interval: interval,
                lastReviewedAt: lastReviewedAt,
                sourceArticleId: sourceArticleId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String wordId,
                required String scopeType,
                required String scopeId,
                required String status,
                required DateTime nextReviewAt,
                required int reviewCount,
                required double easeFactor,
                required int interval,
                Value<DateTime?> lastReviewedAt = const Value.absent(),
                Value<String?> sourceArticleId = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => UserWordTableCompanion.insert(
                wordId: wordId,
                scopeType: scopeType,
                scopeId: scopeId,
                status: status,
                nextReviewAt: nextReviewAt,
                reviewCount: reviewCount,
                easeFactor: easeFactor,
                interval: interval,
                lastReviewedAt: lastReviewedAt,
                sourceArticleId: sourceArticleId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserWordTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserWordTableTable,
      UserWordTableData,
      $$UserWordTableTableFilterComposer,
      $$UserWordTableTableOrderingComposer,
      $$UserWordTableTableAnnotationComposer,
      $$UserWordTableTableCreateCompanionBuilder,
      $$UserWordTableTableUpdateCompanionBuilder,
      (
        UserWordTableData,
        BaseReferences<_$AppDatabase, $UserWordTableTable, UserWordTableData>,
      ),
      UserWordTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserProfileTableTableTableManager get userProfileTable =>
      $$UserProfileTableTableTableManager(_db, _db.userProfileTable);
  $$ExtensionModuleTableTableTableManager get extensionModuleTable =>
      $$ExtensionModuleTableTableTableManager(_db, _db.extensionModuleTable);
  $$UserExtensionModuleTableTableTableManager get userExtensionModuleTable =>
      $$UserExtensionModuleTableTableTableManager(
        _db,
        _db.userExtensionModuleTable,
      );
  $$ArticleTableTableTableManager get articleTable =>
      $$ArticleTableTableTableManager(_db, _db.articleTable);
  $$WordTableTableTableManager get wordTable =>
      $$WordTableTableTableManager(_db, _db.wordTable);
  $$ArticleWordTableTableTableManager get articleWordTable =>
      $$ArticleWordTableTableTableManager(_db, _db.articleWordTable);
  $$UserWordTableTableTableManager get userWordTable =>
      $$UserWordTableTableTableManager(_db, _db.userWordTable);
}
