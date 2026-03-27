// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reminderHourMeta = const VerificationMeta(
    'reminderHour',
  );
  @override
  late final GeneratedColumn<int> reminderHour = GeneratedColumn<int>(
    'reminder_hour',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderMinuteMeta = const VerificationMeta(
    'reminderMinute',
  );
  @override
  late final GeneratedColumn<int> reminderMinute = GeneratedColumn<int>(
    'reminder_minute',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _cooldownMinutesMeta = const VerificationMeta(
    'cooldownMinutes',
  );
  @override
  late final GeneratedColumn<int> cooldownMinutes = GeneratedColumn<int>(
    'cooldown_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(defaultCooldownMinutes),
  );
  static const VerificationMeta _lastBackupAtMeta = const VerificationMeta(
    'lastBackupAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastBackupAt = GeneratedColumn<DateTime>(
    'last_backup_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    onboardingCompleted,
    reminderHour,
    reminderMinute,
    notificationsEnabled,
    cooldownMinutes,
    lastBackupAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
    }
    if (data.containsKey('reminder_hour')) {
      context.handle(
        _reminderHourMeta,
        reminderHour.isAcceptableOrUnknown(
          data['reminder_hour']!,
          _reminderHourMeta,
        ),
      );
    }
    if (data.containsKey('reminder_minute')) {
      context.handle(
        _reminderMinuteMeta,
        reminderMinute.isAcceptableOrUnknown(
          data['reminder_minute']!,
          _reminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('cooldown_minutes')) {
      context.handle(
        _cooldownMinutesMeta,
        cooldownMinutes.isAcceptableOrUnknown(
          data['cooldown_minutes']!,
          _cooldownMinutesMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_at')) {
      context.handle(
        _lastBackupAtMeta,
        lastBackupAt.isAcceptableOrUnknown(
          data['last_backup_at']!,
          _lastBackupAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
      reminderHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_hour'],
      ),
      reminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_minute'],
      ),
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
      cooldownMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cooldown_minutes'],
      )!,
      lastBackupAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_backup_at'],
      ),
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
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int id;
  final bool onboardingCompleted;
  final int? reminderHour;
  final int? reminderMinute;
  final bool notificationsEnabled;
  final int cooldownMinutes;
  final DateTime? lastBackupAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const AppSetting({
    required this.id,
    required this.onboardingCompleted,
    this.reminderHour,
    this.reminderMinute,
    required this.notificationsEnabled,
    required this.cooldownMinutes,
    this.lastBackupAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    if (!nullToAbsent || reminderHour != null) {
      map['reminder_hour'] = Variable<int>(reminderHour);
    }
    if (!nullToAbsent || reminderMinute != null) {
      map['reminder_minute'] = Variable<int>(reminderMinute);
    }
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    map['cooldown_minutes'] = Variable<int>(cooldownMinutes);
    if (!nullToAbsent || lastBackupAt != null) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      onboardingCompleted: Value(onboardingCompleted),
      reminderHour: reminderHour == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderHour),
      reminderMinute: reminderMinute == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderMinute),
      notificationsEnabled: Value(notificationsEnabled),
      cooldownMinutes: Value(cooldownMinutes),
      lastBackupAt: lastBackupAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
      reminderHour: serializer.fromJson<int?>(json['reminderHour']),
      reminderMinute: serializer.fromJson<int?>(json['reminderMinute']),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
      cooldownMinutes: serializer.fromJson<int>(json['cooldownMinutes']),
      lastBackupAt: serializer.fromJson<DateTime?>(json['lastBackupAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
      'reminderHour': serializer.toJson<int?>(reminderHour),
      'reminderMinute': serializer.toJson<int?>(reminderMinute),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
      'cooldownMinutes': serializer.toJson<int>(cooldownMinutes),
      'lastBackupAt': serializer.toJson<DateTime?>(lastBackupAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppSetting copyWith({
    int? id,
    bool? onboardingCompleted,
    Value<int?> reminderHour = const Value.absent(),
    Value<int?> reminderMinute = const Value.absent(),
    bool? notificationsEnabled,
    int? cooldownMinutes,
    Value<DateTime?> lastBackupAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => AppSetting(
    id: id ?? this.id,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    reminderHour: reminderHour.present ? reminderHour.value : this.reminderHour,
    reminderMinute: reminderMinute.present
        ? reminderMinute.value
        : this.reminderMinute,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    cooldownMinutes: cooldownMinutes ?? this.cooldownMinutes,
    lastBackupAt: lastBackupAt.present ? lastBackupAt.value : this.lastBackupAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
      reminderHour: data.reminderHour.present
          ? data.reminderHour.value
          : this.reminderHour,
      reminderMinute: data.reminderMinute.present
          ? data.reminderMinute.value
          : this.reminderMinute,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      cooldownMinutes: data.cooldownMinutes.present
          ? data.cooldownMinutes.value
          : this.cooldownMinutes,
      lastBackupAt: data.lastBackupAt.present
          ? data.lastBackupAt.value
          : this.lastBackupAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('cooldownMinutes: $cooldownMinutes, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    onboardingCompleted,
    reminderHour,
    reminderMinute,
    notificationsEnabled,
    cooldownMinutes,
    lastBackupAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.onboardingCompleted == this.onboardingCompleted &&
          other.reminderHour == this.reminderHour &&
          other.reminderMinute == this.reminderMinute &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.cooldownMinutes == this.cooldownMinutes &&
          other.lastBackupAt == this.lastBackupAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<bool> onboardingCompleted;
  final Value<int?> reminderHour;
  final Value<int?> reminderMinute;
  final Value<bool> notificationsEnabled;
  final Value<int> cooldownMinutes;
  final Value<DateTime?> lastBackupAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.cooldownMinutes = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.cooldownMinutes = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<bool>? onboardingCompleted,
    Expression<int>? reminderHour,
    Expression<int>? reminderMinute,
    Expression<bool>? notificationsEnabled,
    Expression<int>? cooldownMinutes,
    Expression<DateTime>? lastBackupAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
      if (reminderHour != null) 'reminder_hour': reminderHour,
      if (reminderMinute != null) 'reminder_minute': reminderMinute,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (cooldownMinutes != null) 'cooldown_minutes': cooldownMinutes,
      if (lastBackupAt != null) 'last_backup_at': lastBackupAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<bool>? onboardingCompleted,
    Value<int?>? reminderHour,
    Value<int?>? reminderMinute,
    Value<bool>? notificationsEnabled,
    Value<int>? cooldownMinutes,
    Value<DateTime?>? lastBackupAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      cooldownMinutes: cooldownMinutes ?? this.cooldownMinutes,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    if (reminderHour.present) {
      map['reminder_hour'] = Variable<int>(reminderHour.value);
    }
    if (reminderMinute.present) {
      map['reminder_minute'] = Variable<int>(reminderMinute.value);
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (cooldownMinutes.present) {
      map['cooldown_minutes'] = Variable<int>(cooldownMinutes.value);
    }
    if (lastBackupAt.present) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('cooldownMinutes: $cooldownMinutes, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $GateSessionsTable extends GateSessions
    with TableInfo<$GateSessionsTable, GateSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GateSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, bool>, String>
  checksJson = GeneratedColumn<String>(
    'checks_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, bool>>($GateSessionsTable.$converterchecksJson);
  static const VerificationMeta _passedMeta = const VerificationMeta('passed');
  @override
  late final GeneratedColumn<bool> passed = GeneratedColumn<bool>(
    'passed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("passed" IN (0, 1))',
    ),
  );
  static const VerificationMeta _proceededToTradeMeta = const VerificationMeta(
    'proceededToTrade',
  );
  @override
  late final GeneratedColumn<bool> proceededToTrade = GeneratedColumn<bool>(
    'proceeded_to_trade',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("proceeded_to_trade" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    timestamp,
    checksJson,
    passed,
    proceededToTrade,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'gate_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<GateSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('passed')) {
      context.handle(
        _passedMeta,
        passed.isAcceptableOrUnknown(data['passed']!, _passedMeta),
      );
    } else if (isInserting) {
      context.missing(_passedMeta);
    }
    if (data.containsKey('proceeded_to_trade')) {
      context.handle(
        _proceededToTradeMeta,
        proceededToTrade.isAcceptableOrUnknown(
          data['proceeded_to_trade']!,
          _proceededToTradeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GateSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GateSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      checksJson: $GateSessionsTable.$converterchecksJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}checks_json'],
        )!,
      ),
      passed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}passed'],
      )!,
      proceededToTrade: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}proceeded_to_trade'],
      ),
    );
  }

  @override
  $GateSessionsTable createAlias(String alias) {
    return $GateSessionsTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, bool>, String> $converterchecksJson =
      const BoolMapConverter();
}

class GateSession extends DataClass implements Insertable<GateSession> {
  final String id;
  final DateTime timestamp;
  final Map<String, bool> checksJson;
  final bool passed;
  final bool? proceededToTrade;
  const GateSession({
    required this.id,
    required this.timestamp,
    required this.checksJson,
    required this.passed,
    this.proceededToTrade,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['timestamp'] = Variable<DateTime>(timestamp);
    {
      map['checks_json'] = Variable<String>(
        $GateSessionsTable.$converterchecksJson.toSql(checksJson),
      );
    }
    map['passed'] = Variable<bool>(passed);
    if (!nullToAbsent || proceededToTrade != null) {
      map['proceeded_to_trade'] = Variable<bool>(proceededToTrade);
    }
    return map;
  }

  GateSessionsCompanion toCompanion(bool nullToAbsent) {
    return GateSessionsCompanion(
      id: Value(id),
      timestamp: Value(timestamp),
      checksJson: Value(checksJson),
      passed: Value(passed),
      proceededToTrade: proceededToTrade == null && nullToAbsent
          ? const Value.absent()
          : Value(proceededToTrade),
    );
  }

  factory GateSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GateSession(
      id: serializer.fromJson<String>(json['id']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      checksJson: serializer.fromJson<Map<String, bool>>(json['checksJson']),
      passed: serializer.fromJson<bool>(json['passed']),
      proceededToTrade: serializer.fromJson<bool?>(json['proceededToTrade']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'checksJson': serializer.toJson<Map<String, bool>>(checksJson),
      'passed': serializer.toJson<bool>(passed),
      'proceededToTrade': serializer.toJson<bool?>(proceededToTrade),
    };
  }

  GateSession copyWith({
    String? id,
    DateTime? timestamp,
    Map<String, bool>? checksJson,
    bool? passed,
    Value<bool?> proceededToTrade = const Value.absent(),
  }) => GateSession(
    id: id ?? this.id,
    timestamp: timestamp ?? this.timestamp,
    checksJson: checksJson ?? this.checksJson,
    passed: passed ?? this.passed,
    proceededToTrade: proceededToTrade.present
        ? proceededToTrade.value
        : this.proceededToTrade,
  );
  GateSession copyWithCompanion(GateSessionsCompanion data) {
    return GateSession(
      id: data.id.present ? data.id.value : this.id,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      checksJson: data.checksJson.present
          ? data.checksJson.value
          : this.checksJson,
      passed: data.passed.present ? data.passed.value : this.passed,
      proceededToTrade: data.proceededToTrade.present
          ? data.proceededToTrade.value
          : this.proceededToTrade,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GateSession(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('checksJson: $checksJson, ')
          ..write('passed: $passed, ')
          ..write('proceededToTrade: $proceededToTrade')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, timestamp, checksJson, passed, proceededToTrade);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GateSession &&
          other.id == this.id &&
          other.timestamp == this.timestamp &&
          other.checksJson == this.checksJson &&
          other.passed == this.passed &&
          other.proceededToTrade == this.proceededToTrade);
}

class GateSessionsCompanion extends UpdateCompanion<GateSession> {
  final Value<String> id;
  final Value<DateTime> timestamp;
  final Value<Map<String, bool>> checksJson;
  final Value<bool> passed;
  final Value<bool?> proceededToTrade;
  final Value<int> rowid;
  const GateSessionsCompanion({
    this.id = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.checksJson = const Value.absent(),
    this.passed = const Value.absent(),
    this.proceededToTrade = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GateSessionsCompanion.insert({
    required String id,
    required DateTime timestamp,
    this.checksJson = const Value.absent(),
    required bool passed,
    this.proceededToTrade = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       timestamp = Value(timestamp),
       passed = Value(passed);
  static Insertable<GateSession> custom({
    Expression<String>? id,
    Expression<DateTime>? timestamp,
    Expression<String>? checksJson,
    Expression<bool>? passed,
    Expression<bool>? proceededToTrade,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (timestamp != null) 'timestamp': timestamp,
      if (checksJson != null) 'checks_json': checksJson,
      if (passed != null) 'passed': passed,
      if (proceededToTrade != null) 'proceeded_to_trade': proceededToTrade,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GateSessionsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? timestamp,
    Value<Map<String, bool>>? checksJson,
    Value<bool>? passed,
    Value<bool?>? proceededToTrade,
    Value<int>? rowid,
  }) {
    return GateSessionsCompanion(
      id: id ?? this.id,
      timestamp: timestamp ?? this.timestamp,
      checksJson: checksJson ?? this.checksJson,
      passed: passed ?? this.passed,
      proceededToTrade: proceededToTrade ?? this.proceededToTrade,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (checksJson.present) {
      map['checks_json'] = Variable<String>(
        $GateSessionsTable.$converterchecksJson.toSql(checksJson.value),
      );
    }
    if (passed.present) {
      map['passed'] = Variable<bool>(passed.value);
    }
    if (proceededToTrade.present) {
      map['proceeded_to_trade'] = Variable<bool>(proceededToTrade.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GateSessionsCompanion(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('checksJson: $checksJson, ')
          ..write('passed: $passed, ')
          ..write('proceededToTrade: $proceededToTrade, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FomoResetSessionsTable extends FomoResetSessions
    with TableInfo<$FomoResetSessionsTable, FomoResetSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FomoResetSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> answers =
      GeneratedColumn<String>(
        'answers',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($FomoResetSessionsTable.$converteranswers);
  static const VerificationMeta _cooldownCompletedMeta = const VerificationMeta(
    'cooldownCompleted',
  );
  @override
  late final GeneratedColumn<bool> cooldownCompleted = GeneratedColumn<bool>(
    'cooldown_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("cooldown_completed" IN (0, 1))',
    ),
  );
  static const VerificationMeta _tradedAfterMeta = const VerificationMeta(
    'tradedAfter',
  );
  @override
  late final GeneratedColumn<bool> tradedAfter = GeneratedColumn<bool>(
    'traded_after',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("traded_after" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    timestamp,
    durationSeconds,
    answers,
    cooldownCompleted,
    tradedAfter,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fomo_reset_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FomoResetSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationSecondsMeta);
    }
    if (data.containsKey('cooldown_completed')) {
      context.handle(
        _cooldownCompletedMeta,
        cooldownCompleted.isAcceptableOrUnknown(
          data['cooldown_completed']!,
          _cooldownCompletedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cooldownCompletedMeta);
    }
    if (data.containsKey('traded_after')) {
      context.handle(
        _tradedAfterMeta,
        tradedAfter.isAcceptableOrUnknown(
          data['traded_after']!,
          _tradedAfterMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FomoResetSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FomoResetSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      )!,
      answers: $FomoResetSessionsTable.$converteranswers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}answers'],
        )!,
      ),
      cooldownCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}cooldown_completed'],
      )!,
      tradedAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}traded_after'],
      ),
    );
  }

  @override
  $FomoResetSessionsTable createAlias(String alias) {
    return $FomoResetSessionsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converteranswers =
      const StringListConverter();
}

class FomoResetSession extends DataClass
    implements Insertable<FomoResetSession> {
  final String id;
  final DateTime timestamp;
  final int durationSeconds;
  final List<String> answers;
  final bool cooldownCompleted;
  final bool? tradedAfter;
  const FomoResetSession({
    required this.id,
    required this.timestamp,
    required this.durationSeconds,
    required this.answers,
    required this.cooldownCompleted,
    this.tradedAfter,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    {
      map['answers'] = Variable<String>(
        $FomoResetSessionsTable.$converteranswers.toSql(answers),
      );
    }
    map['cooldown_completed'] = Variable<bool>(cooldownCompleted);
    if (!nullToAbsent || tradedAfter != null) {
      map['traded_after'] = Variable<bool>(tradedAfter);
    }
    return map;
  }

  FomoResetSessionsCompanion toCompanion(bool nullToAbsent) {
    return FomoResetSessionsCompanion(
      id: Value(id),
      timestamp: Value(timestamp),
      durationSeconds: Value(durationSeconds),
      answers: Value(answers),
      cooldownCompleted: Value(cooldownCompleted),
      tradedAfter: tradedAfter == null && nullToAbsent
          ? const Value.absent()
          : Value(tradedAfter),
    );
  }

  factory FomoResetSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FomoResetSession(
      id: serializer.fromJson<String>(json['id']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      answers: serializer.fromJson<List<String>>(json['answers']),
      cooldownCompleted: serializer.fromJson<bool>(json['cooldownCompleted']),
      tradedAfter: serializer.fromJson<bool?>(json['tradedAfter']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'answers': serializer.toJson<List<String>>(answers),
      'cooldownCompleted': serializer.toJson<bool>(cooldownCompleted),
      'tradedAfter': serializer.toJson<bool?>(tradedAfter),
    };
  }

  FomoResetSession copyWith({
    String? id,
    DateTime? timestamp,
    int? durationSeconds,
    List<String>? answers,
    bool? cooldownCompleted,
    Value<bool?> tradedAfter = const Value.absent(),
  }) => FomoResetSession(
    id: id ?? this.id,
    timestamp: timestamp ?? this.timestamp,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    answers: answers ?? this.answers,
    cooldownCompleted: cooldownCompleted ?? this.cooldownCompleted,
    tradedAfter: tradedAfter.present ? tradedAfter.value : this.tradedAfter,
  );
  FomoResetSession copyWithCompanion(FomoResetSessionsCompanion data) {
    return FomoResetSession(
      id: data.id.present ? data.id.value : this.id,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      answers: data.answers.present ? data.answers.value : this.answers,
      cooldownCompleted: data.cooldownCompleted.present
          ? data.cooldownCompleted.value
          : this.cooldownCompleted,
      tradedAfter: data.tradedAfter.present
          ? data.tradedAfter.value
          : this.tradedAfter,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FomoResetSession(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('answers: $answers, ')
          ..write('cooldownCompleted: $cooldownCompleted, ')
          ..write('tradedAfter: $tradedAfter')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    timestamp,
    durationSeconds,
    answers,
    cooldownCompleted,
    tradedAfter,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FomoResetSession &&
          other.id == this.id &&
          other.timestamp == this.timestamp &&
          other.durationSeconds == this.durationSeconds &&
          other.answers == this.answers &&
          other.cooldownCompleted == this.cooldownCompleted &&
          other.tradedAfter == this.tradedAfter);
}

class FomoResetSessionsCompanion extends UpdateCompanion<FomoResetSession> {
  final Value<String> id;
  final Value<DateTime> timestamp;
  final Value<int> durationSeconds;
  final Value<List<String>> answers;
  final Value<bool> cooldownCompleted;
  final Value<bool?> tradedAfter;
  final Value<int> rowid;
  const FomoResetSessionsCompanion({
    this.id = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.answers = const Value.absent(),
    this.cooldownCompleted = const Value.absent(),
    this.tradedAfter = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FomoResetSessionsCompanion.insert({
    required String id,
    required DateTime timestamp,
    required int durationSeconds,
    this.answers = const Value.absent(),
    required bool cooldownCompleted,
    this.tradedAfter = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       timestamp = Value(timestamp),
       durationSeconds = Value(durationSeconds),
       cooldownCompleted = Value(cooldownCompleted);
  static Insertable<FomoResetSession> custom({
    Expression<String>? id,
    Expression<DateTime>? timestamp,
    Expression<int>? durationSeconds,
    Expression<String>? answers,
    Expression<bool>? cooldownCompleted,
    Expression<bool>? tradedAfter,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (timestamp != null) 'timestamp': timestamp,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (answers != null) 'answers': answers,
      if (cooldownCompleted != null) 'cooldown_completed': cooldownCompleted,
      if (tradedAfter != null) 'traded_after': tradedAfter,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FomoResetSessionsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? timestamp,
    Value<int>? durationSeconds,
    Value<List<String>>? answers,
    Value<bool>? cooldownCompleted,
    Value<bool?>? tradedAfter,
    Value<int>? rowid,
  }) {
    return FomoResetSessionsCompanion(
      id: id ?? this.id,
      timestamp: timestamp ?? this.timestamp,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      answers: answers ?? this.answers,
      cooldownCompleted: cooldownCompleted ?? this.cooldownCompleted,
      tradedAfter: tradedAfter ?? this.tradedAfter,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (answers.present) {
      map['answers'] = Variable<String>(
        $FomoResetSessionsTable.$converteranswers.toSql(answers.value),
      );
    }
    if (cooldownCompleted.present) {
      map['cooldown_completed'] = Variable<bool>(cooldownCompleted.value);
    }
    if (tradedAfter.present) {
      map['traded_after'] = Variable<bool>(tradedAfter.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FomoResetSessionsCompanion(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('answers: $answers, ')
          ..write('cooldownCompleted: $cooldownCompleted, ')
          ..write('tradedAfter: $tradedAfter, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EmotionLogsTable extends EmotionLogs
    with TableInfo<$EmotionLogsTable, EmotionLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmotionLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<EmotionType, int> emotion =
      GeneratedColumn<int>(
        'emotion',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<EmotionType>($EmotionLogsTable.$converteremotion);
  @override
  late final GeneratedColumnWithTypeConverter<TriggerTag, int> triggerTag =
      GeneratedColumn<int>(
        'trigger_tag',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<TriggerTag>($EmotionLogsTable.$convertertriggerTag);
  static const VerificationMeta _triggerNoteMeta = const VerificationMeta(
    'triggerNote',
  );
  @override
  late final GeneratedColumn<String> triggerNote = GeneratedColumn<String>(
    'trigger_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _didTradeMeta = const VerificationMeta(
    'didTrade',
  );
  @override
  late final GeneratedColumn<bool> didTrade = GeneratedColumn<bool>(
    'did_trade',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("did_trade" IN (0, 1))',
    ),
  );
  static const VerificationMeta _regretRatingMeta = const VerificationMeta(
    'regretRating',
  );
  @override
  late final GeneratedColumn<int> regretRating = GeneratedColumn<int>(
    'regret_rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    timestamp,
    emotion,
    triggerTag,
    triggerNote,
    didTrade,
    regretRating,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'emotion_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmotionLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('trigger_note')) {
      context.handle(
        _triggerNoteMeta,
        triggerNote.isAcceptableOrUnknown(
          data['trigger_note']!,
          _triggerNoteMeta,
        ),
      );
    }
    if (data.containsKey('did_trade')) {
      context.handle(
        _didTradeMeta,
        didTrade.isAcceptableOrUnknown(data['did_trade']!, _didTradeMeta),
      );
    } else if (isInserting) {
      context.missing(_didTradeMeta);
    }
    if (data.containsKey('regret_rating')) {
      context.handle(
        _regretRatingMeta,
        regretRating.isAcceptableOrUnknown(
          data['regret_rating']!,
          _regretRatingMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EmotionLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmotionLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      emotion: $EmotionLogsTable.$converteremotion.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}emotion'],
        )!,
      ),
      triggerTag: $EmotionLogsTable.$convertertriggerTag.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}trigger_tag'],
        )!,
      ),
      triggerNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trigger_note'],
      ),
      didTrade: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}did_trade'],
      )!,
      regretRating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}regret_rating'],
      ),
    );
  }

  @override
  $EmotionLogsTable createAlias(String alias) {
    return $EmotionLogsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<EmotionType, int, int> $converteremotion =
      const EnumIndexConverter<EmotionType>(EmotionType.values);
  static JsonTypeConverter2<TriggerTag, int, int> $convertertriggerTag =
      const EnumIndexConverter<TriggerTag>(TriggerTag.values);
}

class EmotionLog extends DataClass implements Insertable<EmotionLog> {
  final String id;
  final DateTime timestamp;
  final EmotionType emotion;
  final TriggerTag triggerTag;
  final String? triggerNote;
  final bool didTrade;
  final int? regretRating;
  const EmotionLog({
    required this.id,
    required this.timestamp,
    required this.emotion,
    required this.triggerTag,
    this.triggerNote,
    required this.didTrade,
    this.regretRating,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['timestamp'] = Variable<DateTime>(timestamp);
    {
      map['emotion'] = Variable<int>(
        $EmotionLogsTable.$converteremotion.toSql(emotion),
      );
    }
    {
      map['trigger_tag'] = Variable<int>(
        $EmotionLogsTable.$convertertriggerTag.toSql(triggerTag),
      );
    }
    if (!nullToAbsent || triggerNote != null) {
      map['trigger_note'] = Variable<String>(triggerNote);
    }
    map['did_trade'] = Variable<bool>(didTrade);
    if (!nullToAbsent || regretRating != null) {
      map['regret_rating'] = Variable<int>(regretRating);
    }
    return map;
  }

  EmotionLogsCompanion toCompanion(bool nullToAbsent) {
    return EmotionLogsCompanion(
      id: Value(id),
      timestamp: Value(timestamp),
      emotion: Value(emotion),
      triggerTag: Value(triggerTag),
      triggerNote: triggerNote == null && nullToAbsent
          ? const Value.absent()
          : Value(triggerNote),
      didTrade: Value(didTrade),
      regretRating: regretRating == null && nullToAbsent
          ? const Value.absent()
          : Value(regretRating),
    );
  }

  factory EmotionLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmotionLog(
      id: serializer.fromJson<String>(json['id']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      emotion: $EmotionLogsTable.$converteremotion.fromJson(
        serializer.fromJson<int>(json['emotion']),
      ),
      triggerTag: $EmotionLogsTable.$convertertriggerTag.fromJson(
        serializer.fromJson<int>(json['triggerTag']),
      ),
      triggerNote: serializer.fromJson<String?>(json['triggerNote']),
      didTrade: serializer.fromJson<bool>(json['didTrade']),
      regretRating: serializer.fromJson<int?>(json['regretRating']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'emotion': serializer.toJson<int>(
        $EmotionLogsTable.$converteremotion.toJson(emotion),
      ),
      'triggerTag': serializer.toJson<int>(
        $EmotionLogsTable.$convertertriggerTag.toJson(triggerTag),
      ),
      'triggerNote': serializer.toJson<String?>(triggerNote),
      'didTrade': serializer.toJson<bool>(didTrade),
      'regretRating': serializer.toJson<int?>(regretRating),
    };
  }

  EmotionLog copyWith({
    String? id,
    DateTime? timestamp,
    EmotionType? emotion,
    TriggerTag? triggerTag,
    Value<String?> triggerNote = const Value.absent(),
    bool? didTrade,
    Value<int?> regretRating = const Value.absent(),
  }) => EmotionLog(
    id: id ?? this.id,
    timestamp: timestamp ?? this.timestamp,
    emotion: emotion ?? this.emotion,
    triggerTag: triggerTag ?? this.triggerTag,
    triggerNote: triggerNote.present ? triggerNote.value : this.triggerNote,
    didTrade: didTrade ?? this.didTrade,
    regretRating: regretRating.present ? regretRating.value : this.regretRating,
  );
  EmotionLog copyWithCompanion(EmotionLogsCompanion data) {
    return EmotionLog(
      id: data.id.present ? data.id.value : this.id,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      emotion: data.emotion.present ? data.emotion.value : this.emotion,
      triggerTag: data.triggerTag.present
          ? data.triggerTag.value
          : this.triggerTag,
      triggerNote: data.triggerNote.present
          ? data.triggerNote.value
          : this.triggerNote,
      didTrade: data.didTrade.present ? data.didTrade.value : this.didTrade,
      regretRating: data.regretRating.present
          ? data.regretRating.value
          : this.regretRating,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmotionLog(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('emotion: $emotion, ')
          ..write('triggerTag: $triggerTag, ')
          ..write('triggerNote: $triggerNote, ')
          ..write('didTrade: $didTrade, ')
          ..write('regretRating: $regretRating')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    timestamp,
    emotion,
    triggerTag,
    triggerNote,
    didTrade,
    regretRating,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmotionLog &&
          other.id == this.id &&
          other.timestamp == this.timestamp &&
          other.emotion == this.emotion &&
          other.triggerTag == this.triggerTag &&
          other.triggerNote == this.triggerNote &&
          other.didTrade == this.didTrade &&
          other.regretRating == this.regretRating);
}

class EmotionLogsCompanion extends UpdateCompanion<EmotionLog> {
  final Value<String> id;
  final Value<DateTime> timestamp;
  final Value<EmotionType> emotion;
  final Value<TriggerTag> triggerTag;
  final Value<String?> triggerNote;
  final Value<bool> didTrade;
  final Value<int?> regretRating;
  final Value<int> rowid;
  const EmotionLogsCompanion({
    this.id = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.emotion = const Value.absent(),
    this.triggerTag = const Value.absent(),
    this.triggerNote = const Value.absent(),
    this.didTrade = const Value.absent(),
    this.regretRating = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EmotionLogsCompanion.insert({
    required String id,
    required DateTime timestamp,
    required EmotionType emotion,
    required TriggerTag triggerTag,
    this.triggerNote = const Value.absent(),
    required bool didTrade,
    this.regretRating = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       timestamp = Value(timestamp),
       emotion = Value(emotion),
       triggerTag = Value(triggerTag),
       didTrade = Value(didTrade);
  static Insertable<EmotionLog> custom({
    Expression<String>? id,
    Expression<DateTime>? timestamp,
    Expression<int>? emotion,
    Expression<int>? triggerTag,
    Expression<String>? triggerNote,
    Expression<bool>? didTrade,
    Expression<int>? regretRating,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (timestamp != null) 'timestamp': timestamp,
      if (emotion != null) 'emotion': emotion,
      if (triggerTag != null) 'trigger_tag': triggerTag,
      if (triggerNote != null) 'trigger_note': triggerNote,
      if (didTrade != null) 'did_trade': didTrade,
      if (regretRating != null) 'regret_rating': regretRating,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EmotionLogsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? timestamp,
    Value<EmotionType>? emotion,
    Value<TriggerTag>? triggerTag,
    Value<String?>? triggerNote,
    Value<bool>? didTrade,
    Value<int?>? regretRating,
    Value<int>? rowid,
  }) {
    return EmotionLogsCompanion(
      id: id ?? this.id,
      timestamp: timestamp ?? this.timestamp,
      emotion: emotion ?? this.emotion,
      triggerTag: triggerTag ?? this.triggerTag,
      triggerNote: triggerNote ?? this.triggerNote,
      didTrade: didTrade ?? this.didTrade,
      regretRating: regretRating ?? this.regretRating,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (emotion.present) {
      map['emotion'] = Variable<int>(
        $EmotionLogsTable.$converteremotion.toSql(emotion.value),
      );
    }
    if (triggerTag.present) {
      map['trigger_tag'] = Variable<int>(
        $EmotionLogsTable.$convertertriggerTag.toSql(triggerTag.value),
      );
    }
    if (triggerNote.present) {
      map['trigger_note'] = Variable<String>(triggerNote.value);
    }
    if (didTrade.present) {
      map['did_trade'] = Variable<bool>(didTrade.value);
    }
    if (regretRating.present) {
      map['regret_rating'] = Variable<int>(regretRating.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmotionLogsCompanion(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('emotion: $emotion, ')
          ..write('triggerTag: $triggerTag, ')
          ..write('triggerNote: $triggerNote, ')
          ..write('didTrade: $didTrade, ')
          ..write('regretRating: $regretRating, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ResetDraftsTable extends ResetDrafts
    with TableInfo<$ResetDraftsTable, ResetDraft> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ResetDraftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ResetStage, int> stage =
      GeneratedColumn<int>(
        'stage',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<ResetStage>($ResetDraftsTable.$converterstage);
  static const VerificationMeta _stageStartedAtMeta = const VerificationMeta(
    'stageStartedAt',
  );
  @override
  late final GeneratedColumn<DateTime> stageStartedAt =
      GeneratedColumn<DateTime>(
        'stage_started_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _stageDurationSecondsMeta =
      const VerificationMeta('stageDurationSeconds');
  @override
  late final GeneratedColumn<int> stageDurationSeconds = GeneratedColumn<int>(
    'stage_duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> answers =
      GeneratedColumn<String>(
        'answers',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($ResetDraftsTable.$converteranswers);
  static const VerificationMeta _currentQuestionIndexMeta =
      const VerificationMeta('currentQuestionIndex');
  @override
  late final GeneratedColumn<int> currentQuestionIndex = GeneratedColumn<int>(
    'current_question_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    stage,
    stageStartedAt,
    stageDurationSeconds,
    answers,
    currentQuestionIndex,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reset_drafts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ResetDraft> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('stage_started_at')) {
      context.handle(
        _stageStartedAtMeta,
        stageStartedAt.isAcceptableOrUnknown(
          data['stage_started_at']!,
          _stageStartedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stageStartedAtMeta);
    }
    if (data.containsKey('stage_duration_seconds')) {
      context.handle(
        _stageDurationSecondsMeta,
        stageDurationSeconds.isAcceptableOrUnknown(
          data['stage_duration_seconds']!,
          _stageDurationSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stageDurationSecondsMeta);
    }
    if (data.containsKey('current_question_index')) {
      context.handle(
        _currentQuestionIndexMeta,
        currentQuestionIndex.isAcceptableOrUnknown(
          data['current_question_index']!,
          _currentQuestionIndexMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ResetDraft map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ResetDraft(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      stage: $ResetDraftsTable.$converterstage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}stage'],
        )!,
      ),
      stageStartedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}stage_started_at'],
      )!,
      stageDurationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stage_duration_seconds'],
      )!,
      answers: $ResetDraftsTable.$converteranswers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}answers'],
        )!,
      ),
      currentQuestionIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_question_index'],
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
  $ResetDraftsTable createAlias(String alias) {
    return $ResetDraftsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ResetStage, int, int> $converterstage =
      const EnumIndexConverter<ResetStage>(ResetStage.values);
  static TypeConverter<List<String>, String> $converteranswers =
      const StringListConverter();
}

class ResetDraft extends DataClass implements Insertable<ResetDraft> {
  final String id;
  final ResetStage stage;
  final DateTime stageStartedAt;
  final int stageDurationSeconds;
  final List<String> answers;
  final int currentQuestionIndex;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ResetDraft({
    required this.id,
    required this.stage,
    required this.stageStartedAt,
    required this.stageDurationSeconds,
    required this.answers,
    required this.currentQuestionIndex,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['stage'] = Variable<int>(
        $ResetDraftsTable.$converterstage.toSql(stage),
      );
    }
    map['stage_started_at'] = Variable<DateTime>(stageStartedAt);
    map['stage_duration_seconds'] = Variable<int>(stageDurationSeconds);
    {
      map['answers'] = Variable<String>(
        $ResetDraftsTable.$converteranswers.toSql(answers),
      );
    }
    map['current_question_index'] = Variable<int>(currentQuestionIndex);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ResetDraftsCompanion toCompanion(bool nullToAbsent) {
    return ResetDraftsCompanion(
      id: Value(id),
      stage: Value(stage),
      stageStartedAt: Value(stageStartedAt),
      stageDurationSeconds: Value(stageDurationSeconds),
      answers: Value(answers),
      currentQuestionIndex: Value(currentQuestionIndex),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ResetDraft.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ResetDraft(
      id: serializer.fromJson<String>(json['id']),
      stage: $ResetDraftsTable.$converterstage.fromJson(
        serializer.fromJson<int>(json['stage']),
      ),
      stageStartedAt: serializer.fromJson<DateTime>(json['stageStartedAt']),
      stageDurationSeconds: serializer.fromJson<int>(
        json['stageDurationSeconds'],
      ),
      answers: serializer.fromJson<List<String>>(json['answers']),
      currentQuestionIndex: serializer.fromJson<int>(
        json['currentQuestionIndex'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'stage': serializer.toJson<int>(
        $ResetDraftsTable.$converterstage.toJson(stage),
      ),
      'stageStartedAt': serializer.toJson<DateTime>(stageStartedAt),
      'stageDurationSeconds': serializer.toJson<int>(stageDurationSeconds),
      'answers': serializer.toJson<List<String>>(answers),
      'currentQuestionIndex': serializer.toJson<int>(currentQuestionIndex),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ResetDraft copyWith({
    String? id,
    ResetStage? stage,
    DateTime? stageStartedAt,
    int? stageDurationSeconds,
    List<String>? answers,
    int? currentQuestionIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ResetDraft(
    id: id ?? this.id,
    stage: stage ?? this.stage,
    stageStartedAt: stageStartedAt ?? this.stageStartedAt,
    stageDurationSeconds: stageDurationSeconds ?? this.stageDurationSeconds,
    answers: answers ?? this.answers,
    currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ResetDraft copyWithCompanion(ResetDraftsCompanion data) {
    return ResetDraft(
      id: data.id.present ? data.id.value : this.id,
      stage: data.stage.present ? data.stage.value : this.stage,
      stageStartedAt: data.stageStartedAt.present
          ? data.stageStartedAt.value
          : this.stageStartedAt,
      stageDurationSeconds: data.stageDurationSeconds.present
          ? data.stageDurationSeconds.value
          : this.stageDurationSeconds,
      answers: data.answers.present ? data.answers.value : this.answers,
      currentQuestionIndex: data.currentQuestionIndex.present
          ? data.currentQuestionIndex.value
          : this.currentQuestionIndex,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ResetDraft(')
          ..write('id: $id, ')
          ..write('stage: $stage, ')
          ..write('stageStartedAt: $stageStartedAt, ')
          ..write('stageDurationSeconds: $stageDurationSeconds, ')
          ..write('answers: $answers, ')
          ..write('currentQuestionIndex: $currentQuestionIndex, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    stage,
    stageStartedAt,
    stageDurationSeconds,
    answers,
    currentQuestionIndex,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ResetDraft &&
          other.id == this.id &&
          other.stage == this.stage &&
          other.stageStartedAt == this.stageStartedAt &&
          other.stageDurationSeconds == this.stageDurationSeconds &&
          other.answers == this.answers &&
          other.currentQuestionIndex == this.currentQuestionIndex &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ResetDraftsCompanion extends UpdateCompanion<ResetDraft> {
  final Value<String> id;
  final Value<ResetStage> stage;
  final Value<DateTime> stageStartedAt;
  final Value<int> stageDurationSeconds;
  final Value<List<String>> answers;
  final Value<int> currentQuestionIndex;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ResetDraftsCompanion({
    this.id = const Value.absent(),
    this.stage = const Value.absent(),
    this.stageStartedAt = const Value.absent(),
    this.stageDurationSeconds = const Value.absent(),
    this.answers = const Value.absent(),
    this.currentQuestionIndex = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ResetDraftsCompanion.insert({
    required String id,
    required ResetStage stage,
    required DateTime stageStartedAt,
    required int stageDurationSeconds,
    this.answers = const Value.absent(),
    this.currentQuestionIndex = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       stage = Value(stage),
       stageStartedAt = Value(stageStartedAt),
       stageDurationSeconds = Value(stageDurationSeconds);
  static Insertable<ResetDraft> custom({
    Expression<String>? id,
    Expression<int>? stage,
    Expression<DateTime>? stageStartedAt,
    Expression<int>? stageDurationSeconds,
    Expression<String>? answers,
    Expression<int>? currentQuestionIndex,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (stage != null) 'stage': stage,
      if (stageStartedAt != null) 'stage_started_at': stageStartedAt,
      if (stageDurationSeconds != null)
        'stage_duration_seconds': stageDurationSeconds,
      if (answers != null) 'answers': answers,
      if (currentQuestionIndex != null)
        'current_question_index': currentQuestionIndex,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ResetDraftsCompanion copyWith({
    Value<String>? id,
    Value<ResetStage>? stage,
    Value<DateTime>? stageStartedAt,
    Value<int>? stageDurationSeconds,
    Value<List<String>>? answers,
    Value<int>? currentQuestionIndex,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ResetDraftsCompanion(
      id: id ?? this.id,
      stage: stage ?? this.stage,
      stageStartedAt: stageStartedAt ?? this.stageStartedAt,
      stageDurationSeconds: stageDurationSeconds ?? this.stageDurationSeconds,
      answers: answers ?? this.answers,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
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
    if (stage.present) {
      map['stage'] = Variable<int>(
        $ResetDraftsTable.$converterstage.toSql(stage.value),
      );
    }
    if (stageStartedAt.present) {
      map['stage_started_at'] = Variable<DateTime>(stageStartedAt.value);
    }
    if (stageDurationSeconds.present) {
      map['stage_duration_seconds'] = Variable<int>(stageDurationSeconds.value);
    }
    if (answers.present) {
      map['answers'] = Variable<String>(
        $ResetDraftsTable.$converteranswers.toSql(answers.value),
      );
    }
    if (currentQuestionIndex.present) {
      map['current_question_index'] = Variable<int>(currentQuestionIndex.value);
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
    return (StringBuffer('ResetDraftsCompanion(')
          ..write('id: $id, ')
          ..write('stage: $stage, ')
          ..write('stageStartedAt: $stageStartedAt, ')
          ..write('stageDurationSeconds: $stageDurationSeconds, ')
          ..write('answers: $answers, ')
          ..write('currentQuestionIndex: $currentQuestionIndex, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FollowUpPromptsTable extends FollowUpPrompts
    with TableInfo<$FollowUpPromptsTable, FollowUpPrompt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FollowUpPromptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FollowUpKind, int> kind =
      GeneratedColumn<int>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<FollowUpKind>($FollowUpPromptsTable.$converterkind);
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _answerMeta = const VerificationMeta('answer');
  @override
  late final GeneratedColumn<bool> answer = GeneratedColumn<bool>(
    'answer',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("answer" IN (0, 1))',
    ),
  );
  static const VerificationMeta _answeredAtMeta = const VerificationMeta(
    'answeredAt',
  );
  @override
  late final GeneratedColumn<DateTime> answeredAt = GeneratedColumn<DateTime>(
    'answered_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    sessionId,
    dueAt,
    expiresAt,
    answer,
    answeredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'follow_up_prompts';
  @override
  VerificationContext validateIntegrity(
    Insertable<FollowUpPrompt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    if (data.containsKey('answer')) {
      context.handle(
        _answerMeta,
        answer.isAcceptableOrUnknown(data['answer']!, _answerMeta),
      );
    }
    if (data.containsKey('answered_at')) {
      context.handle(
        _answeredAtMeta,
        answeredAt.isAcceptableOrUnknown(data['answered_at']!, _answeredAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FollowUpPrompt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FollowUpPrompt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: $FollowUpPromptsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}kind'],
        )!,
      ),
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      )!,
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      )!,
      answer: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}answer'],
      ),
      answeredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}answered_at'],
      ),
    );
  }

  @override
  $FollowUpPromptsTable createAlias(String alias) {
    return $FollowUpPromptsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FollowUpKind, int, int> $converterkind =
      const EnumIndexConverter<FollowUpKind>(FollowUpKind.values);
}

class FollowUpPrompt extends DataClass implements Insertable<FollowUpPrompt> {
  final String id;
  final FollowUpKind kind;
  final String sessionId;
  final DateTime dueAt;
  final DateTime expiresAt;
  final bool? answer;
  final DateTime? answeredAt;
  const FollowUpPrompt({
    required this.id,
    required this.kind,
    required this.sessionId,
    required this.dueAt,
    required this.expiresAt,
    this.answer,
    this.answeredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['kind'] = Variable<int>(
        $FollowUpPromptsTable.$converterkind.toSql(kind),
      );
    }
    map['session_id'] = Variable<String>(sessionId);
    map['due_at'] = Variable<DateTime>(dueAt);
    map['expires_at'] = Variable<DateTime>(expiresAt);
    if (!nullToAbsent || answer != null) {
      map['answer'] = Variable<bool>(answer);
    }
    if (!nullToAbsent || answeredAt != null) {
      map['answered_at'] = Variable<DateTime>(answeredAt);
    }
    return map;
  }

  FollowUpPromptsCompanion toCompanion(bool nullToAbsent) {
    return FollowUpPromptsCompanion(
      id: Value(id),
      kind: Value(kind),
      sessionId: Value(sessionId),
      dueAt: Value(dueAt),
      expiresAt: Value(expiresAt),
      answer: answer == null && nullToAbsent
          ? const Value.absent()
          : Value(answer),
      answeredAt: answeredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(answeredAt),
    );
  }

  factory FollowUpPrompt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FollowUpPrompt(
      id: serializer.fromJson<String>(json['id']),
      kind: $FollowUpPromptsTable.$converterkind.fromJson(
        serializer.fromJson<int>(json['kind']),
      ),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      dueAt: serializer.fromJson<DateTime>(json['dueAt']),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
      answer: serializer.fromJson<bool?>(json['answer']),
      answeredAt: serializer.fromJson<DateTime?>(json['answeredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<int>(
        $FollowUpPromptsTable.$converterkind.toJson(kind),
      ),
      'sessionId': serializer.toJson<String>(sessionId),
      'dueAt': serializer.toJson<DateTime>(dueAt),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
      'answer': serializer.toJson<bool?>(answer),
      'answeredAt': serializer.toJson<DateTime?>(answeredAt),
    };
  }

  FollowUpPrompt copyWith({
    String? id,
    FollowUpKind? kind,
    String? sessionId,
    DateTime? dueAt,
    DateTime? expiresAt,
    Value<bool?> answer = const Value.absent(),
    Value<DateTime?> answeredAt = const Value.absent(),
  }) => FollowUpPrompt(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    sessionId: sessionId ?? this.sessionId,
    dueAt: dueAt ?? this.dueAt,
    expiresAt: expiresAt ?? this.expiresAt,
    answer: answer.present ? answer.value : this.answer,
    answeredAt: answeredAt.present ? answeredAt.value : this.answeredAt,
  );
  FollowUpPrompt copyWithCompanion(FollowUpPromptsCompanion data) {
    return FollowUpPrompt(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
      answer: data.answer.present ? data.answer.value : this.answer,
      answeredAt: data.answeredAt.present
          ? data.answeredAt.value
          : this.answeredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FollowUpPrompt(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('sessionId: $sessionId, ')
          ..write('dueAt: $dueAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('answer: $answer, ')
          ..write('answeredAt: $answeredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, kind, sessionId, dueAt, expiresAt, answer, answeredAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FollowUpPrompt &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.sessionId == this.sessionId &&
          other.dueAt == this.dueAt &&
          other.expiresAt == this.expiresAt &&
          other.answer == this.answer &&
          other.answeredAt == this.answeredAt);
}

class FollowUpPromptsCompanion extends UpdateCompanion<FollowUpPrompt> {
  final Value<String> id;
  final Value<FollowUpKind> kind;
  final Value<String> sessionId;
  final Value<DateTime> dueAt;
  final Value<DateTime> expiresAt;
  final Value<bool?> answer;
  final Value<DateTime?> answeredAt;
  final Value<int> rowid;
  const FollowUpPromptsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.answer = const Value.absent(),
    this.answeredAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FollowUpPromptsCompanion.insert({
    required String id,
    required FollowUpKind kind,
    required String sessionId,
    required DateTime dueAt,
    required DateTime expiresAt,
    this.answer = const Value.absent(),
    this.answeredAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       sessionId = Value(sessionId),
       dueAt = Value(dueAt),
       expiresAt = Value(expiresAt);
  static Insertable<FollowUpPrompt> custom({
    Expression<String>? id,
    Expression<int>? kind,
    Expression<String>? sessionId,
    Expression<DateTime>? dueAt,
    Expression<DateTime>? expiresAt,
    Expression<bool>? answer,
    Expression<DateTime>? answeredAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (sessionId != null) 'session_id': sessionId,
      if (dueAt != null) 'due_at': dueAt,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (answer != null) 'answer': answer,
      if (answeredAt != null) 'answered_at': answeredAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FollowUpPromptsCompanion copyWith({
    Value<String>? id,
    Value<FollowUpKind>? kind,
    Value<String>? sessionId,
    Value<DateTime>? dueAt,
    Value<DateTime>? expiresAt,
    Value<bool?>? answer,
    Value<DateTime?>? answeredAt,
    Value<int>? rowid,
  }) {
    return FollowUpPromptsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      sessionId: sessionId ?? this.sessionId,
      dueAt: dueAt ?? this.dueAt,
      expiresAt: expiresAt ?? this.expiresAt,
      answer: answer ?? this.answer,
      answeredAt: answeredAt ?? this.answeredAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<int>(
        $FollowUpPromptsTable.$converterkind.toSql(kind.value),
      );
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (answer.present) {
      map['answer'] = Variable<bool>(answer.value);
    }
    if (answeredAt.present) {
      map['answered_at'] = Variable<DateTime>(answeredAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FollowUpPromptsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('sessionId: $sessionId, ')
          ..write('dueAt: $dueAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('answer: $answer, ')
          ..write('answeredAt: $answeredAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $GateSessionsTable gateSessions = $GateSessionsTable(this);
  late final $FomoResetSessionsTable fomoResetSessions =
      $FomoResetSessionsTable(this);
  late final $EmotionLogsTable emotionLogs = $EmotionLogsTable(this);
  late final $ResetDraftsTable resetDrafts = $ResetDraftsTable(this);
  late final $FollowUpPromptsTable followUpPrompts = $FollowUpPromptsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    appSettings,
    gateSessions,
    fomoResetSessions,
    emotionLogs,
    resetDrafts,
    followUpPrompts,
  ];
}

typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<bool> onboardingCompleted,
      Value<int?> reminderHour,
      Value<int?> reminderMinute,
      Value<bool> notificationsEnabled,
      Value<int> cooldownMinutes,
      Value<DateTime?> lastBackupAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<bool> onboardingCompleted,
      Value<int?> reminderHour,
      Value<int?> reminderMinute,
      Value<bool> notificationsEnabled,
      Value<int> cooldownMinutes,
      Value<DateTime?> lastBackupAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cooldownMinutes => $composableBuilder(
    column: $table.cooldownMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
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

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cooldownMinutes => $composableBuilder(
    column: $table.cooldownMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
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

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cooldownMinutes => $composableBuilder(
    column: $table.cooldownMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<int?> reminderHour = const Value.absent(),
                Value<int?> reminderMinute = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<int> cooldownMinutes = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                onboardingCompleted: onboardingCompleted,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                notificationsEnabled: notificationsEnabled,
                cooldownMinutes: cooldownMinutes,
                lastBackupAt: lastBackupAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<int?> reminderHour = const Value.absent(),
                Value<int?> reminderMinute = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<int> cooldownMinutes = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                onboardingCompleted: onboardingCompleted,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                notificationsEnabled: notificationsEnabled,
                cooldownMinutes: cooldownMinutes,
                lastBackupAt: lastBackupAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$GateSessionsTableCreateCompanionBuilder =
    GateSessionsCompanion Function({
      required String id,
      required DateTime timestamp,
      Value<Map<String, bool>> checksJson,
      required bool passed,
      Value<bool?> proceededToTrade,
      Value<int> rowid,
    });
typedef $$GateSessionsTableUpdateCompanionBuilder =
    GateSessionsCompanion Function({
      Value<String> id,
      Value<DateTime> timestamp,
      Value<Map<String, bool>> checksJson,
      Value<bool> passed,
      Value<bool?> proceededToTrade,
      Value<int> rowid,
    });

class $$GateSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $GateSessionsTable> {
  $$GateSessionsTableFilterComposer({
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

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, bool>, Map<String, bool>, String>
  get checksJson => $composableBuilder(
    column: $table.checksJson,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get passed => $composableBuilder(
    column: $table.passed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get proceededToTrade => $composableBuilder(
    column: $table.proceededToTrade,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GateSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $GateSessionsTable> {
  $$GateSessionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checksJson => $composableBuilder(
    column: $table.checksJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get passed => $composableBuilder(
    column: $table.passed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get proceededToTrade => $composableBuilder(
    column: $table.proceededToTrade,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GateSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GateSessionsTable> {
  $$GateSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, bool>, String> get checksJson =>
      $composableBuilder(
        column: $table.checksJson,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get passed =>
      $composableBuilder(column: $table.passed, builder: (column) => column);

  GeneratedColumn<bool> get proceededToTrade => $composableBuilder(
    column: $table.proceededToTrade,
    builder: (column) => column,
  );
}

class $$GateSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GateSessionsTable,
          GateSession,
          $$GateSessionsTableFilterComposer,
          $$GateSessionsTableOrderingComposer,
          $$GateSessionsTableAnnotationComposer,
          $$GateSessionsTableCreateCompanionBuilder,
          $$GateSessionsTableUpdateCompanionBuilder,
          (
            GateSession,
            BaseReferences<_$AppDatabase, $GateSessionsTable, GateSession>,
          ),
          GateSession,
          PrefetchHooks Function()
        > {
  $$GateSessionsTableTableManager(_$AppDatabase db, $GateSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GateSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GateSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GateSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<Map<String, bool>> checksJson = const Value.absent(),
                Value<bool> passed = const Value.absent(),
                Value<bool?> proceededToTrade = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GateSessionsCompanion(
                id: id,
                timestamp: timestamp,
                checksJson: checksJson,
                passed: passed,
                proceededToTrade: proceededToTrade,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime timestamp,
                Value<Map<String, bool>> checksJson = const Value.absent(),
                required bool passed,
                Value<bool?> proceededToTrade = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GateSessionsCompanion.insert(
                id: id,
                timestamp: timestamp,
                checksJson: checksJson,
                passed: passed,
                proceededToTrade: proceededToTrade,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GateSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GateSessionsTable,
      GateSession,
      $$GateSessionsTableFilterComposer,
      $$GateSessionsTableOrderingComposer,
      $$GateSessionsTableAnnotationComposer,
      $$GateSessionsTableCreateCompanionBuilder,
      $$GateSessionsTableUpdateCompanionBuilder,
      (
        GateSession,
        BaseReferences<_$AppDatabase, $GateSessionsTable, GateSession>,
      ),
      GateSession,
      PrefetchHooks Function()
    >;
typedef $$FomoResetSessionsTableCreateCompanionBuilder =
    FomoResetSessionsCompanion Function({
      required String id,
      required DateTime timestamp,
      required int durationSeconds,
      Value<List<String>> answers,
      required bool cooldownCompleted,
      Value<bool?> tradedAfter,
      Value<int> rowid,
    });
typedef $$FomoResetSessionsTableUpdateCompanionBuilder =
    FomoResetSessionsCompanion Function({
      Value<String> id,
      Value<DateTime> timestamp,
      Value<int> durationSeconds,
      Value<List<String>> answers,
      Value<bool> cooldownCompleted,
      Value<bool?> tradedAfter,
      Value<int> rowid,
    });

class $$FomoResetSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $FomoResetSessionsTable> {
  $$FomoResetSessionsTableFilterComposer({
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

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get answers => $composableBuilder(
    column: $table.answers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get cooldownCompleted => $composableBuilder(
    column: $table.cooldownCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get tradedAfter => $composableBuilder(
    column: $table.tradedAfter,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FomoResetSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $FomoResetSessionsTable> {
  $$FomoResetSessionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answers => $composableBuilder(
    column: $table.answers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get cooldownCompleted => $composableBuilder(
    column: $table.cooldownCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get tradedAfter => $composableBuilder(
    column: $table.tradedAfter,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FomoResetSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FomoResetSessionsTable> {
  $$FomoResetSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get answers =>
      $composableBuilder(column: $table.answers, builder: (column) => column);

  GeneratedColumn<bool> get cooldownCompleted => $composableBuilder(
    column: $table.cooldownCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get tradedAfter => $composableBuilder(
    column: $table.tradedAfter,
    builder: (column) => column,
  );
}

class $$FomoResetSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FomoResetSessionsTable,
          FomoResetSession,
          $$FomoResetSessionsTableFilterComposer,
          $$FomoResetSessionsTableOrderingComposer,
          $$FomoResetSessionsTableAnnotationComposer,
          $$FomoResetSessionsTableCreateCompanionBuilder,
          $$FomoResetSessionsTableUpdateCompanionBuilder,
          (
            FomoResetSession,
            BaseReferences<
              _$AppDatabase,
              $FomoResetSessionsTable,
              FomoResetSession
            >,
          ),
          FomoResetSession,
          PrefetchHooks Function()
        > {
  $$FomoResetSessionsTableTableManager(
    _$AppDatabase db,
    $FomoResetSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FomoResetSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FomoResetSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FomoResetSessionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<List<String>> answers = const Value.absent(),
                Value<bool> cooldownCompleted = const Value.absent(),
                Value<bool?> tradedAfter = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FomoResetSessionsCompanion(
                id: id,
                timestamp: timestamp,
                durationSeconds: durationSeconds,
                answers: answers,
                cooldownCompleted: cooldownCompleted,
                tradedAfter: tradedAfter,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime timestamp,
                required int durationSeconds,
                Value<List<String>> answers = const Value.absent(),
                required bool cooldownCompleted,
                Value<bool?> tradedAfter = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FomoResetSessionsCompanion.insert(
                id: id,
                timestamp: timestamp,
                durationSeconds: durationSeconds,
                answers: answers,
                cooldownCompleted: cooldownCompleted,
                tradedAfter: tradedAfter,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FomoResetSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FomoResetSessionsTable,
      FomoResetSession,
      $$FomoResetSessionsTableFilterComposer,
      $$FomoResetSessionsTableOrderingComposer,
      $$FomoResetSessionsTableAnnotationComposer,
      $$FomoResetSessionsTableCreateCompanionBuilder,
      $$FomoResetSessionsTableUpdateCompanionBuilder,
      (
        FomoResetSession,
        BaseReferences<
          _$AppDatabase,
          $FomoResetSessionsTable,
          FomoResetSession
        >,
      ),
      FomoResetSession,
      PrefetchHooks Function()
    >;
typedef $$EmotionLogsTableCreateCompanionBuilder =
    EmotionLogsCompanion Function({
      required String id,
      required DateTime timestamp,
      required EmotionType emotion,
      required TriggerTag triggerTag,
      Value<String?> triggerNote,
      required bool didTrade,
      Value<int?> regretRating,
      Value<int> rowid,
    });
typedef $$EmotionLogsTableUpdateCompanionBuilder =
    EmotionLogsCompanion Function({
      Value<String> id,
      Value<DateTime> timestamp,
      Value<EmotionType> emotion,
      Value<TriggerTag> triggerTag,
      Value<String?> triggerNote,
      Value<bool> didTrade,
      Value<int?> regretRating,
      Value<int> rowid,
    });

class $$EmotionLogsTableFilterComposer
    extends Composer<_$AppDatabase, $EmotionLogsTable> {
  $$EmotionLogsTableFilterComposer({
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

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EmotionType, EmotionType, int> get emotion =>
      $composableBuilder(
        column: $table.emotion,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<TriggerTag, TriggerTag, int> get triggerTag =>
      $composableBuilder(
        column: $table.triggerTag,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get triggerNote => $composableBuilder(
    column: $table.triggerNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get didTrade => $composableBuilder(
    column: $table.didTrade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get regretRating => $composableBuilder(
    column: $table.regretRating,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EmotionLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $EmotionLogsTable> {
  $$EmotionLogsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get emotion => $composableBuilder(
    column: $table.emotion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get triggerTag => $composableBuilder(
    column: $table.triggerTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get triggerNote => $composableBuilder(
    column: $table.triggerNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get didTrade => $composableBuilder(
    column: $table.didTrade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get regretRating => $composableBuilder(
    column: $table.regretRating,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EmotionLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmotionLogsTable> {
  $$EmotionLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EmotionType, int> get emotion =>
      $composableBuilder(column: $table.emotion, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TriggerTag, int> get triggerTag =>
      $composableBuilder(
        column: $table.triggerTag,
        builder: (column) => column,
      );

  GeneratedColumn<String> get triggerNote => $composableBuilder(
    column: $table.triggerNote,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get didTrade =>
      $composableBuilder(column: $table.didTrade, builder: (column) => column);

  GeneratedColumn<int> get regretRating => $composableBuilder(
    column: $table.regretRating,
    builder: (column) => column,
  );
}

class $$EmotionLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmotionLogsTable,
          EmotionLog,
          $$EmotionLogsTableFilterComposer,
          $$EmotionLogsTableOrderingComposer,
          $$EmotionLogsTableAnnotationComposer,
          $$EmotionLogsTableCreateCompanionBuilder,
          $$EmotionLogsTableUpdateCompanionBuilder,
          (
            EmotionLog,
            BaseReferences<_$AppDatabase, $EmotionLogsTable, EmotionLog>,
          ),
          EmotionLog,
          PrefetchHooks Function()
        > {
  $$EmotionLogsTableTableManager(_$AppDatabase db, $EmotionLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmotionLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmotionLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmotionLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<EmotionType> emotion = const Value.absent(),
                Value<TriggerTag> triggerTag = const Value.absent(),
                Value<String?> triggerNote = const Value.absent(),
                Value<bool> didTrade = const Value.absent(),
                Value<int?> regretRating = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EmotionLogsCompanion(
                id: id,
                timestamp: timestamp,
                emotion: emotion,
                triggerTag: triggerTag,
                triggerNote: triggerNote,
                didTrade: didTrade,
                regretRating: regretRating,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime timestamp,
                required EmotionType emotion,
                required TriggerTag triggerTag,
                Value<String?> triggerNote = const Value.absent(),
                required bool didTrade,
                Value<int?> regretRating = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EmotionLogsCompanion.insert(
                id: id,
                timestamp: timestamp,
                emotion: emotion,
                triggerTag: triggerTag,
                triggerNote: triggerNote,
                didTrade: didTrade,
                regretRating: regretRating,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EmotionLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmotionLogsTable,
      EmotionLog,
      $$EmotionLogsTableFilterComposer,
      $$EmotionLogsTableOrderingComposer,
      $$EmotionLogsTableAnnotationComposer,
      $$EmotionLogsTableCreateCompanionBuilder,
      $$EmotionLogsTableUpdateCompanionBuilder,
      (
        EmotionLog,
        BaseReferences<_$AppDatabase, $EmotionLogsTable, EmotionLog>,
      ),
      EmotionLog,
      PrefetchHooks Function()
    >;
typedef $$ResetDraftsTableCreateCompanionBuilder =
    ResetDraftsCompanion Function({
      required String id,
      required ResetStage stage,
      required DateTime stageStartedAt,
      required int stageDurationSeconds,
      Value<List<String>> answers,
      Value<int> currentQuestionIndex,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$ResetDraftsTableUpdateCompanionBuilder =
    ResetDraftsCompanion Function({
      Value<String> id,
      Value<ResetStage> stage,
      Value<DateTime> stageStartedAt,
      Value<int> stageDurationSeconds,
      Value<List<String>> answers,
      Value<int> currentQuestionIndex,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ResetDraftsTableFilterComposer
    extends Composer<_$AppDatabase, $ResetDraftsTable> {
  $$ResetDraftsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<ResetStage, ResetStage, int> get stage =>
      $composableBuilder(
        column: $table.stage,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get stageStartedAt => $composableBuilder(
    column: $table.stageStartedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stageDurationSeconds => $composableBuilder(
    column: $table.stageDurationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get answers => $composableBuilder(
    column: $table.answers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get currentQuestionIndex => $composableBuilder(
    column: $table.currentQuestionIndex,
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

class $$ResetDraftsTableOrderingComposer
    extends Composer<_$AppDatabase, $ResetDraftsTable> {
  $$ResetDraftsTableOrderingComposer({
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

  ColumnOrderings<int> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get stageStartedAt => $composableBuilder(
    column: $table.stageStartedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stageDurationSeconds => $composableBuilder(
    column: $table.stageDurationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answers => $composableBuilder(
    column: $table.answers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentQuestionIndex => $composableBuilder(
    column: $table.currentQuestionIndex,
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

class $$ResetDraftsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ResetDraftsTable> {
  $$ResetDraftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ResetStage, int> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumn<DateTime> get stageStartedAt => $composableBuilder(
    column: $table.stageStartedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get stageDurationSeconds => $composableBuilder(
    column: $table.stageDurationSeconds,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get answers =>
      $composableBuilder(column: $table.answers, builder: (column) => column);

  GeneratedColumn<int> get currentQuestionIndex => $composableBuilder(
    column: $table.currentQuestionIndex,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ResetDraftsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ResetDraftsTable,
          ResetDraft,
          $$ResetDraftsTableFilterComposer,
          $$ResetDraftsTableOrderingComposer,
          $$ResetDraftsTableAnnotationComposer,
          $$ResetDraftsTableCreateCompanionBuilder,
          $$ResetDraftsTableUpdateCompanionBuilder,
          (
            ResetDraft,
            BaseReferences<_$AppDatabase, $ResetDraftsTable, ResetDraft>,
          ),
          ResetDraft,
          PrefetchHooks Function()
        > {
  $$ResetDraftsTableTableManager(_$AppDatabase db, $ResetDraftsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ResetDraftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ResetDraftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ResetDraftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<ResetStage> stage = const Value.absent(),
                Value<DateTime> stageStartedAt = const Value.absent(),
                Value<int> stageDurationSeconds = const Value.absent(),
                Value<List<String>> answers = const Value.absent(),
                Value<int> currentQuestionIndex = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ResetDraftsCompanion(
                id: id,
                stage: stage,
                stageStartedAt: stageStartedAt,
                stageDurationSeconds: stageDurationSeconds,
                answers: answers,
                currentQuestionIndex: currentQuestionIndex,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required ResetStage stage,
                required DateTime stageStartedAt,
                required int stageDurationSeconds,
                Value<List<String>> answers = const Value.absent(),
                Value<int> currentQuestionIndex = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ResetDraftsCompanion.insert(
                id: id,
                stage: stage,
                stageStartedAt: stageStartedAt,
                stageDurationSeconds: stageDurationSeconds,
                answers: answers,
                currentQuestionIndex: currentQuestionIndex,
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

typedef $$ResetDraftsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ResetDraftsTable,
      ResetDraft,
      $$ResetDraftsTableFilterComposer,
      $$ResetDraftsTableOrderingComposer,
      $$ResetDraftsTableAnnotationComposer,
      $$ResetDraftsTableCreateCompanionBuilder,
      $$ResetDraftsTableUpdateCompanionBuilder,
      (
        ResetDraft,
        BaseReferences<_$AppDatabase, $ResetDraftsTable, ResetDraft>,
      ),
      ResetDraft,
      PrefetchHooks Function()
    >;
typedef $$FollowUpPromptsTableCreateCompanionBuilder =
    FollowUpPromptsCompanion Function({
      required String id,
      required FollowUpKind kind,
      required String sessionId,
      required DateTime dueAt,
      required DateTime expiresAt,
      Value<bool?> answer,
      Value<DateTime?> answeredAt,
      Value<int> rowid,
    });
typedef $$FollowUpPromptsTableUpdateCompanionBuilder =
    FollowUpPromptsCompanion Function({
      Value<String> id,
      Value<FollowUpKind> kind,
      Value<String> sessionId,
      Value<DateTime> dueAt,
      Value<DateTime> expiresAt,
      Value<bool?> answer,
      Value<DateTime?> answeredAt,
      Value<int> rowid,
    });

class $$FollowUpPromptsTableFilterComposer
    extends Composer<_$AppDatabase, $FollowUpPromptsTable> {
  $$FollowUpPromptsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<FollowUpKind, FollowUpKind, int> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get answer => $composableBuilder(
    column: $table.answer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FollowUpPromptsTableOrderingComposer
    extends Composer<_$AppDatabase, $FollowUpPromptsTable> {
  $$FollowUpPromptsTableOrderingComposer({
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

  ColumnOrderings<int> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get answer => $composableBuilder(
    column: $table.answer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FollowUpPromptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FollowUpPromptsTable> {
  $$FollowUpPromptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FollowUpKind, int> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  GeneratedColumn<bool> get answer =>
      $composableBuilder(column: $table.answer, builder: (column) => column);

  GeneratedColumn<DateTime> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => column,
  );
}

class $$FollowUpPromptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FollowUpPromptsTable,
          FollowUpPrompt,
          $$FollowUpPromptsTableFilterComposer,
          $$FollowUpPromptsTableOrderingComposer,
          $$FollowUpPromptsTableAnnotationComposer,
          $$FollowUpPromptsTableCreateCompanionBuilder,
          $$FollowUpPromptsTableUpdateCompanionBuilder,
          (
            FollowUpPrompt,
            BaseReferences<
              _$AppDatabase,
              $FollowUpPromptsTable,
              FollowUpPrompt
            >,
          ),
          FollowUpPrompt,
          PrefetchHooks Function()
        > {
  $$FollowUpPromptsTableTableManager(
    _$AppDatabase db,
    $FollowUpPromptsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FollowUpPromptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FollowUpPromptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FollowUpPromptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<FollowUpKind> kind = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<DateTime> dueAt = const Value.absent(),
                Value<DateTime> expiresAt = const Value.absent(),
                Value<bool?> answer = const Value.absent(),
                Value<DateTime?> answeredAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FollowUpPromptsCompanion(
                id: id,
                kind: kind,
                sessionId: sessionId,
                dueAt: dueAt,
                expiresAt: expiresAt,
                answer: answer,
                answeredAt: answeredAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required FollowUpKind kind,
                required String sessionId,
                required DateTime dueAt,
                required DateTime expiresAt,
                Value<bool?> answer = const Value.absent(),
                Value<DateTime?> answeredAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FollowUpPromptsCompanion.insert(
                id: id,
                kind: kind,
                sessionId: sessionId,
                dueAt: dueAt,
                expiresAt: expiresAt,
                answer: answer,
                answeredAt: answeredAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FollowUpPromptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FollowUpPromptsTable,
      FollowUpPrompt,
      $$FollowUpPromptsTableFilterComposer,
      $$FollowUpPromptsTableOrderingComposer,
      $$FollowUpPromptsTableAnnotationComposer,
      $$FollowUpPromptsTableCreateCompanionBuilder,
      $$FollowUpPromptsTableUpdateCompanionBuilder,
      (
        FollowUpPrompt,
        BaseReferences<_$AppDatabase, $FollowUpPromptsTable, FollowUpPrompt>,
      ),
      FollowUpPrompt,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$GateSessionsTableTableManager get gateSessions =>
      $$GateSessionsTableTableManager(_db, _db.gateSessions);
  $$FomoResetSessionsTableTableManager get fomoResetSessions =>
      $$FomoResetSessionsTableTableManager(_db, _db.fomoResetSessions);
  $$EmotionLogsTableTableManager get emotionLogs =>
      $$EmotionLogsTableTableManager(_db, _db.emotionLogs);
  $$ResetDraftsTableTableManager get resetDrafts =>
      $$ResetDraftsTableTableManager(_db, _db.resetDrafts);
  $$FollowUpPromptsTableTableManager get followUpPrompts =>
      $$FollowUpPromptsTableTableManager(_db, _db.followUpPrompts);
}
