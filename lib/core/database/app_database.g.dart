// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AccountTypesTable extends AccountTypes
    with TableInfo<$AccountTypesTable, AccountType> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountTypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codeStartMeta = const VerificationMeta(
    'codeStart',
  );
  @override
  late final GeneratedColumn<int> codeStart = GeneratedColumn<int>(
    'code_start',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeEndMeta = const VerificationMeta(
    'codeEnd',
  );
  @override
  late final GeneratedColumn<int> codeEnd = GeneratedColumn<int>(
    'code_end',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _normalBalanceMeta = const VerificationMeta(
    'normalBalance',
  );
  @override
  late final GeneratedColumn<String> normalBalance = GeneratedColumn<String>(
    'normal_balance',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    codeStart,
    codeEnd,
    name,
    normalBalance,
    description,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'account_types';
  @override
  VerificationContext validateIntegrity(
    Insertable<AccountType> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code_start')) {
      context.handle(
        _codeStartMeta,
        codeStart.isAcceptableOrUnknown(data['code_start']!, _codeStartMeta),
      );
    } else if (isInserting) {
      context.missing(_codeStartMeta);
    }
    if (data.containsKey('code_end')) {
      context.handle(
        _codeEndMeta,
        codeEnd.isAcceptableOrUnknown(data['code_end']!, _codeEndMeta),
      );
    } else if (isInserting) {
      context.missing(_codeEndMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('normal_balance')) {
      context.handle(
        _normalBalanceMeta,
        normalBalance.isAcceptableOrUnknown(
          data['normal_balance']!,
          _normalBalanceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalBalanceMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AccountType map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AccountType(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      codeStart: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}code_start'],
      )!,
      codeEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}code_end'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      normalBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normal_balance'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $AccountTypesTable createAlias(String alias) {
    return $AccountTypesTable(attachedDatabase, alias);
  }
}

class AccountType extends DataClass implements Insertable<AccountType> {
  final int id;
  final int codeStart;
  final int codeEnd;
  final String name;
  final String normalBalance;
  final String? description;
  final bool isActive;
  const AccountType({
    required this.id,
    required this.codeStart,
    required this.codeEnd,
    required this.name,
    required this.normalBalance,
    this.description,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code_start'] = Variable<int>(codeStart);
    map['code_end'] = Variable<int>(codeEnd);
    map['name'] = Variable<String>(name);
    map['normal_balance'] = Variable<String>(normalBalance);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  AccountTypesCompanion toCompanion(bool nullToAbsent) {
    return AccountTypesCompanion(
      id: Value(id),
      codeStart: Value(codeStart),
      codeEnd: Value(codeEnd),
      name: Value(name),
      normalBalance: Value(normalBalance),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      isActive: Value(isActive),
    );
  }

  factory AccountType.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AccountType(
      id: serializer.fromJson<int>(json['id']),
      codeStart: serializer.fromJson<int>(json['codeStart']),
      codeEnd: serializer.fromJson<int>(json['codeEnd']),
      name: serializer.fromJson<String>(json['name']),
      normalBalance: serializer.fromJson<String>(json['normalBalance']),
      description: serializer.fromJson<String?>(json['description']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'codeStart': serializer.toJson<int>(codeStart),
      'codeEnd': serializer.toJson<int>(codeEnd),
      'name': serializer.toJson<String>(name),
      'normalBalance': serializer.toJson<String>(normalBalance),
      'description': serializer.toJson<String?>(description),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  AccountType copyWith({
    int? id,
    int? codeStart,
    int? codeEnd,
    String? name,
    String? normalBalance,
    Value<String?> description = const Value.absent(),
    bool? isActive,
  }) => AccountType(
    id: id ?? this.id,
    codeStart: codeStart ?? this.codeStart,
    codeEnd: codeEnd ?? this.codeEnd,
    name: name ?? this.name,
    normalBalance: normalBalance ?? this.normalBalance,
    description: description.present ? description.value : this.description,
    isActive: isActive ?? this.isActive,
  );
  AccountType copyWithCompanion(AccountTypesCompanion data) {
    return AccountType(
      id: data.id.present ? data.id.value : this.id,
      codeStart: data.codeStart.present ? data.codeStart.value : this.codeStart,
      codeEnd: data.codeEnd.present ? data.codeEnd.value : this.codeEnd,
      name: data.name.present ? data.name.value : this.name,
      normalBalance: data.normalBalance.present
          ? data.normalBalance.value
          : this.normalBalance,
      description: data.description.present
          ? data.description.value
          : this.description,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AccountType(')
          ..write('id: $id, ')
          ..write('codeStart: $codeStart, ')
          ..write('codeEnd: $codeEnd, ')
          ..write('name: $name, ')
          ..write('normalBalance: $normalBalance, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    codeStart,
    codeEnd,
    name,
    normalBalance,
    description,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccountType &&
          other.id == this.id &&
          other.codeStart == this.codeStart &&
          other.codeEnd == this.codeEnd &&
          other.name == this.name &&
          other.normalBalance == this.normalBalance &&
          other.description == this.description &&
          other.isActive == this.isActive);
}

class AccountTypesCompanion extends UpdateCompanion<AccountType> {
  final Value<int> id;
  final Value<int> codeStart;
  final Value<int> codeEnd;
  final Value<String> name;
  final Value<String> normalBalance;
  final Value<String?> description;
  final Value<bool> isActive;
  const AccountTypesCompanion({
    this.id = const Value.absent(),
    this.codeStart = const Value.absent(),
    this.codeEnd = const Value.absent(),
    this.name = const Value.absent(),
    this.normalBalance = const Value.absent(),
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  AccountTypesCompanion.insert({
    this.id = const Value.absent(),
    required int codeStart,
    required int codeEnd,
    required String name,
    required String normalBalance,
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : codeStart = Value(codeStart),
       codeEnd = Value(codeEnd),
       name = Value(name),
       normalBalance = Value(normalBalance);
  static Insertable<AccountType> custom({
    Expression<int>? id,
    Expression<int>? codeStart,
    Expression<int>? codeEnd,
    Expression<String>? name,
    Expression<String>? normalBalance,
    Expression<String>? description,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (codeStart != null) 'code_start': codeStart,
      if (codeEnd != null) 'code_end': codeEnd,
      if (name != null) 'name': name,
      if (normalBalance != null) 'normal_balance': normalBalance,
      if (description != null) 'description': description,
      if (isActive != null) 'is_active': isActive,
    });
  }

  AccountTypesCompanion copyWith({
    Value<int>? id,
    Value<int>? codeStart,
    Value<int>? codeEnd,
    Value<String>? name,
    Value<String>? normalBalance,
    Value<String?>? description,
    Value<bool>? isActive,
  }) {
    return AccountTypesCompanion(
      id: id ?? this.id,
      codeStart: codeStart ?? this.codeStart,
      codeEnd: codeEnd ?? this.codeEnd,
      name: name ?? this.name,
      normalBalance: normalBalance ?? this.normalBalance,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (codeStart.present) {
      map['code_start'] = Variable<int>(codeStart.value);
    }
    if (codeEnd.present) {
      map['code_end'] = Variable<int>(codeEnd.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (normalBalance.present) {
      map['normal_balance'] = Variable<String>(normalBalance.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountTypesCompanion(')
          ..write('id: $id, ')
          ..write('codeStart: $codeStart, ')
          ..write('codeEnd: $codeEnd, ')
          ..write('name: $name, ')
          ..write('normalBalance: $normalBalance, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $AccountSubtypesTable extends AccountSubtypes
    with TableInfo<$AccountSubtypesTable, AccountSubtype> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountSubtypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _accountTypeIdMeta = const VerificationMeta(
    'accountTypeId',
  );
  @override
  late final GeneratedColumn<int> accountTypeId = GeneratedColumn<int>(
    'account_type_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES account_types (id)',
    ),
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
  static const VerificationMeta _codeStartMeta = const VerificationMeta(
    'codeStart',
  );
  @override
  late final GeneratedColumn<int> codeStart = GeneratedColumn<int>(
    'code_start',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeEndMeta = const VerificationMeta(
    'codeEnd',
  );
  @override
  late final GeneratedColumn<int> codeEnd = GeneratedColumn<int>(
    'code_end',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalBalanceMeta = const VerificationMeta(
    'normalBalance',
  );
  @override
  late final GeneratedColumn<String> normalBalance = GeneratedColumn<String>(
    'normal_balance',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    accountTypeId,
    name,
    codeStart,
    codeEnd,
    normalBalance,
    description,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'account_subtypes';
  @override
  VerificationContext validateIntegrity(
    Insertable<AccountSubtype> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('account_type_id')) {
      context.handle(
        _accountTypeIdMeta,
        accountTypeId.isAcceptableOrUnknown(
          data['account_type_id']!,
          _accountTypeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountTypeIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('code_start')) {
      context.handle(
        _codeStartMeta,
        codeStart.isAcceptableOrUnknown(data['code_start']!, _codeStartMeta),
      );
    } else if (isInserting) {
      context.missing(_codeStartMeta);
    }
    if (data.containsKey('code_end')) {
      context.handle(
        _codeEndMeta,
        codeEnd.isAcceptableOrUnknown(data['code_end']!, _codeEndMeta),
      );
    } else if (isInserting) {
      context.missing(_codeEndMeta);
    }
    if (data.containsKey('normal_balance')) {
      context.handle(
        _normalBalanceMeta,
        normalBalance.isAcceptableOrUnknown(
          data['normal_balance']!,
          _normalBalanceMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {accountTypeId, name},
  ];
  @override
  AccountSubtype map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AccountSubtype(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      accountTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_type_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      codeStart: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}code_start'],
      )!,
      codeEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}code_end'],
      )!,
      normalBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normal_balance'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $AccountSubtypesTable createAlias(String alias) {
    return $AccountSubtypesTable(attachedDatabase, alias);
  }
}

class AccountSubtype extends DataClass implements Insertable<AccountSubtype> {
  final int id;
  final int accountTypeId;
  final String name;
  final int codeStart;
  final int codeEnd;
  final String? normalBalance;
  final String? description;
  final bool isActive;
  const AccountSubtype({
    required this.id,
    required this.accountTypeId,
    required this.name,
    required this.codeStart,
    required this.codeEnd,
    this.normalBalance,
    this.description,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['account_type_id'] = Variable<int>(accountTypeId);
    map['name'] = Variable<String>(name);
    map['code_start'] = Variable<int>(codeStart);
    map['code_end'] = Variable<int>(codeEnd);
    if (!nullToAbsent || normalBalance != null) {
      map['normal_balance'] = Variable<String>(normalBalance);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  AccountSubtypesCompanion toCompanion(bool nullToAbsent) {
    return AccountSubtypesCompanion(
      id: Value(id),
      accountTypeId: Value(accountTypeId),
      name: Value(name),
      codeStart: Value(codeStart),
      codeEnd: Value(codeEnd),
      normalBalance: normalBalance == null && nullToAbsent
          ? const Value.absent()
          : Value(normalBalance),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      isActive: Value(isActive),
    );
  }

  factory AccountSubtype.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AccountSubtype(
      id: serializer.fromJson<int>(json['id']),
      accountTypeId: serializer.fromJson<int>(json['accountTypeId']),
      name: serializer.fromJson<String>(json['name']),
      codeStart: serializer.fromJson<int>(json['codeStart']),
      codeEnd: serializer.fromJson<int>(json['codeEnd']),
      normalBalance: serializer.fromJson<String?>(json['normalBalance']),
      description: serializer.fromJson<String?>(json['description']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'accountTypeId': serializer.toJson<int>(accountTypeId),
      'name': serializer.toJson<String>(name),
      'codeStart': serializer.toJson<int>(codeStart),
      'codeEnd': serializer.toJson<int>(codeEnd),
      'normalBalance': serializer.toJson<String?>(normalBalance),
      'description': serializer.toJson<String?>(description),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  AccountSubtype copyWith({
    int? id,
    int? accountTypeId,
    String? name,
    int? codeStart,
    int? codeEnd,
    Value<String?> normalBalance = const Value.absent(),
    Value<String?> description = const Value.absent(),
    bool? isActive,
  }) => AccountSubtype(
    id: id ?? this.id,
    accountTypeId: accountTypeId ?? this.accountTypeId,
    name: name ?? this.name,
    codeStart: codeStart ?? this.codeStart,
    codeEnd: codeEnd ?? this.codeEnd,
    normalBalance: normalBalance.present
        ? normalBalance.value
        : this.normalBalance,
    description: description.present ? description.value : this.description,
    isActive: isActive ?? this.isActive,
  );
  AccountSubtype copyWithCompanion(AccountSubtypesCompanion data) {
    return AccountSubtype(
      id: data.id.present ? data.id.value : this.id,
      accountTypeId: data.accountTypeId.present
          ? data.accountTypeId.value
          : this.accountTypeId,
      name: data.name.present ? data.name.value : this.name,
      codeStart: data.codeStart.present ? data.codeStart.value : this.codeStart,
      codeEnd: data.codeEnd.present ? data.codeEnd.value : this.codeEnd,
      normalBalance: data.normalBalance.present
          ? data.normalBalance.value
          : this.normalBalance,
      description: data.description.present
          ? data.description.value
          : this.description,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AccountSubtype(')
          ..write('id: $id, ')
          ..write('accountTypeId: $accountTypeId, ')
          ..write('name: $name, ')
          ..write('codeStart: $codeStart, ')
          ..write('codeEnd: $codeEnd, ')
          ..write('normalBalance: $normalBalance, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    accountTypeId,
    name,
    codeStart,
    codeEnd,
    normalBalance,
    description,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccountSubtype &&
          other.id == this.id &&
          other.accountTypeId == this.accountTypeId &&
          other.name == this.name &&
          other.codeStart == this.codeStart &&
          other.codeEnd == this.codeEnd &&
          other.normalBalance == this.normalBalance &&
          other.description == this.description &&
          other.isActive == this.isActive);
}

class AccountSubtypesCompanion extends UpdateCompanion<AccountSubtype> {
  final Value<int> id;
  final Value<int> accountTypeId;
  final Value<String> name;
  final Value<int> codeStart;
  final Value<int> codeEnd;
  final Value<String?> normalBalance;
  final Value<String?> description;
  final Value<bool> isActive;
  const AccountSubtypesCompanion({
    this.id = const Value.absent(),
    this.accountTypeId = const Value.absent(),
    this.name = const Value.absent(),
    this.codeStart = const Value.absent(),
    this.codeEnd = const Value.absent(),
    this.normalBalance = const Value.absent(),
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  AccountSubtypesCompanion.insert({
    this.id = const Value.absent(),
    required int accountTypeId,
    required String name,
    required int codeStart,
    required int codeEnd,
    this.normalBalance = const Value.absent(),
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : accountTypeId = Value(accountTypeId),
       name = Value(name),
       codeStart = Value(codeStart),
       codeEnd = Value(codeEnd);
  static Insertable<AccountSubtype> custom({
    Expression<int>? id,
    Expression<int>? accountTypeId,
    Expression<String>? name,
    Expression<int>? codeStart,
    Expression<int>? codeEnd,
    Expression<String>? normalBalance,
    Expression<String>? description,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountTypeId != null) 'account_type_id': accountTypeId,
      if (name != null) 'name': name,
      if (codeStart != null) 'code_start': codeStart,
      if (codeEnd != null) 'code_end': codeEnd,
      if (normalBalance != null) 'normal_balance': normalBalance,
      if (description != null) 'description': description,
      if (isActive != null) 'is_active': isActive,
    });
  }

  AccountSubtypesCompanion copyWith({
    Value<int>? id,
    Value<int>? accountTypeId,
    Value<String>? name,
    Value<int>? codeStart,
    Value<int>? codeEnd,
    Value<String?>? normalBalance,
    Value<String?>? description,
    Value<bool>? isActive,
  }) {
    return AccountSubtypesCompanion(
      id: id ?? this.id,
      accountTypeId: accountTypeId ?? this.accountTypeId,
      name: name ?? this.name,
      codeStart: codeStart ?? this.codeStart,
      codeEnd: codeEnd ?? this.codeEnd,
      normalBalance: normalBalance ?? this.normalBalance,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (accountTypeId.present) {
      map['account_type_id'] = Variable<int>(accountTypeId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (codeStart.present) {
      map['code_start'] = Variable<int>(codeStart.value);
    }
    if (codeEnd.present) {
      map['code_end'] = Variable<int>(codeEnd.value);
    }
    if (normalBalance.present) {
      map['normal_balance'] = Variable<String>(normalBalance.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountSubtypesCompanion(')
          ..write('id: $id, ')
          ..write('accountTypeId: $accountTypeId, ')
          ..write('name: $name, ')
          ..write('codeStart: $codeStart, ')
          ..write('codeEnd: $codeEnd, ')
          ..write('normalBalance: $normalBalance, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $AccountsTable extends Accounts with TableInfo<$AccountsTable, Account> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _accountCodeMeta = const VerificationMeta(
    'accountCode',
  );
  @override
  late final GeneratedColumn<int> accountCode = GeneratedColumn<int>(
    'account_code',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accountSubTypeIdMeta = const VerificationMeta(
    'accountSubTypeId',
  );
  @override
  late final GeneratedColumn<int> accountSubTypeId = GeneratedColumn<int>(
    'account_sub_type_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES account_subtypes (id)',
    ),
  );
  static const VerificationMeta _openingBalanceCentsMeta =
      const VerificationMeta('openingBalanceCents');
  @override
  late final GeneratedColumn<int> openingBalanceCents = GeneratedColumn<int>(
    'opening_balance_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _currentBalanceCentsMeta =
      const VerificationMeta('currentBalanceCents');
  @override
  late final GeneratedColumn<int> currentBalanceCents = GeneratedColumn<int>(
    'current_balance_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<PostingStatus, String>
  postingStatus = GeneratedColumn<String>(
    'posting_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => PostingStatus.draft.name,
  ).withConverter<PostingStatus>($AccountsTable.$converterpostingStatus);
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
    accountCode,
    name,
    description,
    accountSubTypeId,
    openingBalanceCents,
    currentBalanceCents,
    isActive,
    syncStatus,
    postingStatus,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Account> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('account_code')) {
      context.handle(
        _accountCodeMeta,
        accountCode.isAcceptableOrUnknown(
          data['account_code']!,
          _accountCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountCodeMeta);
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
    }
    if (data.containsKey('account_sub_type_id')) {
      context.handle(
        _accountSubTypeIdMeta,
        accountSubTypeId.isAcceptableOrUnknown(
          data['account_sub_type_id']!,
          _accountSubTypeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountSubTypeIdMeta);
    }
    if (data.containsKey('opening_balance_cents')) {
      context.handle(
        _openingBalanceCentsMeta,
        openingBalanceCents.isAcceptableOrUnknown(
          data['opening_balance_cents']!,
          _openingBalanceCentsMeta,
        ),
      );
    }
    if (data.containsKey('current_balance_cents')) {
      context.handle(
        _currentBalanceCentsMeta,
        currentBalanceCents.isAcceptableOrUnknown(
          data['current_balance_cents']!,
          _currentBalanceCentsMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {accountCode},
  ];
  @override
  Account map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Account(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      accountCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      accountSubTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_sub_type_id'],
      )!,
      openingBalanceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}opening_balance_cents'],
      )!,
      currentBalanceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_balance_cents'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      postingStatus: $AccountsTable.$converterpostingStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}posting_status'],
        )!,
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
  $AccountsTable createAlias(String alias) {
    return $AccountsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PostingStatus, String, String>
  $converterpostingStatus = const EnumNameConverter<PostingStatus>(
    PostingStatus.values,
  );
}

class Account extends DataClass implements Insertable<Account> {
  final int id;
  final int accountCode;
  final String name;
  final String? description;
  final int accountSubTypeId;
  final int openingBalanceCents;
  final int currentBalanceCents;
  final bool isActive;
  final String syncStatus;
  final PostingStatus postingStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Account({
    required this.id,
    required this.accountCode,
    required this.name,
    this.description,
    required this.accountSubTypeId,
    required this.openingBalanceCents,
    required this.currentBalanceCents,
    required this.isActive,
    required this.syncStatus,
    required this.postingStatus,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['account_code'] = Variable<int>(accountCode);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['account_sub_type_id'] = Variable<int>(accountSubTypeId);
    map['opening_balance_cents'] = Variable<int>(openingBalanceCents);
    map['current_balance_cents'] = Variable<int>(currentBalanceCents);
    map['is_active'] = Variable<bool>(isActive);
    map['sync_status'] = Variable<String>(syncStatus);
    {
      map['posting_status'] = Variable<String>(
        $AccountsTable.$converterpostingStatus.toSql(postingStatus),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AccountsCompanion toCompanion(bool nullToAbsent) {
    return AccountsCompanion(
      id: Value(id),
      accountCode: Value(accountCode),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      accountSubTypeId: Value(accountSubTypeId),
      openingBalanceCents: Value(openingBalanceCents),
      currentBalanceCents: Value(currentBalanceCents),
      isActive: Value(isActive),
      syncStatus: Value(syncStatus),
      postingStatus: Value(postingStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Account.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Account(
      id: serializer.fromJson<int>(json['id']),
      accountCode: serializer.fromJson<int>(json['accountCode']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      accountSubTypeId: serializer.fromJson<int>(json['accountSubTypeId']),
      openingBalanceCents: serializer.fromJson<int>(
        json['openingBalanceCents'],
      ),
      currentBalanceCents: serializer.fromJson<int>(
        json['currentBalanceCents'],
      ),
      isActive: serializer.fromJson<bool>(json['isActive']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      postingStatus: $AccountsTable.$converterpostingStatus.fromJson(
        serializer.fromJson<String>(json['postingStatus']),
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'accountCode': serializer.toJson<int>(accountCode),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'accountSubTypeId': serializer.toJson<int>(accountSubTypeId),
      'openingBalanceCents': serializer.toJson<int>(openingBalanceCents),
      'currentBalanceCents': serializer.toJson<int>(currentBalanceCents),
      'isActive': serializer.toJson<bool>(isActive),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'postingStatus': serializer.toJson<String>(
        $AccountsTable.$converterpostingStatus.toJson(postingStatus),
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Account copyWith({
    int? id,
    int? accountCode,
    String? name,
    Value<String?> description = const Value.absent(),
    int? accountSubTypeId,
    int? openingBalanceCents,
    int? currentBalanceCents,
    bool? isActive,
    String? syncStatus,
    PostingStatus? postingStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Account(
    id: id ?? this.id,
    accountCode: accountCode ?? this.accountCode,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    accountSubTypeId: accountSubTypeId ?? this.accountSubTypeId,
    openingBalanceCents: openingBalanceCents ?? this.openingBalanceCents,
    currentBalanceCents: currentBalanceCents ?? this.currentBalanceCents,
    isActive: isActive ?? this.isActive,
    syncStatus: syncStatus ?? this.syncStatus,
    postingStatus: postingStatus ?? this.postingStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Account copyWithCompanion(AccountsCompanion data) {
    return Account(
      id: data.id.present ? data.id.value : this.id,
      accountCode: data.accountCode.present
          ? data.accountCode.value
          : this.accountCode,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      accountSubTypeId: data.accountSubTypeId.present
          ? data.accountSubTypeId.value
          : this.accountSubTypeId,
      openingBalanceCents: data.openingBalanceCents.present
          ? data.openingBalanceCents.value
          : this.openingBalanceCents,
      currentBalanceCents: data.currentBalanceCents.present
          ? data.currentBalanceCents.value
          : this.currentBalanceCents,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      postingStatus: data.postingStatus.present
          ? data.postingStatus.value
          : this.postingStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Account(')
          ..write('id: $id, ')
          ..write('accountCode: $accountCode, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('accountSubTypeId: $accountSubTypeId, ')
          ..write('openingBalanceCents: $openingBalanceCents, ')
          ..write('currentBalanceCents: $currentBalanceCents, ')
          ..write('isActive: $isActive, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('postingStatus: $postingStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    accountCode,
    name,
    description,
    accountSubTypeId,
    openingBalanceCents,
    currentBalanceCents,
    isActive,
    syncStatus,
    postingStatus,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Account &&
          other.id == this.id &&
          other.accountCode == this.accountCode &&
          other.name == this.name &&
          other.description == this.description &&
          other.accountSubTypeId == this.accountSubTypeId &&
          other.openingBalanceCents == this.openingBalanceCents &&
          other.currentBalanceCents == this.currentBalanceCents &&
          other.isActive == this.isActive &&
          other.syncStatus == this.syncStatus &&
          other.postingStatus == this.postingStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AccountsCompanion extends UpdateCompanion<Account> {
  final Value<int> id;
  final Value<int> accountCode;
  final Value<String> name;
  final Value<String?> description;
  final Value<int> accountSubTypeId;
  final Value<int> openingBalanceCents;
  final Value<int> currentBalanceCents;
  final Value<bool> isActive;
  final Value<String> syncStatus;
  final Value<PostingStatus> postingStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const AccountsCompanion({
    this.id = const Value.absent(),
    this.accountCode = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.accountSubTypeId = const Value.absent(),
    this.openingBalanceCents = const Value.absent(),
    this.currentBalanceCents = const Value.absent(),
    this.isActive = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.postingStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AccountsCompanion.insert({
    this.id = const Value.absent(),
    required int accountCode,
    required String name,
    this.description = const Value.absent(),
    required int accountSubTypeId,
    this.openingBalanceCents = const Value.absent(),
    this.currentBalanceCents = const Value.absent(),
    this.isActive = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.postingStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : accountCode = Value(accountCode),
       name = Value(name),
       accountSubTypeId = Value(accountSubTypeId);
  static Insertable<Account> custom({
    Expression<int>? id,
    Expression<int>? accountCode,
    Expression<String>? name,
    Expression<String>? description,
    Expression<int>? accountSubTypeId,
    Expression<int>? openingBalanceCents,
    Expression<int>? currentBalanceCents,
    Expression<bool>? isActive,
    Expression<String>? syncStatus,
    Expression<String>? postingStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountCode != null) 'account_code': accountCode,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (accountSubTypeId != null) 'account_sub_type_id': accountSubTypeId,
      if (openingBalanceCents != null)
        'opening_balance_cents': openingBalanceCents,
      if (currentBalanceCents != null)
        'current_balance_cents': currentBalanceCents,
      if (isActive != null) 'is_active': isActive,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (postingStatus != null) 'posting_status': postingStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AccountsCompanion copyWith({
    Value<int>? id,
    Value<int>? accountCode,
    Value<String>? name,
    Value<String?>? description,
    Value<int>? accountSubTypeId,
    Value<int>? openingBalanceCents,
    Value<int>? currentBalanceCents,
    Value<bool>? isActive,
    Value<String>? syncStatus,
    Value<PostingStatus>? postingStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return AccountsCompanion(
      id: id ?? this.id,
      accountCode: accountCode ?? this.accountCode,
      name: name ?? this.name,
      description: description ?? this.description,
      accountSubTypeId: accountSubTypeId ?? this.accountSubTypeId,
      openingBalanceCents: openingBalanceCents ?? this.openingBalanceCents,
      currentBalanceCents: currentBalanceCents ?? this.currentBalanceCents,
      isActive: isActive ?? this.isActive,
      syncStatus: syncStatus ?? this.syncStatus,
      postingStatus: postingStatus ?? this.postingStatus,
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
    if (accountCode.present) {
      map['account_code'] = Variable<int>(accountCode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (accountSubTypeId.present) {
      map['account_sub_type_id'] = Variable<int>(accountSubTypeId.value);
    }
    if (openingBalanceCents.present) {
      map['opening_balance_cents'] = Variable<int>(openingBalanceCents.value);
    }
    if (currentBalanceCents.present) {
      map['current_balance_cents'] = Variable<int>(currentBalanceCents.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (postingStatus.present) {
      map['posting_status'] = Variable<String>(
        $AccountsTable.$converterpostingStatus.toSql(postingStatus.value),
      );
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
    return (StringBuffer('AccountsCompanion(')
          ..write('id: $id, ')
          ..write('accountCode: $accountCode, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('accountSubTypeId: $accountSubTypeId, ')
          ..write('openingBalanceCents: $openingBalanceCents, ')
          ..write('currentBalanceCents: $currentBalanceCents, ')
          ..write('isActive: $isActive, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('postingStatus: $postingStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AccountTypesTable accountTypes = $AccountTypesTable(this);
  late final $AccountSubtypesTable accountSubtypes = $AccountSubtypesTable(
    this,
  );
  late final $AccountsTable accounts = $AccountsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    accountTypes,
    accountSubtypes,
    accounts,
  ];
}

typedef $$AccountTypesTableCreateCompanionBuilder =
    AccountTypesCompanion Function({
      Value<int> id,
      required int codeStart,
      required int codeEnd,
      required String name,
      required String normalBalance,
      Value<String?> description,
      Value<bool> isActive,
    });
typedef $$AccountTypesTableUpdateCompanionBuilder =
    AccountTypesCompanion Function({
      Value<int> id,
      Value<int> codeStart,
      Value<int> codeEnd,
      Value<String> name,
      Value<String> normalBalance,
      Value<String?> description,
      Value<bool> isActive,
    });

final class $$AccountTypesTableReferences
    extends BaseReferences<_$AppDatabase, $AccountTypesTable, AccountType> {
  $$AccountTypesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AccountSubtypesTable, List<AccountSubtype>>
  _accountSubtypesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.accountSubtypes,
    aliasName: 'account_types__id__account_subtypes__account_type_id',
  );

  $$AccountSubtypesTableProcessedTableManager get accountSubtypesRefs {
    final manager = $$AccountSubtypesTableTableManager(
      $_db,
      $_db.accountSubtypes,
    ).filter((f) => f.accountTypeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _accountSubtypesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AccountTypesTableFilterComposer
    extends Composer<_$AppDatabase, $AccountTypesTable> {
  $$AccountTypesTableFilterComposer({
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

  ColumnFilters<int> get codeStart => $composableBuilder(
    column: $table.codeStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get codeEnd => $composableBuilder(
    column: $table.codeEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalBalance => $composableBuilder(
    column: $table.normalBalance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> accountSubtypesRefs(
    Expression<bool> Function($$AccountSubtypesTableFilterComposer f) f,
  ) {
    final $$AccountSubtypesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accountSubtypes,
      getReferencedColumn: (t) => t.accountTypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountSubtypesTableFilterComposer(
            $db: $db,
            $table: $db.accountSubtypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountTypesTable> {
  $$AccountTypesTableOrderingComposer({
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

  ColumnOrderings<int> get codeStart => $composableBuilder(
    column: $table.codeStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get codeEnd => $composableBuilder(
    column: $table.codeEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalBalance => $composableBuilder(
    column: $table.normalBalance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AccountTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountTypesTable> {
  $$AccountTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get codeStart =>
      $composableBuilder(column: $table.codeStart, builder: (column) => column);

  GeneratedColumn<int> get codeEnd =>
      $composableBuilder(column: $table.codeEnd, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get normalBalance => $composableBuilder(
    column: $table.normalBalance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> accountSubtypesRefs<T extends Object>(
    Expression<T> Function($$AccountSubtypesTableAnnotationComposer a) f,
  ) {
    final $$AccountSubtypesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accountSubtypes,
      getReferencedColumn: (t) => t.accountTypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountSubtypesTableAnnotationComposer(
            $db: $db,
            $table: $db.accountSubtypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountTypesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountTypesTable,
          AccountType,
          $$AccountTypesTableFilterComposer,
          $$AccountTypesTableOrderingComposer,
          $$AccountTypesTableAnnotationComposer,
          $$AccountTypesTableCreateCompanionBuilder,
          $$AccountTypesTableUpdateCompanionBuilder,
          (AccountType, $$AccountTypesTableReferences),
          AccountType,
          PrefetchHooks Function({bool accountSubtypesRefs})
        > {
  $$AccountTypesTableTableManager(_$AppDatabase db, $AccountTypesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountTypesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> codeStart = const Value.absent(),
                Value<int> codeEnd = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> normalBalance = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => AccountTypesCompanion(
                id: id,
                codeStart: codeStart,
                codeEnd: codeEnd,
                name: name,
                normalBalance: normalBalance,
                description: description,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int codeStart,
                required int codeEnd,
                required String name,
                required String normalBalance,
                Value<String?> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => AccountTypesCompanion.insert(
                id: id,
                codeStart: codeStart,
                codeEnd: codeEnd,
                name: name,
                normalBalance: normalBalance,
                description: description,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountTypesTable, AccountType>(table),
                  $$AccountTypesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountSubtypesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (accountSubtypesRefs) db.accountSubtypes,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (accountSubtypesRefs)
                    await $_getPrefetchedData<
                      AccountType,
                      $AccountTypesTable,
                      AccountSubtype
                    >(
                      currentTable: table,
                      referencedTable: $$AccountTypesTableReferences
                          ._accountSubtypesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$AccountTypesTableReferences(
                            db,
                            table,
                            p0,
                          ).accountSubtypesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.accountTypeId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$AccountTypesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountTypesTable,
      AccountType,
      $$AccountTypesTableFilterComposer,
      $$AccountTypesTableOrderingComposer,
      $$AccountTypesTableAnnotationComposer,
      $$AccountTypesTableCreateCompanionBuilder,
      $$AccountTypesTableUpdateCompanionBuilder,
      (AccountType, $$AccountTypesTableReferences),
      AccountType,
      PrefetchHooks Function({bool accountSubtypesRefs})
    >;
typedef $$AccountSubtypesTableCreateCompanionBuilder =
    AccountSubtypesCompanion Function({
      Value<int> id,
      required int accountTypeId,
      required String name,
      required int codeStart,
      required int codeEnd,
      Value<String?> normalBalance,
      Value<String?> description,
      Value<bool> isActive,
    });
typedef $$AccountSubtypesTableUpdateCompanionBuilder =
    AccountSubtypesCompanion Function({
      Value<int> id,
      Value<int> accountTypeId,
      Value<String> name,
      Value<int> codeStart,
      Value<int> codeEnd,
      Value<String?> normalBalance,
      Value<String?> description,
      Value<bool> isActive,
    });

final class $$AccountSubtypesTableReferences
    extends
        BaseReferences<_$AppDatabase, $AccountSubtypesTable, AccountSubtype> {
  $$AccountSubtypesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountTypesTable _accountTypeIdTable(_$AppDatabase db) => db
      .accountTypes
      .createAlias('account_subtypes__account_type_id__account_types__id');

  $$AccountTypesTableProcessedTableManager get accountTypeId {
    final $_column = $_itemColumn<int>('account_type_id')!;

    final manager = $$AccountTypesTableTableManager(
      $_db,
      $_db.accountTypes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AccountsTable, List<Account>> _accountsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.accounts,
    aliasName: 'account_subtypes__id__accounts__account_sub_type_id',
  );

  $$AccountsTableProcessedTableManager get accountsRefs {
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.accountSubTypeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_accountsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AccountSubtypesTableFilterComposer
    extends Composer<_$AppDatabase, $AccountSubtypesTable> {
  $$AccountSubtypesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get codeStart => $composableBuilder(
    column: $table.codeStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get codeEnd => $composableBuilder(
    column: $table.codeEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalBalance => $composableBuilder(
    column: $table.normalBalance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountTypesTableFilterComposer get accountTypeId {
    final $$AccountTypesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountTypeId,
      referencedTable: $db.accountTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountTypesTableFilterComposer(
            $db: $db,
            $table: $db.accountTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> accountsRefs(
    Expression<bool> Function($$AccountsTableFilterComposer f) f,
  ) {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.accountSubTypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountSubtypesTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountSubtypesTable> {
  $$AccountSubtypesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get codeStart => $composableBuilder(
    column: $table.codeStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get codeEnd => $composableBuilder(
    column: $table.codeEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalBalance => $composableBuilder(
    column: $table.normalBalance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountTypesTableOrderingComposer get accountTypeId {
    final $$AccountTypesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountTypeId,
      referencedTable: $db.accountTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountTypesTableOrderingComposer(
            $db: $db,
            $table: $db.accountTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountSubtypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountSubtypesTable> {
  $$AccountSubtypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get codeStart =>
      $composableBuilder(column: $table.codeStart, builder: (column) => column);

  GeneratedColumn<int> get codeEnd =>
      $composableBuilder(column: $table.codeEnd, builder: (column) => column);

  GeneratedColumn<String> get normalBalance => $composableBuilder(
    column: $table.normalBalance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  $$AccountTypesTableAnnotationComposer get accountTypeId {
    final $$AccountTypesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountTypeId,
      referencedTable: $db.accountTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountTypesTableAnnotationComposer(
            $db: $db,
            $table: $db.accountTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> accountsRefs<T extends Object>(
    Expression<T> Function($$AccountsTableAnnotationComposer a) f,
  ) {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.accountSubTypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountSubtypesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountSubtypesTable,
          AccountSubtype,
          $$AccountSubtypesTableFilterComposer,
          $$AccountSubtypesTableOrderingComposer,
          $$AccountSubtypesTableAnnotationComposer,
          $$AccountSubtypesTableCreateCompanionBuilder,
          $$AccountSubtypesTableUpdateCompanionBuilder,
          (AccountSubtype, $$AccountSubtypesTableReferences),
          AccountSubtype,
          PrefetchHooks Function({bool accountTypeId, bool accountsRefs})
        > {
  $$AccountSubtypesTableTableManager(
    _$AppDatabase db,
    $AccountSubtypesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountSubtypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountSubtypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountSubtypesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> accountTypeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> codeStart = const Value.absent(),
                Value<int> codeEnd = const Value.absent(),
                Value<String?> normalBalance = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => AccountSubtypesCompanion(
                id: id,
                accountTypeId: accountTypeId,
                name: name,
                codeStart: codeStart,
                codeEnd: codeEnd,
                normalBalance: normalBalance,
                description: description,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int accountTypeId,
                required String name,
                required int codeStart,
                required int codeEnd,
                Value<String?> normalBalance = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => AccountSubtypesCompanion.insert(
                id: id,
                accountTypeId: accountTypeId,
                name: name,
                codeStart: codeStart,
                codeEnd: codeEnd,
                normalBalance: normalBalance,
                description: description,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountSubtypesTable, AccountSubtype>(table),
                  $$AccountSubtypesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({accountTypeId = false, accountsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (accountsRefs) db.accounts],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (accountTypeId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.accountTypeId,
                                    referencedTable:
                                        $$AccountSubtypesTableReferences
                                            ._accountTypeIdTable(db),
                                    referencedColumn:
                                        $$AccountSubtypesTableReferences
                                            ._accountTypeIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (accountsRefs)
                        await $_getPrefetchedData<
                          AccountSubtype,
                          $AccountSubtypesTable,
                          Account
                        >(
                          currentTable: table,
                          referencedTable: $$AccountSubtypesTableReferences
                              ._accountsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountSubtypesTableReferences(
                                db,
                                table,
                                p0,
                              ).accountsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.accountSubTypeId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AccountSubtypesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountSubtypesTable,
      AccountSubtype,
      $$AccountSubtypesTableFilterComposer,
      $$AccountSubtypesTableOrderingComposer,
      $$AccountSubtypesTableAnnotationComposer,
      $$AccountSubtypesTableCreateCompanionBuilder,
      $$AccountSubtypesTableUpdateCompanionBuilder,
      (AccountSubtype, $$AccountSubtypesTableReferences),
      AccountSubtype,
      PrefetchHooks Function({bool accountTypeId, bool accountsRefs})
    >;
typedef $$AccountsTableCreateCompanionBuilder =
    AccountsCompanion Function({
      Value<int> id,
      required int accountCode,
      required String name,
      Value<String?> description,
      required int accountSubTypeId,
      Value<int> openingBalanceCents,
      Value<int> currentBalanceCents,
      Value<bool> isActive,
      Value<String> syncStatus,
      Value<PostingStatus> postingStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$AccountsTableUpdateCompanionBuilder =
    AccountsCompanion Function({
      Value<int> id,
      Value<int> accountCode,
      Value<String> name,
      Value<String?> description,
      Value<int> accountSubTypeId,
      Value<int> openingBalanceCents,
      Value<int> currentBalanceCents,
      Value<bool> isActive,
      Value<String> syncStatus,
      Value<PostingStatus> postingStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$AccountsTableReferences
    extends BaseReferences<_$AppDatabase, $AccountsTable, Account> {
  $$AccountsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AccountSubtypesTable _accountSubTypeIdTable(_$AppDatabase db) => db
      .accountSubtypes
      .createAlias('accounts__account_sub_type_id__account_subtypes__id');

  $$AccountSubtypesTableProcessedTableManager get accountSubTypeId {
    final $_column = $_itemColumn<int>('account_sub_type_id')!;

    final manager = $$AccountSubtypesTableTableManager(
      $_db,
      $_db.accountSubtypes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountSubTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AccountsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableFilterComposer({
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

  ColumnFilters<int> get accountCode => $composableBuilder(
    column: $table.accountCode,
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

  ColumnFilters<int> get openingBalanceCents => $composableBuilder(
    column: $table.openingBalanceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentBalanceCents => $composableBuilder(
    column: $table.currentBalanceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PostingStatus, PostingStatus, String>
  get postingStatus => $composableBuilder(
    column: $table.postingStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountSubtypesTableFilterComposer get accountSubTypeId {
    final $$AccountSubtypesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountSubTypeId,
      referencedTable: $db.accountSubtypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountSubtypesTableFilterComposer(
            $db: $db,
            $table: $db.accountSubtypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableOrderingComposer({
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

  ColumnOrderings<int> get accountCode => $composableBuilder(
    column: $table.accountCode,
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

  ColumnOrderings<int> get openingBalanceCents => $composableBuilder(
    column: $table.openingBalanceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentBalanceCents => $composableBuilder(
    column: $table.currentBalanceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get postingStatus => $composableBuilder(
    column: $table.postingStatus,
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

  $$AccountSubtypesTableOrderingComposer get accountSubTypeId {
    final $$AccountSubtypesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountSubTypeId,
      referencedTable: $db.accountSubtypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountSubtypesTableOrderingComposer(
            $db: $db,
            $table: $db.accountSubtypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get accountCode => $composableBuilder(
    column: $table.accountCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get openingBalanceCents => $composableBuilder(
    column: $table.openingBalanceCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentBalanceCents => $composableBuilder(
    column: $table.currentBalanceCents,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<PostingStatus, String> get postingStatus =>
      $composableBuilder(
        column: $table.postingStatus,
        builder: (column) => column,
      );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$AccountSubtypesTableAnnotationComposer get accountSubTypeId {
    final $$AccountSubtypesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountSubTypeId,
      referencedTable: $db.accountSubtypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountSubtypesTableAnnotationComposer(
            $db: $db,
            $table: $db.accountSubtypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountsTable,
          Account,
          $$AccountsTableFilterComposer,
          $$AccountsTableOrderingComposer,
          $$AccountsTableAnnotationComposer,
          $$AccountsTableCreateCompanionBuilder,
          $$AccountsTableUpdateCompanionBuilder,
          (Account, $$AccountsTableReferences),
          Account,
          PrefetchHooks Function({bool accountSubTypeId})
        > {
  $$AccountsTableTableManager(_$AppDatabase db, $AccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> accountCode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> accountSubTypeId = const Value.absent(),
                Value<int> openingBalanceCents = const Value.absent(),
                Value<int> currentBalanceCents = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<PostingStatus> postingStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AccountsCompanion(
                id: id,
                accountCode: accountCode,
                name: name,
                description: description,
                accountSubTypeId: accountSubTypeId,
                openingBalanceCents: openingBalanceCents,
                currentBalanceCents: currentBalanceCents,
                isActive: isActive,
                syncStatus: syncStatus,
                postingStatus: postingStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int accountCode,
                required String name,
                Value<String?> description = const Value.absent(),
                required int accountSubTypeId,
                Value<int> openingBalanceCents = const Value.absent(),
                Value<int> currentBalanceCents = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<PostingStatus> postingStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AccountsCompanion.insert(
                id: id,
                accountCode: accountCode,
                name: name,
                description: description,
                accountSubTypeId: accountSubTypeId,
                openingBalanceCents: openingBalanceCents,
                currentBalanceCents: currentBalanceCents,
                isActive: isActive,
                syncStatus: syncStatus,
                postingStatus: postingStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountsTable, Account>(table),
                  $$AccountsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountSubTypeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (accountSubTypeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.accountSubTypeId,
                                referencedTable: $$AccountsTableReferences
                                    ._accountSubTypeIdTable(db),
                                referencedColumn: $$AccountsTableReferences
                                    ._accountSubTypeIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountsTable,
      Account,
      $$AccountsTableFilterComposer,
      $$AccountsTableOrderingComposer,
      $$AccountsTableAnnotationComposer,
      $$AccountsTableCreateCompanionBuilder,
      $$AccountsTableUpdateCompanionBuilder,
      (Account, $$AccountsTableReferences),
      Account,
      PrefetchHooks Function({bool accountSubTypeId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AccountTypesTableTableManager get accountTypes =>
      $$AccountTypesTableTableManager(_db, _db.accountTypes);
  $$AccountSubtypesTableTableManager get accountSubtypes =>
      $$AccountSubtypesTableTableManager(_db, _db.accountSubtypes);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
}
