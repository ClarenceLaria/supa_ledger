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

class $AccountingPeriodsTable extends AccountingPeriods
    with TableInfo<$AccountingPeriodsTable, AccountingPeriod> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountingPeriodsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<AccountingPeriodStatus, String>
  status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        clientDefault: () => AccountingPeriodStatus.open.name,
      ).withConverter<AccountingPeriodStatus>(
        $AccountingPeriodsTable.$converterstatus,
      );
  static const VerificationMeta _isOpeningPeriodMeta = const VerificationMeta(
    'isOpeningPeriod',
  );
  @override
  late final GeneratedColumn<bool> isOpeningPeriod = GeneratedColumn<bool>(
    'is_opening_period',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_opening_period" IN (0, 1))',
    ),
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
  static const VerificationMeta _lockedAtMeta = const VerificationMeta(
    'lockedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lockedAt = GeneratedColumn<DateTime>(
    'locked_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    code,
    startDate,
    endDate,
    status,
    isOpeningPeriod,
    createdAt,
    lockedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounting_periods';
  @override
  VerificationContext validateIntegrity(
    Insertable<AccountingPeriod> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('is_opening_period')) {
      context.handle(
        _isOpeningPeriodMeta,
        isOpeningPeriod.isAcceptableOrUnknown(
          data['is_opening_period']!,
          _isOpeningPeriodMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isOpeningPeriodMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('locked_at')) {
      context.handle(
        _lockedAtMeta,
        lockedAt.isAcceptableOrUnknown(data['locked_at']!, _lockedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AccountingPeriod map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AccountingPeriod(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      )!,
      status: $AccountingPeriodsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      isOpeningPeriod: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_opening_period'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      lockedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}locked_at'],
      ),
    );
  }

  @override
  $AccountingPeriodsTable createAlias(String alias) {
    return $AccountingPeriodsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AccountingPeriodStatus, String, String>
  $converterstatus = const EnumNameConverter<AccountingPeriodStatus>(
    AccountingPeriodStatus.values,
  );
}

class AccountingPeriod extends DataClass
    implements Insertable<AccountingPeriod> {
  final int id;
  final String name;
  final String code;
  final DateTime startDate;
  final DateTime endDate;
  final AccountingPeriodStatus status;
  final bool isOpeningPeriod;
  final DateTime createdAt;
  final DateTime? lockedAt;
  const AccountingPeriod({
    required this.id,
    required this.name,
    required this.code,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.isOpeningPeriod,
    required this.createdAt,
    this.lockedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['code'] = Variable<String>(code);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    {
      map['status'] = Variable<String>(
        $AccountingPeriodsTable.$converterstatus.toSql(status),
      );
    }
    map['is_opening_period'] = Variable<bool>(isOpeningPeriod);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || lockedAt != null) {
      map['locked_at'] = Variable<DateTime>(lockedAt);
    }
    return map;
  }

  AccountingPeriodsCompanion toCompanion(bool nullToAbsent) {
    return AccountingPeriodsCompanion(
      id: Value(id),
      name: Value(name),
      code: Value(code),
      startDate: Value(startDate),
      endDate: Value(endDate),
      status: Value(status),
      isOpeningPeriod: Value(isOpeningPeriod),
      createdAt: Value(createdAt),
      lockedAt: lockedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lockedAt),
    );
  }

  factory AccountingPeriod.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AccountingPeriod(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      code: serializer.fromJson<String>(json['code']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      status: $AccountingPeriodsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      isOpeningPeriod: serializer.fromJson<bool>(json['isOpeningPeriod']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      lockedAt: serializer.fromJson<DateTime?>(json['lockedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'code': serializer.toJson<String>(code),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'status': serializer.toJson<String>(
        $AccountingPeriodsTable.$converterstatus.toJson(status),
      ),
      'isOpeningPeriod': serializer.toJson<bool>(isOpeningPeriod),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'lockedAt': serializer.toJson<DateTime?>(lockedAt),
    };
  }

  AccountingPeriod copyWith({
    int? id,
    String? name,
    String? code,
    DateTime? startDate,
    DateTime? endDate,
    AccountingPeriodStatus? status,
    bool? isOpeningPeriod,
    DateTime? createdAt,
    Value<DateTime?> lockedAt = const Value.absent(),
  }) => AccountingPeriod(
    id: id ?? this.id,
    name: name ?? this.name,
    code: code ?? this.code,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    status: status ?? this.status,
    isOpeningPeriod: isOpeningPeriod ?? this.isOpeningPeriod,
    createdAt: createdAt ?? this.createdAt,
    lockedAt: lockedAt.present ? lockedAt.value : this.lockedAt,
  );
  AccountingPeriod copyWithCompanion(AccountingPeriodsCompanion data) {
    return AccountingPeriod(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      code: data.code.present ? data.code.value : this.code,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      status: data.status.present ? data.status.value : this.status,
      isOpeningPeriod: data.isOpeningPeriod.present
          ? data.isOpeningPeriod.value
          : this.isOpeningPeriod,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lockedAt: data.lockedAt.present ? data.lockedAt.value : this.lockedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AccountingPeriod(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('isOpeningPeriod: $isOpeningPeriod, ')
          ..write('createdAt: $createdAt, ')
          ..write('lockedAt: $lockedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    code,
    startDate,
    endDate,
    status,
    isOpeningPeriod,
    createdAt,
    lockedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccountingPeriod &&
          other.id == this.id &&
          other.name == this.name &&
          other.code == this.code &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.status == this.status &&
          other.isOpeningPeriod == this.isOpeningPeriod &&
          other.createdAt == this.createdAt &&
          other.lockedAt == this.lockedAt);
}

class AccountingPeriodsCompanion extends UpdateCompanion<AccountingPeriod> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> code;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<AccountingPeriodStatus> status;
  final Value<bool> isOpeningPeriod;
  final Value<DateTime> createdAt;
  final Value<DateTime?> lockedAt;
  const AccountingPeriodsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.code = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.isOpeningPeriod = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lockedAt = const Value.absent(),
  });
  AccountingPeriodsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String code,
    required DateTime startDate,
    required DateTime endDate,
    this.status = const Value.absent(),
    required bool isOpeningPeriod,
    this.createdAt = const Value.absent(),
    this.lockedAt = const Value.absent(),
  }) : name = Value(name),
       code = Value(code),
       startDate = Value(startDate),
       endDate = Value(endDate),
       isOpeningPeriod = Value(isOpeningPeriod);
  static Insertable<AccountingPeriod> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? code,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? status,
    Expression<bool>? isOpeningPeriod,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? lockedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (code != null) 'code': code,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (status != null) 'status': status,
      if (isOpeningPeriod != null) 'is_opening_period': isOpeningPeriod,
      if (createdAt != null) 'created_at': createdAt,
      if (lockedAt != null) 'locked_at': lockedAt,
    });
  }

  AccountingPeriodsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? code,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<AccountingPeriodStatus>? status,
    Value<bool>? isOpeningPeriod,
    Value<DateTime>? createdAt,
    Value<DateTime?>? lockedAt,
  }) {
    return AccountingPeriodsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      isOpeningPeriod: isOpeningPeriod ?? this.isOpeningPeriod,
      createdAt: createdAt ?? this.createdAt,
      lockedAt: lockedAt ?? this.lockedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $AccountingPeriodsTable.$converterstatus.toSql(status.value),
      );
    }
    if (isOpeningPeriod.present) {
      map['is_opening_period'] = Variable<bool>(isOpeningPeriod.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lockedAt.present) {
      map['locked_at'] = Variable<DateTime>(lockedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountingPeriodsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('isOpeningPeriod: $isOpeningPeriod, ')
          ..write('createdAt: $createdAt, ')
          ..write('lockedAt: $lockedAt')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<int> entityId = GeneratedColumn<int>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Action, String> action =
      GeneratedColumn<String>(
        'action',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Action>($AuditLogsTable.$converteraction);
  static const VerificationMeta _oldValueMeta = const VerificationMeta(
    'oldValue',
  );
  @override
  late final GeneratedColumn<String> oldValue = GeneratedColumn<String>(
    'old_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _newValueMeta = const VerificationMeta(
    'newValue',
  );
  @override
  late final GeneratedColumn<String> newValue = GeneratedColumn<String>(
    'new_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _performedAtMeta = const VerificationMeta(
    'performedAt',
  );
  @override
  late final GeneratedColumn<DateTime> performedAt = GeneratedColumn<DateTime>(
    'performed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entityType,
    entityId,
    action,
    oldValue,
    newValue,
    performedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('old_value')) {
      context.handle(
        _oldValueMeta,
        oldValue.isAcceptableOrUnknown(data['old_value']!, _oldValueMeta),
      );
    }
    if (data.containsKey('new_value')) {
      context.handle(
        _newValueMeta,
        newValue.isAcceptableOrUnknown(data['new_value']!, _newValueMeta),
      );
    }
    if (data.containsKey('performed_at')) {
      context.handle(
        _performedAtMeta,
        performedAt.isAcceptableOrUnknown(
          data['performed_at']!,
          _performedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entity_id'],
      )!,
      action: $AuditLogsTable.$converteraction.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}action'],
        )!,
      ),
      oldValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}old_value'],
      ),
      newValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_value'],
      ),
      performedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}performed_at'],
      )!,
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Action, String, String> $converteraction =
      const EnumNameConverter<Action>(Action.values);
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final int id;
  final String entityType;
  final int entityId;
  final Action action;
  final String? oldValue;
  final String? newValue;
  final DateTime performedAt;
  const AuditLog({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.action,
    this.oldValue,
    this.newValue,
    required this.performedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<int>(entityId);
    {
      map['action'] = Variable<String>(
        $AuditLogsTable.$converteraction.toSql(action),
      );
    }
    if (!nullToAbsent || oldValue != null) {
      map['old_value'] = Variable<String>(oldValue);
    }
    if (!nullToAbsent || newValue != null) {
      map['new_value'] = Variable<String>(newValue);
    }
    map['performed_at'] = Variable<DateTime>(performedAt);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      entityType: Value(entityType),
      entityId: Value(entityId),
      action: Value(action),
      oldValue: oldValue == null && nullToAbsent
          ? const Value.absent()
          : Value(oldValue),
      newValue: newValue == null && nullToAbsent
          ? const Value.absent()
          : Value(newValue),
      performedAt: Value(performedAt),
    );
  }

  factory AuditLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      id: serializer.fromJson<int>(json['id']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<int>(json['entityId']),
      action: $AuditLogsTable.$converteraction.fromJson(
        serializer.fromJson<String>(json['action']),
      ),
      oldValue: serializer.fromJson<String?>(json['oldValue']),
      newValue: serializer.fromJson<String?>(json['newValue']),
      performedAt: serializer.fromJson<DateTime>(json['performedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<int>(entityId),
      'action': serializer.toJson<String>(
        $AuditLogsTable.$converteraction.toJson(action),
      ),
      'oldValue': serializer.toJson<String?>(oldValue),
      'newValue': serializer.toJson<String?>(newValue),
      'performedAt': serializer.toJson<DateTime>(performedAt),
    };
  }

  AuditLog copyWith({
    int? id,
    String? entityType,
    int? entityId,
    Action? action,
    Value<String?> oldValue = const Value.absent(),
    Value<String?> newValue = const Value.absent(),
    DateTime? performedAt,
  }) => AuditLog(
    id: id ?? this.id,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    action: action ?? this.action,
    oldValue: oldValue.present ? oldValue.value : this.oldValue,
    newValue: newValue.present ? newValue.value : this.newValue,
    performedAt: performedAt ?? this.performedAt,
  );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      id: data.id.present ? data.id.value : this.id,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      action: data.action.present ? data.action.value : this.action,
      oldValue: data.oldValue.present ? data.oldValue.value : this.oldValue,
      newValue: data.newValue.present ? data.newValue.value : this.newValue,
      performedAt: data.performedAt.present
          ? data.performedAt.value
          : this.performedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('oldValue: $oldValue, ')
          ..write('newValue: $newValue, ')
          ..write('performedAt: $performedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entityType,
    entityId,
    action,
    oldValue,
    newValue,
    performedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.id == this.id &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.action == this.action &&
          other.oldValue == this.oldValue &&
          other.newValue == this.newValue &&
          other.performedAt == this.performedAt);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<int> id;
  final Value<String> entityType;
  final Value<int> entityId;
  final Value<Action> action;
  final Value<String?> oldValue;
  final Value<String?> newValue;
  final Value<DateTime> performedAt;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.action = const Value.absent(),
    this.oldValue = const Value.absent(),
    this.newValue = const Value.absent(),
    this.performedAt = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    this.id = const Value.absent(),
    required String entityType,
    required int entityId,
    required Action action,
    this.oldValue = const Value.absent(),
    this.newValue = const Value.absent(),
    this.performedAt = const Value.absent(),
  }) : entityType = Value(entityType),
       entityId = Value(entityId),
       action = Value(action);
  static Insertable<AuditLog> custom({
    Expression<int>? id,
    Expression<String>? entityType,
    Expression<int>? entityId,
    Expression<String>? action,
    Expression<String>? oldValue,
    Expression<String>? newValue,
    Expression<DateTime>? performedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (action != null) 'action': action,
      if (oldValue != null) 'old_value': oldValue,
      if (newValue != null) 'new_value': newValue,
      if (performedAt != null) 'performed_at': performedAt,
    });
  }

  AuditLogsCompanion copyWith({
    Value<int>? id,
    Value<String>? entityType,
    Value<int>? entityId,
    Value<Action>? action,
    Value<String?>? oldValue,
    Value<String?>? newValue,
    Value<DateTime>? performedAt,
  }) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      action: action ?? this.action,
      oldValue: oldValue ?? this.oldValue,
      newValue: newValue ?? this.newValue,
      performedAt: performedAt ?? this.performedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<int>(entityId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(
        $AuditLogsTable.$converteraction.toSql(action.value),
      );
    }
    if (oldValue.present) {
      map['old_value'] = Variable<String>(oldValue.value);
    }
    if (newValue.present) {
      map['new_value'] = Variable<String>(newValue.value);
    }
    if (performedAt.present) {
      map['performed_at'] = Variable<DateTime>(performedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('oldValue: $oldValue, ')
          ..write('newValue: $newValue, ')
          ..write('performedAt: $performedAt')
          ..write(')'))
        .toString();
  }
}

class $ContactsTable extends Contacts with TableInfo<$ContactsTable, Contact> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContactsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ContactType, String> contactType =
      GeneratedColumn<String>(
        'contact_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ContactType>($ContactsTable.$convertercontactType);
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _taxPinMeta = const VerificationMeta('taxPin');
  @override
  late final GeneratedColumn<String> taxPin = GeneratedColumn<String>(
    'tax_pin',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    contactType,
    phoneNumber,
    email,
    address,
    taxPin,
    isActive,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contacts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Contact> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('tax_pin')) {
      context.handle(
        _taxPinMeta,
        taxPin.isAcceptableOrUnknown(data['tax_pin']!, _taxPinMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Contact map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Contact(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      contactType: $ContactsTable.$convertercontactType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}contact_type'],
        )!,
      ),
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      taxPin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tax_pin'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ContactsTable createAlias(String alias) {
    return $ContactsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ContactType, String, String> $convertercontactType =
      const EnumNameConverter<ContactType>(ContactType.values);
}

class Contact extends DataClass implements Insertable<Contact> {
  final int id;
  final String name;
  final ContactType contactType;
  final String? phoneNumber;
  final String? email;
  final String? address;
  final String? taxPin;
  final bool isActive;
  final DateTime createdAt;
  const Contact({
    required this.id,
    required this.name,
    required this.contactType,
    this.phoneNumber,
    this.email,
    this.address,
    this.taxPin,
    required this.isActive,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    {
      map['contact_type'] = Variable<String>(
        $ContactsTable.$convertercontactType.toSql(contactType),
      );
    }
    if (!nullToAbsent || phoneNumber != null) {
      map['phone_number'] = Variable<String>(phoneNumber);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || taxPin != null) {
      map['tax_pin'] = Variable<String>(taxPin);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ContactsCompanion toCompanion(bool nullToAbsent) {
    return ContactsCompanion(
      id: Value(id),
      name: Value(name),
      contactType: Value(contactType),
      phoneNumber: phoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneNumber),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      taxPin: taxPin == null && nullToAbsent
          ? const Value.absent()
          : Value(taxPin),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
    );
  }

  factory Contact.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Contact(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      contactType: $ContactsTable.$convertercontactType.fromJson(
        serializer.fromJson<String>(json['contactType']),
      ),
      phoneNumber: serializer.fromJson<String?>(json['phoneNumber']),
      email: serializer.fromJson<String?>(json['email']),
      address: serializer.fromJson<String?>(json['address']),
      taxPin: serializer.fromJson<String?>(json['taxPin']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'contactType': serializer.toJson<String>(
        $ContactsTable.$convertercontactType.toJson(contactType),
      ),
      'phoneNumber': serializer.toJson<String?>(phoneNumber),
      'email': serializer.toJson<String?>(email),
      'address': serializer.toJson<String?>(address),
      'taxPin': serializer.toJson<String?>(taxPin),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Contact copyWith({
    int? id,
    String? name,
    ContactType? contactType,
    Value<String?> phoneNumber = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> taxPin = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
  }) => Contact(
    id: id ?? this.id,
    name: name ?? this.name,
    contactType: contactType ?? this.contactType,
    phoneNumber: phoneNumber.present ? phoneNumber.value : this.phoneNumber,
    email: email.present ? email.value : this.email,
    address: address.present ? address.value : this.address,
    taxPin: taxPin.present ? taxPin.value : this.taxPin,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
  );
  Contact copyWithCompanion(ContactsCompanion data) {
    return Contact(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      contactType: data.contactType.present
          ? data.contactType.value
          : this.contactType,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      email: data.email.present ? data.email.value : this.email,
      address: data.address.present ? data.address.value : this.address,
      taxPin: data.taxPin.present ? data.taxPin.value : this.taxPin,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Contact(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('contactType: $contactType, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('taxPin: $taxPin, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    contactType,
    phoneNumber,
    email,
    address,
    taxPin,
    isActive,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Contact &&
          other.id == this.id &&
          other.name == this.name &&
          other.contactType == this.contactType &&
          other.phoneNumber == this.phoneNumber &&
          other.email == this.email &&
          other.address == this.address &&
          other.taxPin == this.taxPin &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt);
}

class ContactsCompanion extends UpdateCompanion<Contact> {
  final Value<int> id;
  final Value<String> name;
  final Value<ContactType> contactType;
  final Value<String?> phoneNumber;
  final Value<String?> email;
  final Value<String?> address;
  final Value<String?> taxPin;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  const ContactsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.contactType = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.taxPin = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ContactsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required ContactType contactType,
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.taxPin = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       contactType = Value(contactType);
  static Insertable<Contact> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? contactType,
    Expression<String>? phoneNumber,
    Expression<String>? email,
    Expression<String>? address,
    Expression<String>? taxPin,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (contactType != null) 'contact_type': contactType,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (taxPin != null) 'tax_pin': taxPin,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ContactsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<ContactType>? contactType,
    Value<String?>? phoneNumber,
    Value<String?>? email,
    Value<String?>? address,
    Value<String?>? taxPin,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
  }) {
    return ContactsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      contactType: contactType ?? this.contactType,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      address: address ?? this.address,
      taxPin: taxPin ?? this.taxPin,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (contactType.present) {
      map['contact_type'] = Variable<String>(
        $ContactsTable.$convertercontactType.toSql(contactType.value),
      );
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (taxPin.present) {
      map['tax_pin'] = Variable<String>(taxPin.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContactsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('contactType: $contactType, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('taxPin: $taxPin, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $StatementImportBatchesTable extends StatementImportBatches
    with TableInfo<$StatementImportBatchesTable, StatementImportBatche> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StatementImportBatchesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileHashMeta = const VerificationMeta(
    'fileHash',
  );
  @override
  late final GeneratedColumn<String> fileHash = GeneratedColumn<String>(
    'file_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<StatementType, String>
  statementType =
      GeneratedColumn<String>(
        'statement_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<StatementType>(
        $StatementImportBatchesTable.$converterstatementType,
      );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalTransactionsMeta = const VerificationMeta(
    'totalTransactions',
  );
  @override
  late final GeneratedColumn<int> totalTransactions = GeneratedColumn<int>(
    'total_transactions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ExtractionStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ExtractionStatus>(
        $StatementImportBatchesTable.$converterstatus,
      );
  static const VerificationMeta _importedAtMeta = const VerificationMeta(
    'importedAt',
  );
  @override
  late final GeneratedColumn<DateTime> importedAt = GeneratedColumn<DateTime>(
    'imported_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fileName,
    fileHash,
    statementType,
    accountId,
    startDate,
    endDate,
    totalTransactions,
    status,
    importedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'statement_import_batches';
  @override
  VerificationContext validateIntegrity(
    Insertable<StatementImportBatche> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('file_hash')) {
      context.handle(
        _fileHashMeta,
        fileHash.isAcceptableOrUnknown(data['file_hash']!, _fileHashMeta),
      );
    } else if (isInserting) {
      context.missing(_fileHashMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('total_transactions')) {
      context.handle(
        _totalTransactionsMeta,
        totalTransactions.isAcceptableOrUnknown(
          data['total_transactions']!,
          _totalTransactionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalTransactionsMeta);
    }
    if (data.containsKey('imported_at')) {
      context.handle(
        _importedAtMeta,
        importedAt.isAcceptableOrUnknown(data['imported_at']!, _importedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StatementImportBatche map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StatementImportBatche(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      fileHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_hash'],
      )!,
      statementType: $StatementImportBatchesTable.$converterstatementType
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}statement_type'],
            )!,
          ),
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      )!,
      totalTransactions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_transactions'],
      )!,
      status: $StatementImportBatchesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      importedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}imported_at'],
      )!,
    );
  }

  @override
  $StatementImportBatchesTable createAlias(String alias) {
    return $StatementImportBatchesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<StatementType, String, String>
  $converterstatementType = const EnumNameConverter<StatementType>(
    StatementType.values,
  );
  static JsonTypeConverter2<ExtractionStatus, String, String> $converterstatus =
      const EnumNameConverter<ExtractionStatus>(ExtractionStatus.values);
}

class StatementImportBatche extends DataClass
    implements Insertable<StatementImportBatche> {
  final int id;
  final String fileName;
  final String fileHash;
  final StatementType statementType;
  final int? accountId;
  final DateTime startDate;
  final DateTime endDate;
  final int totalTransactions;
  final ExtractionStatus status;
  final DateTime importedAt;
  const StatementImportBatche({
    required this.id,
    required this.fileName,
    required this.fileHash,
    required this.statementType,
    this.accountId,
    required this.startDate,
    required this.endDate,
    required this.totalTransactions,
    required this.status,
    required this.importedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['file_name'] = Variable<String>(fileName);
    map['file_hash'] = Variable<String>(fileHash);
    {
      map['statement_type'] = Variable<String>(
        $StatementImportBatchesTable.$converterstatementType.toSql(
          statementType,
        ),
      );
    }
    if (!nullToAbsent || accountId != null) {
      map['account_id'] = Variable<int>(accountId);
    }
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    map['total_transactions'] = Variable<int>(totalTransactions);
    {
      map['status'] = Variable<String>(
        $StatementImportBatchesTable.$converterstatus.toSql(status),
      );
    }
    map['imported_at'] = Variable<DateTime>(importedAt);
    return map;
  }

  StatementImportBatchesCompanion toCompanion(bool nullToAbsent) {
    return StatementImportBatchesCompanion(
      id: Value(id),
      fileName: Value(fileName),
      fileHash: Value(fileHash),
      statementType: Value(statementType),
      accountId: accountId == null && nullToAbsent
          ? const Value.absent()
          : Value(accountId),
      startDate: Value(startDate),
      endDate: Value(endDate),
      totalTransactions: Value(totalTransactions),
      status: Value(status),
      importedAt: Value(importedAt),
    );
  }

  factory StatementImportBatche.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StatementImportBatche(
      id: serializer.fromJson<int>(json['id']),
      fileName: serializer.fromJson<String>(json['fileName']),
      fileHash: serializer.fromJson<String>(json['fileHash']),
      statementType: $StatementImportBatchesTable.$converterstatementType
          .fromJson(serializer.fromJson<String>(json['statementType'])),
      accountId: serializer.fromJson<int?>(json['accountId']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      totalTransactions: serializer.fromJson<int>(json['totalTransactions']),
      status: $StatementImportBatchesTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      importedAt: serializer.fromJson<DateTime>(json['importedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fileName': serializer.toJson<String>(fileName),
      'fileHash': serializer.toJson<String>(fileHash),
      'statementType': serializer.toJson<String>(
        $StatementImportBatchesTable.$converterstatementType.toJson(
          statementType,
        ),
      ),
      'accountId': serializer.toJson<int?>(accountId),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'totalTransactions': serializer.toJson<int>(totalTransactions),
      'status': serializer.toJson<String>(
        $StatementImportBatchesTable.$converterstatus.toJson(status),
      ),
      'importedAt': serializer.toJson<DateTime>(importedAt),
    };
  }

  StatementImportBatche copyWith({
    int? id,
    String? fileName,
    String? fileHash,
    StatementType? statementType,
    Value<int?> accountId = const Value.absent(),
    DateTime? startDate,
    DateTime? endDate,
    int? totalTransactions,
    ExtractionStatus? status,
    DateTime? importedAt,
  }) => StatementImportBatche(
    id: id ?? this.id,
    fileName: fileName ?? this.fileName,
    fileHash: fileHash ?? this.fileHash,
    statementType: statementType ?? this.statementType,
    accountId: accountId.present ? accountId.value : this.accountId,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    totalTransactions: totalTransactions ?? this.totalTransactions,
    status: status ?? this.status,
    importedAt: importedAt ?? this.importedAt,
  );
  StatementImportBatche copyWithCompanion(
    StatementImportBatchesCompanion data,
  ) {
    return StatementImportBatche(
      id: data.id.present ? data.id.value : this.id,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      fileHash: data.fileHash.present ? data.fileHash.value : this.fileHash,
      statementType: data.statementType.present
          ? data.statementType.value
          : this.statementType,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      totalTransactions: data.totalTransactions.present
          ? data.totalTransactions.value
          : this.totalTransactions,
      status: data.status.present ? data.status.value : this.status,
      importedAt: data.importedAt.present
          ? data.importedAt.value
          : this.importedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StatementImportBatche(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('fileHash: $fileHash, ')
          ..write('statementType: $statementType, ')
          ..write('accountId: $accountId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('totalTransactions: $totalTransactions, ')
          ..write('status: $status, ')
          ..write('importedAt: $importedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fileName,
    fileHash,
    statementType,
    accountId,
    startDate,
    endDate,
    totalTransactions,
    status,
    importedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StatementImportBatche &&
          other.id == this.id &&
          other.fileName == this.fileName &&
          other.fileHash == this.fileHash &&
          other.statementType == this.statementType &&
          other.accountId == this.accountId &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.totalTransactions == this.totalTransactions &&
          other.status == this.status &&
          other.importedAt == this.importedAt);
}

class StatementImportBatchesCompanion
    extends UpdateCompanion<StatementImportBatche> {
  final Value<int> id;
  final Value<String> fileName;
  final Value<String> fileHash;
  final Value<StatementType> statementType;
  final Value<int?> accountId;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<int> totalTransactions;
  final Value<ExtractionStatus> status;
  final Value<DateTime> importedAt;
  const StatementImportBatchesCompanion({
    this.id = const Value.absent(),
    this.fileName = const Value.absent(),
    this.fileHash = const Value.absent(),
    this.statementType = const Value.absent(),
    this.accountId = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.totalTransactions = const Value.absent(),
    this.status = const Value.absent(),
    this.importedAt = const Value.absent(),
  });
  StatementImportBatchesCompanion.insert({
    this.id = const Value.absent(),
    required String fileName,
    required String fileHash,
    required StatementType statementType,
    this.accountId = const Value.absent(),
    required DateTime startDate,
    required DateTime endDate,
    required int totalTransactions,
    required ExtractionStatus status,
    this.importedAt = const Value.absent(),
  }) : fileName = Value(fileName),
       fileHash = Value(fileHash),
       statementType = Value(statementType),
       startDate = Value(startDate),
       endDate = Value(endDate),
       totalTransactions = Value(totalTransactions),
       status = Value(status);
  static Insertable<StatementImportBatche> custom({
    Expression<int>? id,
    Expression<String>? fileName,
    Expression<String>? fileHash,
    Expression<String>? statementType,
    Expression<int>? accountId,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<int>? totalTransactions,
    Expression<String>? status,
    Expression<DateTime>? importedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fileName != null) 'file_name': fileName,
      if (fileHash != null) 'file_hash': fileHash,
      if (statementType != null) 'statement_type': statementType,
      if (accountId != null) 'account_id': accountId,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (totalTransactions != null) 'total_transactions': totalTransactions,
      if (status != null) 'status': status,
      if (importedAt != null) 'imported_at': importedAt,
    });
  }

  StatementImportBatchesCompanion copyWith({
    Value<int>? id,
    Value<String>? fileName,
    Value<String>? fileHash,
    Value<StatementType>? statementType,
    Value<int?>? accountId,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<int>? totalTransactions,
    Value<ExtractionStatus>? status,
    Value<DateTime>? importedAt,
  }) {
    return StatementImportBatchesCompanion(
      id: id ?? this.id,
      fileName: fileName ?? this.fileName,
      fileHash: fileHash ?? this.fileHash,
      statementType: statementType ?? this.statementType,
      accountId: accountId ?? this.accountId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      totalTransactions: totalTransactions ?? this.totalTransactions,
      status: status ?? this.status,
      importedAt: importedAt ?? this.importedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (fileHash.present) {
      map['file_hash'] = Variable<String>(fileHash.value);
    }
    if (statementType.present) {
      map['statement_type'] = Variable<String>(
        $StatementImportBatchesTable.$converterstatementType.toSql(
          statementType.value,
        ),
      );
    }
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (totalTransactions.present) {
      map['total_transactions'] = Variable<int>(totalTransactions.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $StatementImportBatchesTable.$converterstatus.toSql(status.value),
      );
    }
    if (importedAt.present) {
      map['imported_at'] = Variable<DateTime>(importedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StatementImportBatchesCompanion(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('fileHash: $fileHash, ')
          ..write('statementType: $statementType, ')
          ..write('accountId: $accountId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('totalTransactions: $totalTransactions, ')
          ..write('status: $status, ')
          ..write('importedAt: $importedAt')
          ..write(')'))
        .toString();
  }
}

class $ImportedMpesaTransactionTable extends ImportedMpesaTransaction
    with
        TableInfo<
          $ImportedMpesaTransactionTable,
          ImportedMpesaTransactionData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImportedMpesaTransactionTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<int> batchId = GeneratedColumn<int>(
    'batch_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES statement_import_batches (id) ON DELETE NO ACTION',
    ),
  );
  static const VerificationMeta _receiptNumberMeta = const VerificationMeta(
    'receiptNumber',
  );
  @override
  late final GeneratedColumn<String> receiptNumber = GeneratedColumn<String>(
    'receipt_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _transactionDateMeta = const VerificationMeta(
    'transactionDate',
  );
  @override
  late final GeneratedColumn<DateTime> transactionDate =
      GeneratedColumn<DateTime>(
        'transaction_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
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
  static const VerificationMeta _counterPartyMeta = const VerificationMeta(
    'counterParty',
  );
  @override
  late final GeneratedColumn<String> counterParty = GeneratedColumn<String>(
    'counter_party',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paidInAmountMeta = const VerificationMeta(
    'paidInAmount',
  );
  @override
  late final GeneratedColumn<int> paidInAmount = GeneratedColumn<int>(
    'paid_in_amount',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _withdrawnAmountMeta = const VerificationMeta(
    'withdrawnAmount',
  );
  @override
  late final GeneratedColumn<int> withdrawnAmount = GeneratedColumn<int>(
    'withdrawn_amount',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _balanceAmountMeta = const VerificationMeta(
    'balanceAmount',
  );
  @override
  late final GeneratedColumn<int> balanceAmount = GeneratedColumn<int>(
    'balance_amount',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Status, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        clientDefault: () => Status.pending.name,
      ).withConverter<Status>($ImportedMpesaTransactionTable.$converterstatus);
  static const VerificationMeta _journalEntryIdMeta = const VerificationMeta(
    'journalEntryId',
  );
  @override
  late final GeneratedColumn<int> journalEntryId = GeneratedColumn<int>(
    'journal_entry_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    batchId,
    receiptNumber,
    transactionDate,
    description,
    counterParty,
    paidInAmount,
    withdrawnAmount,
    balanceAmount,
    status,
    journalEntryId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'imported_mpesa_transaction';
  @override
  VerificationContext validateIntegrity(
    Insertable<ImportedMpesaTransactionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_batchIdMeta);
    }
    if (data.containsKey('receipt_number')) {
      context.handle(
        _receiptNumberMeta,
        receiptNumber.isAcceptableOrUnknown(
          data['receipt_number']!,
          _receiptNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receiptNumberMeta);
    }
    if (data.containsKey('transaction_date')) {
      context.handle(
        _transactionDateMeta,
        transactionDate.isAcceptableOrUnknown(
          data['transaction_date']!,
          _transactionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionDateMeta);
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
    if (data.containsKey('counter_party')) {
      context.handle(
        _counterPartyMeta,
        counterParty.isAcceptableOrUnknown(
          data['counter_party']!,
          _counterPartyMeta,
        ),
      );
    }
    if (data.containsKey('paid_in_amount')) {
      context.handle(
        _paidInAmountMeta,
        paidInAmount.isAcceptableOrUnknown(
          data['paid_in_amount']!,
          _paidInAmountMeta,
        ),
      );
    }
    if (data.containsKey('withdrawn_amount')) {
      context.handle(
        _withdrawnAmountMeta,
        withdrawnAmount.isAcceptableOrUnknown(
          data['withdrawn_amount']!,
          _withdrawnAmountMeta,
        ),
      );
    }
    if (data.containsKey('balance_amount')) {
      context.handle(
        _balanceAmountMeta,
        balanceAmount.isAcceptableOrUnknown(
          data['balance_amount']!,
          _balanceAmountMeta,
        ),
      );
    }
    if (data.containsKey('journal_entry_id')) {
      context.handle(
        _journalEntryIdMeta,
        journalEntryId.isAcceptableOrUnknown(
          data['journal_entry_id']!,
          _journalEntryIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ImportedMpesaTransactionData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ImportedMpesaTransactionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}batch_id'],
      )!,
      receiptNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_number'],
      )!,
      transactionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}transaction_date'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      counterParty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}counter_party'],
      ),
      paidInAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paid_in_amount'],
      ),
      withdrawnAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}withdrawn_amount'],
      ),
      balanceAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}balance_amount'],
      ),
      status: $ImportedMpesaTransactionTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      journalEntryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}journal_entry_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ImportedMpesaTransactionTable createAlias(String alias) {
    return $ImportedMpesaTransactionTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Status, String, String> $converterstatus =
      const EnumNameConverter<Status>(Status.values);
}

class ImportedMpesaTransactionData extends DataClass
    implements Insertable<ImportedMpesaTransactionData> {
  final int id;
  final int batchId;
  final String receiptNumber;
  final DateTime transactionDate;
  final String? description;
  final String? counterParty;
  final int? paidInAmount;
  final int? withdrawnAmount;
  final int? balanceAmount;
  final Status status;
  final int? journalEntryId;
  final DateTime createdAt;
  const ImportedMpesaTransactionData({
    required this.id,
    required this.batchId,
    required this.receiptNumber,
    required this.transactionDate,
    this.description,
    this.counterParty,
    this.paidInAmount,
    this.withdrawnAmount,
    this.balanceAmount,
    required this.status,
    this.journalEntryId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['batch_id'] = Variable<int>(batchId);
    map['receipt_number'] = Variable<String>(receiptNumber);
    map['transaction_date'] = Variable<DateTime>(transactionDate);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || counterParty != null) {
      map['counter_party'] = Variable<String>(counterParty);
    }
    if (!nullToAbsent || paidInAmount != null) {
      map['paid_in_amount'] = Variable<int>(paidInAmount);
    }
    if (!nullToAbsent || withdrawnAmount != null) {
      map['withdrawn_amount'] = Variable<int>(withdrawnAmount);
    }
    if (!nullToAbsent || balanceAmount != null) {
      map['balance_amount'] = Variable<int>(balanceAmount);
    }
    {
      map['status'] = Variable<String>(
        $ImportedMpesaTransactionTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || journalEntryId != null) {
      map['journal_entry_id'] = Variable<int>(journalEntryId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ImportedMpesaTransactionCompanion toCompanion(bool nullToAbsent) {
    return ImportedMpesaTransactionCompanion(
      id: Value(id),
      batchId: Value(batchId),
      receiptNumber: Value(receiptNumber),
      transactionDate: Value(transactionDate),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      counterParty: counterParty == null && nullToAbsent
          ? const Value.absent()
          : Value(counterParty),
      paidInAmount: paidInAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(paidInAmount),
      withdrawnAmount: withdrawnAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(withdrawnAmount),
      balanceAmount: balanceAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(balanceAmount),
      status: Value(status),
      journalEntryId: journalEntryId == null && nullToAbsent
          ? const Value.absent()
          : Value(journalEntryId),
      createdAt: Value(createdAt),
    );
  }

  factory ImportedMpesaTransactionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ImportedMpesaTransactionData(
      id: serializer.fromJson<int>(json['id']),
      batchId: serializer.fromJson<int>(json['batchId']),
      receiptNumber: serializer.fromJson<String>(json['receiptNumber']),
      transactionDate: serializer.fromJson<DateTime>(json['transactionDate']),
      description: serializer.fromJson<String?>(json['description']),
      counterParty: serializer.fromJson<String?>(json['counterParty']),
      paidInAmount: serializer.fromJson<int?>(json['paidInAmount']),
      withdrawnAmount: serializer.fromJson<int?>(json['withdrawnAmount']),
      balanceAmount: serializer.fromJson<int?>(json['balanceAmount']),
      status: $ImportedMpesaTransactionTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      journalEntryId: serializer.fromJson<int?>(json['journalEntryId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'batchId': serializer.toJson<int>(batchId),
      'receiptNumber': serializer.toJson<String>(receiptNumber),
      'transactionDate': serializer.toJson<DateTime>(transactionDate),
      'description': serializer.toJson<String?>(description),
      'counterParty': serializer.toJson<String?>(counterParty),
      'paidInAmount': serializer.toJson<int?>(paidInAmount),
      'withdrawnAmount': serializer.toJson<int?>(withdrawnAmount),
      'balanceAmount': serializer.toJson<int?>(balanceAmount),
      'status': serializer.toJson<String>(
        $ImportedMpesaTransactionTable.$converterstatus.toJson(status),
      ),
      'journalEntryId': serializer.toJson<int?>(journalEntryId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ImportedMpesaTransactionData copyWith({
    int? id,
    int? batchId,
    String? receiptNumber,
    DateTime? transactionDate,
    Value<String?> description = const Value.absent(),
    Value<String?> counterParty = const Value.absent(),
    Value<int?> paidInAmount = const Value.absent(),
    Value<int?> withdrawnAmount = const Value.absent(),
    Value<int?> balanceAmount = const Value.absent(),
    Status? status,
    Value<int?> journalEntryId = const Value.absent(),
    DateTime? createdAt,
  }) => ImportedMpesaTransactionData(
    id: id ?? this.id,
    batchId: batchId ?? this.batchId,
    receiptNumber: receiptNumber ?? this.receiptNumber,
    transactionDate: transactionDate ?? this.transactionDate,
    description: description.present ? description.value : this.description,
    counterParty: counterParty.present ? counterParty.value : this.counterParty,
    paidInAmount: paidInAmount.present ? paidInAmount.value : this.paidInAmount,
    withdrawnAmount: withdrawnAmount.present
        ? withdrawnAmount.value
        : this.withdrawnAmount,
    balanceAmount: balanceAmount.present
        ? balanceAmount.value
        : this.balanceAmount,
    status: status ?? this.status,
    journalEntryId: journalEntryId.present
        ? journalEntryId.value
        : this.journalEntryId,
    createdAt: createdAt ?? this.createdAt,
  );
  ImportedMpesaTransactionData copyWithCompanion(
    ImportedMpesaTransactionCompanion data,
  ) {
    return ImportedMpesaTransactionData(
      id: data.id.present ? data.id.value : this.id,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      receiptNumber: data.receiptNumber.present
          ? data.receiptNumber.value
          : this.receiptNumber,
      transactionDate: data.transactionDate.present
          ? data.transactionDate.value
          : this.transactionDate,
      description: data.description.present
          ? data.description.value
          : this.description,
      counterParty: data.counterParty.present
          ? data.counterParty.value
          : this.counterParty,
      paidInAmount: data.paidInAmount.present
          ? data.paidInAmount.value
          : this.paidInAmount,
      withdrawnAmount: data.withdrawnAmount.present
          ? data.withdrawnAmount.value
          : this.withdrawnAmount,
      balanceAmount: data.balanceAmount.present
          ? data.balanceAmount.value
          : this.balanceAmount,
      status: data.status.present ? data.status.value : this.status,
      journalEntryId: data.journalEntryId.present
          ? data.journalEntryId.value
          : this.journalEntryId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ImportedMpesaTransactionData(')
          ..write('id: $id, ')
          ..write('batchId: $batchId, ')
          ..write('receiptNumber: $receiptNumber, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('description: $description, ')
          ..write('counterParty: $counterParty, ')
          ..write('paidInAmount: $paidInAmount, ')
          ..write('withdrawnAmount: $withdrawnAmount, ')
          ..write('balanceAmount: $balanceAmount, ')
          ..write('status: $status, ')
          ..write('journalEntryId: $journalEntryId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    batchId,
    receiptNumber,
    transactionDate,
    description,
    counterParty,
    paidInAmount,
    withdrawnAmount,
    balanceAmount,
    status,
    journalEntryId,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImportedMpesaTransactionData &&
          other.id == this.id &&
          other.batchId == this.batchId &&
          other.receiptNumber == this.receiptNumber &&
          other.transactionDate == this.transactionDate &&
          other.description == this.description &&
          other.counterParty == this.counterParty &&
          other.paidInAmount == this.paidInAmount &&
          other.withdrawnAmount == this.withdrawnAmount &&
          other.balanceAmount == this.balanceAmount &&
          other.status == this.status &&
          other.journalEntryId == this.journalEntryId &&
          other.createdAt == this.createdAt);
}

class ImportedMpesaTransactionCompanion
    extends UpdateCompanion<ImportedMpesaTransactionData> {
  final Value<int> id;
  final Value<int> batchId;
  final Value<String> receiptNumber;
  final Value<DateTime> transactionDate;
  final Value<String?> description;
  final Value<String?> counterParty;
  final Value<int?> paidInAmount;
  final Value<int?> withdrawnAmount;
  final Value<int?> balanceAmount;
  final Value<Status> status;
  final Value<int?> journalEntryId;
  final Value<DateTime> createdAt;
  const ImportedMpesaTransactionCompanion({
    this.id = const Value.absent(),
    this.batchId = const Value.absent(),
    this.receiptNumber = const Value.absent(),
    this.transactionDate = const Value.absent(),
    this.description = const Value.absent(),
    this.counterParty = const Value.absent(),
    this.paidInAmount = const Value.absent(),
    this.withdrawnAmount = const Value.absent(),
    this.balanceAmount = const Value.absent(),
    this.status = const Value.absent(),
    this.journalEntryId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ImportedMpesaTransactionCompanion.insert({
    this.id = const Value.absent(),
    required int batchId,
    required String receiptNumber,
    required DateTime transactionDate,
    this.description = const Value.absent(),
    this.counterParty = const Value.absent(),
    this.paidInAmount = const Value.absent(),
    this.withdrawnAmount = const Value.absent(),
    this.balanceAmount = const Value.absent(),
    this.status = const Value.absent(),
    this.journalEntryId = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : batchId = Value(batchId),
       receiptNumber = Value(receiptNumber),
       transactionDate = Value(transactionDate);
  static Insertable<ImportedMpesaTransactionData> custom({
    Expression<int>? id,
    Expression<int>? batchId,
    Expression<String>? receiptNumber,
    Expression<DateTime>? transactionDate,
    Expression<String>? description,
    Expression<String>? counterParty,
    Expression<int>? paidInAmount,
    Expression<int>? withdrawnAmount,
    Expression<int>? balanceAmount,
    Expression<String>? status,
    Expression<int>? journalEntryId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (batchId != null) 'batch_id': batchId,
      if (receiptNumber != null) 'receipt_number': receiptNumber,
      if (transactionDate != null) 'transaction_date': transactionDate,
      if (description != null) 'description': description,
      if (counterParty != null) 'counter_party': counterParty,
      if (paidInAmount != null) 'paid_in_amount': paidInAmount,
      if (withdrawnAmount != null) 'withdrawn_amount': withdrawnAmount,
      if (balanceAmount != null) 'balance_amount': balanceAmount,
      if (status != null) 'status': status,
      if (journalEntryId != null) 'journal_entry_id': journalEntryId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ImportedMpesaTransactionCompanion copyWith({
    Value<int>? id,
    Value<int>? batchId,
    Value<String>? receiptNumber,
    Value<DateTime>? transactionDate,
    Value<String?>? description,
    Value<String?>? counterParty,
    Value<int?>? paidInAmount,
    Value<int?>? withdrawnAmount,
    Value<int?>? balanceAmount,
    Value<Status>? status,
    Value<int?>? journalEntryId,
    Value<DateTime>? createdAt,
  }) {
    return ImportedMpesaTransactionCompanion(
      id: id ?? this.id,
      batchId: batchId ?? this.batchId,
      receiptNumber: receiptNumber ?? this.receiptNumber,
      transactionDate: transactionDate ?? this.transactionDate,
      description: description ?? this.description,
      counterParty: counterParty ?? this.counterParty,
      paidInAmount: paidInAmount ?? this.paidInAmount,
      withdrawnAmount: withdrawnAmount ?? this.withdrawnAmount,
      balanceAmount: balanceAmount ?? this.balanceAmount,
      status: status ?? this.status,
      journalEntryId: journalEntryId ?? this.journalEntryId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<int>(batchId.value);
    }
    if (receiptNumber.present) {
      map['receipt_number'] = Variable<String>(receiptNumber.value);
    }
    if (transactionDate.present) {
      map['transaction_date'] = Variable<DateTime>(transactionDate.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (counterParty.present) {
      map['counter_party'] = Variable<String>(counterParty.value);
    }
    if (paidInAmount.present) {
      map['paid_in_amount'] = Variable<int>(paidInAmount.value);
    }
    if (withdrawnAmount.present) {
      map['withdrawn_amount'] = Variable<int>(withdrawnAmount.value);
    }
    if (balanceAmount.present) {
      map['balance_amount'] = Variable<int>(balanceAmount.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $ImportedMpesaTransactionTable.$converterstatus.toSql(status.value),
      );
    }
    if (journalEntryId.present) {
      map['journal_entry_id'] = Variable<int>(journalEntryId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImportedMpesaTransactionCompanion(')
          ..write('id: $id, ')
          ..write('batchId: $batchId, ')
          ..write('receiptNumber: $receiptNumber, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('description: $description, ')
          ..write('counterParty: $counterParty, ')
          ..write('paidInAmount: $paidInAmount, ')
          ..write('withdrawnAmount: $withdrawnAmount, ')
          ..write('balanceAmount: $balanceAmount, ')
          ..write('status: $status, ')
          ..write('journalEntryId: $journalEntryId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $JournalEntriesTable extends JournalEntries
    with TableInfo<$JournalEntriesTable, JournalEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _entryNumberMeta = const VerificationMeta(
    'entryNumber',
  );
  @override
  late final GeneratedColumn<String> entryNumber = GeneratedColumn<String>(
    'entry_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _transactionDateMeta = const VerificationMeta(
    'transactionDate',
  );
  @override
  late final GeneratedColumn<DateTime> transactionDate =
      GeneratedColumn<DateTime>(
        'transaction_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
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
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<JournalEntryStatus, String>
  status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => JournalEntryStatus.draft.name,
  ).withConverter<JournalEntryStatus>($JournalEntriesTable.$converterstatus);
  @override
  late final GeneratedColumnWithTypeConverter<JournalEntrySouce, String>
  source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => JournalEntrySouce.manual.name,
  ).withConverter<JournalEntrySouce>($JournalEntriesTable.$convertersource);
  static const VerificationMeta _debitAmountMeta = const VerificationMeta(
    'debitAmount',
  );
  @override
  late final GeneratedColumn<int> debitAmount = GeneratedColumn<int>(
    'debit_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creditAmountMeta = const VerificationMeta(
    'creditAmount',
  );
  @override
  late final GeneratedColumn<int> creditAmount = GeneratedColumn<int>(
    'credit_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _postedAtMeta = const VerificationMeta(
    'postedAt',
  );
  @override
  late final GeneratedColumn<DateTime> postedAt = GeneratedColumn<DateTime>(
    'posted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reversesEntryIdMeta = const VerificationMeta(
    'reversesEntryId',
  );
  @override
  late final GeneratedColumn<int> reversesEntryId = GeneratedColumn<int>(
    'reverses_entry_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reversalReasonMeta = const VerificationMeta(
    'reversalReason',
  );
  @override
  late final GeneratedColumn<String> reversalReason = GeneratedColumn<String>(
    'reversal_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isReversedMeta = const VerificationMeta(
    'isReversed',
  );
  @override
  late final GeneratedColumn<bool> isReversed = GeneratedColumn<bool>(
    'is_reversed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_reversed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    entryNumber,
    transactionDate,
    description,
    reference,
    status,
    source,
    debitAmount,
    creditAmount,
    postedAt,
    reversesEntryId,
    reversalReason,
    isReversed,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entry_number')) {
      context.handle(
        _entryNumberMeta,
        entryNumber.isAcceptableOrUnknown(
          data['entry_number']!,
          _entryNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_entryNumberMeta);
    }
    if (data.containsKey('transaction_date')) {
      context.handle(
        _transactionDateMeta,
        transactionDate.isAcceptableOrUnknown(
          data['transaction_date']!,
          _transactionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionDateMeta);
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
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    }
    if (data.containsKey('debit_amount')) {
      context.handle(
        _debitAmountMeta,
        debitAmount.isAcceptableOrUnknown(
          data['debit_amount']!,
          _debitAmountMeta,
        ),
      );
    }
    if (data.containsKey('credit_amount')) {
      context.handle(
        _creditAmountMeta,
        creditAmount.isAcceptableOrUnknown(
          data['credit_amount']!,
          _creditAmountMeta,
        ),
      );
    }
    if (data.containsKey('posted_at')) {
      context.handle(
        _postedAtMeta,
        postedAt.isAcceptableOrUnknown(data['posted_at']!, _postedAtMeta),
      );
    }
    if (data.containsKey('reverses_entry_id')) {
      context.handle(
        _reversesEntryIdMeta,
        reversesEntryId.isAcceptableOrUnknown(
          data['reverses_entry_id']!,
          _reversesEntryIdMeta,
        ),
      );
    }
    if (data.containsKey('reversal_reason')) {
      context.handle(
        _reversalReasonMeta,
        reversalReason.isAcceptableOrUnknown(
          data['reversal_reason']!,
          _reversalReasonMeta,
        ),
      );
    }
    if (data.containsKey('is_reversed')) {
      context.handle(
        _isReversedMeta,
        isReversed.isAcceptableOrUnknown(data['is_reversed']!, _isReversedMeta),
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
  JournalEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entryNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_number'],
      )!,
      transactionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}transaction_date'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      ),
      status: $JournalEntriesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      source: $JournalEntriesTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source'],
        )!,
      ),
      debitAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}debit_amount'],
      )!,
      creditAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credit_amount'],
      )!,
      postedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}posted_at'],
      ),
      reversesEntryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reverses_entry_id'],
      ),
      reversalReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reversal_reason'],
      ),
      isReversed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_reversed'],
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
  $JournalEntriesTable createAlias(String alias) {
    return $JournalEntriesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<JournalEntryStatus, String, String>
  $converterstatus = const EnumNameConverter<JournalEntryStatus>(
    JournalEntryStatus.values,
  );
  static JsonTypeConverter2<JournalEntrySouce, String, String>
  $convertersource = const EnumNameConverter<JournalEntrySouce>(
    JournalEntrySouce.values,
  );
}

class JournalEntry extends DataClass implements Insertable<JournalEntry> {
  final int id;
  final String entryNumber;
  final DateTime transactionDate;
  final String description;
  final String? reference;
  final JournalEntryStatus status;
  final JournalEntrySouce source;
  final int debitAmount;
  final int creditAmount;
  final DateTime? postedAt;
  final int? reversesEntryId;
  final String? reversalReason;
  final bool isReversed;
  final DateTime createdAt;
  final DateTime updatedAt;
  const JournalEntry({
    required this.id,
    required this.entryNumber,
    required this.transactionDate,
    required this.description,
    this.reference,
    required this.status,
    required this.source,
    required this.debitAmount,
    required this.creditAmount,
    this.postedAt,
    this.reversesEntryId,
    this.reversalReason,
    required this.isReversed,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entry_number'] = Variable<String>(entryNumber);
    map['transaction_date'] = Variable<DateTime>(transactionDate);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || reference != null) {
      map['reference'] = Variable<String>(reference);
    }
    {
      map['status'] = Variable<String>(
        $JournalEntriesTable.$converterstatus.toSql(status),
      );
    }
    {
      map['source'] = Variable<String>(
        $JournalEntriesTable.$convertersource.toSql(source),
      );
    }
    map['debit_amount'] = Variable<int>(debitAmount);
    map['credit_amount'] = Variable<int>(creditAmount);
    if (!nullToAbsent || postedAt != null) {
      map['posted_at'] = Variable<DateTime>(postedAt);
    }
    if (!nullToAbsent || reversesEntryId != null) {
      map['reverses_entry_id'] = Variable<int>(reversesEntryId);
    }
    if (!nullToAbsent || reversalReason != null) {
      map['reversal_reason'] = Variable<String>(reversalReason);
    }
    map['is_reversed'] = Variable<bool>(isReversed);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  JournalEntriesCompanion toCompanion(bool nullToAbsent) {
    return JournalEntriesCompanion(
      id: Value(id),
      entryNumber: Value(entryNumber),
      transactionDate: Value(transactionDate),
      description: Value(description),
      reference: reference == null && nullToAbsent
          ? const Value.absent()
          : Value(reference),
      status: Value(status),
      source: Value(source),
      debitAmount: Value(debitAmount),
      creditAmount: Value(creditAmount),
      postedAt: postedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(postedAt),
      reversesEntryId: reversesEntryId == null && nullToAbsent
          ? const Value.absent()
          : Value(reversesEntryId),
      reversalReason: reversalReason == null && nullToAbsent
          ? const Value.absent()
          : Value(reversalReason),
      isReversed: Value(isReversed),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory JournalEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalEntry(
      id: serializer.fromJson<int>(json['id']),
      entryNumber: serializer.fromJson<String>(json['entryNumber']),
      transactionDate: serializer.fromJson<DateTime>(json['transactionDate']),
      description: serializer.fromJson<String>(json['description']),
      reference: serializer.fromJson<String?>(json['reference']),
      status: $JournalEntriesTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      source: $JournalEntriesTable.$convertersource.fromJson(
        serializer.fromJson<String>(json['source']),
      ),
      debitAmount: serializer.fromJson<int>(json['debitAmount']),
      creditAmount: serializer.fromJson<int>(json['creditAmount']),
      postedAt: serializer.fromJson<DateTime?>(json['postedAt']),
      reversesEntryId: serializer.fromJson<int?>(json['reversesEntryId']),
      reversalReason: serializer.fromJson<String?>(json['reversalReason']),
      isReversed: serializer.fromJson<bool>(json['isReversed']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entryNumber': serializer.toJson<String>(entryNumber),
      'transactionDate': serializer.toJson<DateTime>(transactionDate),
      'description': serializer.toJson<String>(description),
      'reference': serializer.toJson<String?>(reference),
      'status': serializer.toJson<String>(
        $JournalEntriesTable.$converterstatus.toJson(status),
      ),
      'source': serializer.toJson<String>(
        $JournalEntriesTable.$convertersource.toJson(source),
      ),
      'debitAmount': serializer.toJson<int>(debitAmount),
      'creditAmount': serializer.toJson<int>(creditAmount),
      'postedAt': serializer.toJson<DateTime?>(postedAt),
      'reversesEntryId': serializer.toJson<int?>(reversesEntryId),
      'reversalReason': serializer.toJson<String?>(reversalReason),
      'isReversed': serializer.toJson<bool>(isReversed),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  JournalEntry copyWith({
    int? id,
    String? entryNumber,
    DateTime? transactionDate,
    String? description,
    Value<String?> reference = const Value.absent(),
    JournalEntryStatus? status,
    JournalEntrySouce? source,
    int? debitAmount,
    int? creditAmount,
    Value<DateTime?> postedAt = const Value.absent(),
    Value<int?> reversesEntryId = const Value.absent(),
    Value<String?> reversalReason = const Value.absent(),
    bool? isReversed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => JournalEntry(
    id: id ?? this.id,
    entryNumber: entryNumber ?? this.entryNumber,
    transactionDate: transactionDate ?? this.transactionDate,
    description: description ?? this.description,
    reference: reference.present ? reference.value : this.reference,
    status: status ?? this.status,
    source: source ?? this.source,
    debitAmount: debitAmount ?? this.debitAmount,
    creditAmount: creditAmount ?? this.creditAmount,
    postedAt: postedAt.present ? postedAt.value : this.postedAt,
    reversesEntryId: reversesEntryId.present
        ? reversesEntryId.value
        : this.reversesEntryId,
    reversalReason: reversalReason.present
        ? reversalReason.value
        : this.reversalReason,
    isReversed: isReversed ?? this.isReversed,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  JournalEntry copyWithCompanion(JournalEntriesCompanion data) {
    return JournalEntry(
      id: data.id.present ? data.id.value : this.id,
      entryNumber: data.entryNumber.present
          ? data.entryNumber.value
          : this.entryNumber,
      transactionDate: data.transactionDate.present
          ? data.transactionDate.value
          : this.transactionDate,
      description: data.description.present
          ? data.description.value
          : this.description,
      reference: data.reference.present ? data.reference.value : this.reference,
      status: data.status.present ? data.status.value : this.status,
      source: data.source.present ? data.source.value : this.source,
      debitAmount: data.debitAmount.present
          ? data.debitAmount.value
          : this.debitAmount,
      creditAmount: data.creditAmount.present
          ? data.creditAmount.value
          : this.creditAmount,
      postedAt: data.postedAt.present ? data.postedAt.value : this.postedAt,
      reversesEntryId: data.reversesEntryId.present
          ? data.reversesEntryId.value
          : this.reversesEntryId,
      reversalReason: data.reversalReason.present
          ? data.reversalReason.value
          : this.reversalReason,
      isReversed: data.isReversed.present
          ? data.isReversed.value
          : this.isReversed,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntry(')
          ..write('id: $id, ')
          ..write('entryNumber: $entryNumber, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('description: $description, ')
          ..write('reference: $reference, ')
          ..write('status: $status, ')
          ..write('source: $source, ')
          ..write('debitAmount: $debitAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('postedAt: $postedAt, ')
          ..write('reversesEntryId: $reversesEntryId, ')
          ..write('reversalReason: $reversalReason, ')
          ..write('isReversed: $isReversed, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entryNumber,
    transactionDate,
    description,
    reference,
    status,
    source,
    debitAmount,
    creditAmount,
    postedAt,
    reversesEntryId,
    reversalReason,
    isReversed,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalEntry &&
          other.id == this.id &&
          other.entryNumber == this.entryNumber &&
          other.transactionDate == this.transactionDate &&
          other.description == this.description &&
          other.reference == this.reference &&
          other.status == this.status &&
          other.source == this.source &&
          other.debitAmount == this.debitAmount &&
          other.creditAmount == this.creditAmount &&
          other.postedAt == this.postedAt &&
          other.reversesEntryId == this.reversesEntryId &&
          other.reversalReason == this.reversalReason &&
          other.isReversed == this.isReversed &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class JournalEntriesCompanion extends UpdateCompanion<JournalEntry> {
  final Value<int> id;
  final Value<String> entryNumber;
  final Value<DateTime> transactionDate;
  final Value<String> description;
  final Value<String?> reference;
  final Value<JournalEntryStatus> status;
  final Value<JournalEntrySouce> source;
  final Value<int> debitAmount;
  final Value<int> creditAmount;
  final Value<DateTime?> postedAt;
  final Value<int?> reversesEntryId;
  final Value<String?> reversalReason;
  final Value<bool> isReversed;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const JournalEntriesCompanion({
    this.id = const Value.absent(),
    this.entryNumber = const Value.absent(),
    this.transactionDate = const Value.absent(),
    this.description = const Value.absent(),
    this.reference = const Value.absent(),
    this.status = const Value.absent(),
    this.source = const Value.absent(),
    this.debitAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    this.postedAt = const Value.absent(),
    this.reversesEntryId = const Value.absent(),
    this.reversalReason = const Value.absent(),
    this.isReversed = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  JournalEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String entryNumber,
    required DateTime transactionDate,
    required String description,
    this.reference = const Value.absent(),
    this.status = const Value.absent(),
    this.source = const Value.absent(),
    this.debitAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    this.postedAt = const Value.absent(),
    this.reversesEntryId = const Value.absent(),
    this.reversalReason = const Value.absent(),
    this.isReversed = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : entryNumber = Value(entryNumber),
       transactionDate = Value(transactionDate),
       description = Value(description);
  static Insertable<JournalEntry> custom({
    Expression<int>? id,
    Expression<String>? entryNumber,
    Expression<DateTime>? transactionDate,
    Expression<String>? description,
    Expression<String>? reference,
    Expression<String>? status,
    Expression<String>? source,
    Expression<int>? debitAmount,
    Expression<int>? creditAmount,
    Expression<DateTime>? postedAt,
    Expression<int>? reversesEntryId,
    Expression<String>? reversalReason,
    Expression<bool>? isReversed,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entryNumber != null) 'entry_number': entryNumber,
      if (transactionDate != null) 'transaction_date': transactionDate,
      if (description != null) 'description': description,
      if (reference != null) 'reference': reference,
      if (status != null) 'status': status,
      if (source != null) 'source': source,
      if (debitAmount != null) 'debit_amount': debitAmount,
      if (creditAmount != null) 'credit_amount': creditAmount,
      if (postedAt != null) 'posted_at': postedAt,
      if (reversesEntryId != null) 'reverses_entry_id': reversesEntryId,
      if (reversalReason != null) 'reversal_reason': reversalReason,
      if (isReversed != null) 'is_reversed': isReversed,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  JournalEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? entryNumber,
    Value<DateTime>? transactionDate,
    Value<String>? description,
    Value<String?>? reference,
    Value<JournalEntryStatus>? status,
    Value<JournalEntrySouce>? source,
    Value<int>? debitAmount,
    Value<int>? creditAmount,
    Value<DateTime?>? postedAt,
    Value<int?>? reversesEntryId,
    Value<String?>? reversalReason,
    Value<bool>? isReversed,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return JournalEntriesCompanion(
      id: id ?? this.id,
      entryNumber: entryNumber ?? this.entryNumber,
      transactionDate: transactionDate ?? this.transactionDate,
      description: description ?? this.description,
      reference: reference ?? this.reference,
      status: status ?? this.status,
      source: source ?? this.source,
      debitAmount: debitAmount ?? this.debitAmount,
      creditAmount: creditAmount ?? this.creditAmount,
      postedAt: postedAt ?? this.postedAt,
      reversesEntryId: reversesEntryId ?? this.reversesEntryId,
      reversalReason: reversalReason ?? this.reversalReason,
      isReversed: isReversed ?? this.isReversed,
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
    if (entryNumber.present) {
      map['entry_number'] = Variable<String>(entryNumber.value);
    }
    if (transactionDate.present) {
      map['transaction_date'] = Variable<DateTime>(transactionDate.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $JournalEntriesTable.$converterstatus.toSql(status.value),
      );
    }
    if (source.present) {
      map['source'] = Variable<String>(
        $JournalEntriesTable.$convertersource.toSql(source.value),
      );
    }
    if (debitAmount.present) {
      map['debit_amount'] = Variable<int>(debitAmount.value);
    }
    if (creditAmount.present) {
      map['credit_amount'] = Variable<int>(creditAmount.value);
    }
    if (postedAt.present) {
      map['posted_at'] = Variable<DateTime>(postedAt.value);
    }
    if (reversesEntryId.present) {
      map['reverses_entry_id'] = Variable<int>(reversesEntryId.value);
    }
    if (reversalReason.present) {
      map['reversal_reason'] = Variable<String>(reversalReason.value);
    }
    if (isReversed.present) {
      map['is_reversed'] = Variable<bool>(isReversed.value);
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
    return (StringBuffer('JournalEntriesCompanion(')
          ..write('id: $id, ')
          ..write('entryNumber: $entryNumber, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('description: $description, ')
          ..write('reference: $reference, ')
          ..write('status: $status, ')
          ..write('source: $source, ')
          ..write('debitAmount: $debitAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('postedAt: $postedAt, ')
          ..write('reversesEntryId: $reversesEntryId, ')
          ..write('reversalReason: $reversalReason, ')
          ..write('isReversed: $isReversed, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $JournalEntryLinesTable extends JournalEntryLines
    with TableInfo<$JournalEntryLinesTable, JournalEntryLine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalEntryLinesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _journalEntryIdMeta = const VerificationMeta(
    'journalEntryId',
  );
  @override
  late final GeneratedColumn<int> journalEntryId = GeneratedColumn<int>(
    'journal_entry_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES journal_entries (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _contactIdMeta = const VerificationMeta(
    'contactId',
  );
  @override
  late final GeneratedColumn<int> contactId = GeneratedColumn<int>(
    'contact_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES contacts (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE RESTRICT',
    ),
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
  static const VerificationMeta _debitAmountMeta = const VerificationMeta(
    'debitAmount',
  );
  @override
  late final GeneratedColumn<int> debitAmount = GeneratedColumn<int>(
    'debit_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creditAmountMeta = const VerificationMeta(
    'creditAmount',
  );
  @override
  late final GeneratedColumn<int> creditAmount = GeneratedColumn<int>(
    'credit_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lineNumberMeta = const VerificationMeta(
    'lineNumber',
  );
  @override
  late final GeneratedColumn<int> lineNumber = GeneratedColumn<int>(
    'line_number',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    journalEntryId,
    contactId,
    accountId,
    description,
    debitAmount,
    creditAmount,
    lineNumber,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_entry_lines';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalEntryLine> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('journal_entry_id')) {
      context.handle(
        _journalEntryIdMeta,
        journalEntryId.isAcceptableOrUnknown(
          data['journal_entry_id']!,
          _journalEntryIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_journalEntryIdMeta);
    }
    if (data.containsKey('contact_id')) {
      context.handle(
        _contactIdMeta,
        contactId.isAcceptableOrUnknown(data['contact_id']!, _contactIdMeta),
      );
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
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
    if (data.containsKey('debit_amount')) {
      context.handle(
        _debitAmountMeta,
        debitAmount.isAcceptableOrUnknown(
          data['debit_amount']!,
          _debitAmountMeta,
        ),
      );
    }
    if (data.containsKey('credit_amount')) {
      context.handle(
        _creditAmountMeta,
        creditAmount.isAcceptableOrUnknown(
          data['credit_amount']!,
          _creditAmountMeta,
        ),
      );
    }
    if (data.containsKey('line_number')) {
      context.handle(
        _lineNumberMeta,
        lineNumber.isAcceptableOrUnknown(data['line_number']!, _lineNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_lineNumberMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {journalEntryId, lineNumber},
  ];
  @override
  JournalEntryLine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalEntryLine(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      journalEntryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}journal_entry_id'],
      )!,
      contactId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}contact_id'],
      ),
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      debitAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}debit_amount'],
      )!,
      creditAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credit_amount'],
      )!,
      lineNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}line_number'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $JournalEntryLinesTable createAlias(String alias) {
    return $JournalEntryLinesTable(attachedDatabase, alias);
  }
}

class JournalEntryLine extends DataClass
    implements Insertable<JournalEntryLine> {
  final int id;
  final int journalEntryId;
  final int? contactId;
  final int accountId;
  final String? description;
  final int debitAmount;
  final int creditAmount;
  final int lineNumber;
  final DateTime createdAt;
  const JournalEntryLine({
    required this.id,
    required this.journalEntryId,
    this.contactId,
    required this.accountId,
    this.description,
    required this.debitAmount,
    required this.creditAmount,
    required this.lineNumber,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['journal_entry_id'] = Variable<int>(journalEntryId);
    if (!nullToAbsent || contactId != null) {
      map['contact_id'] = Variable<int>(contactId);
    }
    map['account_id'] = Variable<int>(accountId);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['debit_amount'] = Variable<int>(debitAmount);
    map['credit_amount'] = Variable<int>(creditAmount);
    map['line_number'] = Variable<int>(lineNumber);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  JournalEntryLinesCompanion toCompanion(bool nullToAbsent) {
    return JournalEntryLinesCompanion(
      id: Value(id),
      journalEntryId: Value(journalEntryId),
      contactId: contactId == null && nullToAbsent
          ? const Value.absent()
          : Value(contactId),
      accountId: Value(accountId),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      debitAmount: Value(debitAmount),
      creditAmount: Value(creditAmount),
      lineNumber: Value(lineNumber),
      createdAt: Value(createdAt),
    );
  }

  factory JournalEntryLine.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalEntryLine(
      id: serializer.fromJson<int>(json['id']),
      journalEntryId: serializer.fromJson<int>(json['journalEntryId']),
      contactId: serializer.fromJson<int?>(json['contactId']),
      accountId: serializer.fromJson<int>(json['accountId']),
      description: serializer.fromJson<String?>(json['description']),
      debitAmount: serializer.fromJson<int>(json['debitAmount']),
      creditAmount: serializer.fromJson<int>(json['creditAmount']),
      lineNumber: serializer.fromJson<int>(json['lineNumber']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'journalEntryId': serializer.toJson<int>(journalEntryId),
      'contactId': serializer.toJson<int?>(contactId),
      'accountId': serializer.toJson<int>(accountId),
      'description': serializer.toJson<String?>(description),
      'debitAmount': serializer.toJson<int>(debitAmount),
      'creditAmount': serializer.toJson<int>(creditAmount),
      'lineNumber': serializer.toJson<int>(lineNumber),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  JournalEntryLine copyWith({
    int? id,
    int? journalEntryId,
    Value<int?> contactId = const Value.absent(),
    int? accountId,
    Value<String?> description = const Value.absent(),
    int? debitAmount,
    int? creditAmount,
    int? lineNumber,
    DateTime? createdAt,
  }) => JournalEntryLine(
    id: id ?? this.id,
    journalEntryId: journalEntryId ?? this.journalEntryId,
    contactId: contactId.present ? contactId.value : this.contactId,
    accountId: accountId ?? this.accountId,
    description: description.present ? description.value : this.description,
    debitAmount: debitAmount ?? this.debitAmount,
    creditAmount: creditAmount ?? this.creditAmount,
    lineNumber: lineNumber ?? this.lineNumber,
    createdAt: createdAt ?? this.createdAt,
  );
  JournalEntryLine copyWithCompanion(JournalEntryLinesCompanion data) {
    return JournalEntryLine(
      id: data.id.present ? data.id.value : this.id,
      journalEntryId: data.journalEntryId.present
          ? data.journalEntryId.value
          : this.journalEntryId,
      contactId: data.contactId.present ? data.contactId.value : this.contactId,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      description: data.description.present
          ? data.description.value
          : this.description,
      debitAmount: data.debitAmount.present
          ? data.debitAmount.value
          : this.debitAmount,
      creditAmount: data.creditAmount.present
          ? data.creditAmount.value
          : this.creditAmount,
      lineNumber: data.lineNumber.present
          ? data.lineNumber.value
          : this.lineNumber,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntryLine(')
          ..write('id: $id, ')
          ..write('journalEntryId: $journalEntryId, ')
          ..write('contactId: $contactId, ')
          ..write('accountId: $accountId, ')
          ..write('description: $description, ')
          ..write('debitAmount: $debitAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    journalEntryId,
    contactId,
    accountId,
    description,
    debitAmount,
    creditAmount,
    lineNumber,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalEntryLine &&
          other.id == this.id &&
          other.journalEntryId == this.journalEntryId &&
          other.contactId == this.contactId &&
          other.accountId == this.accountId &&
          other.description == this.description &&
          other.debitAmount == this.debitAmount &&
          other.creditAmount == this.creditAmount &&
          other.lineNumber == this.lineNumber &&
          other.createdAt == this.createdAt);
}

class JournalEntryLinesCompanion extends UpdateCompanion<JournalEntryLine> {
  final Value<int> id;
  final Value<int> journalEntryId;
  final Value<int?> contactId;
  final Value<int> accountId;
  final Value<String?> description;
  final Value<int> debitAmount;
  final Value<int> creditAmount;
  final Value<int> lineNumber;
  final Value<DateTime> createdAt;
  const JournalEntryLinesCompanion({
    this.id = const Value.absent(),
    this.journalEntryId = const Value.absent(),
    this.contactId = const Value.absent(),
    this.accountId = const Value.absent(),
    this.description = const Value.absent(),
    this.debitAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    this.lineNumber = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  JournalEntryLinesCompanion.insert({
    this.id = const Value.absent(),
    required int journalEntryId,
    this.contactId = const Value.absent(),
    required int accountId,
    this.description = const Value.absent(),
    this.debitAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    required int lineNumber,
    this.createdAt = const Value.absent(),
  }) : journalEntryId = Value(journalEntryId),
       accountId = Value(accountId),
       lineNumber = Value(lineNumber);
  static Insertable<JournalEntryLine> custom({
    Expression<int>? id,
    Expression<int>? journalEntryId,
    Expression<int>? contactId,
    Expression<int>? accountId,
    Expression<String>? description,
    Expression<int>? debitAmount,
    Expression<int>? creditAmount,
    Expression<int>? lineNumber,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (journalEntryId != null) 'journal_entry_id': journalEntryId,
      if (contactId != null) 'contact_id': contactId,
      if (accountId != null) 'account_id': accountId,
      if (description != null) 'description': description,
      if (debitAmount != null) 'debit_amount': debitAmount,
      if (creditAmount != null) 'credit_amount': creditAmount,
      if (lineNumber != null) 'line_number': lineNumber,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  JournalEntryLinesCompanion copyWith({
    Value<int>? id,
    Value<int>? journalEntryId,
    Value<int?>? contactId,
    Value<int>? accountId,
    Value<String?>? description,
    Value<int>? debitAmount,
    Value<int>? creditAmount,
    Value<int>? lineNumber,
    Value<DateTime>? createdAt,
  }) {
    return JournalEntryLinesCompanion(
      id: id ?? this.id,
      journalEntryId: journalEntryId ?? this.journalEntryId,
      contactId: contactId ?? this.contactId,
      accountId: accountId ?? this.accountId,
      description: description ?? this.description,
      debitAmount: debitAmount ?? this.debitAmount,
      creditAmount: creditAmount ?? this.creditAmount,
      lineNumber: lineNumber ?? this.lineNumber,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (journalEntryId.present) {
      map['journal_entry_id'] = Variable<int>(journalEntryId.value);
    }
    if (contactId.present) {
      map['contact_id'] = Variable<int>(contactId.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (debitAmount.present) {
      map['debit_amount'] = Variable<int>(debitAmount.value);
    }
    if (creditAmount.present) {
      map['credit_amount'] = Variable<int>(creditAmount.value);
    }
    if (lineNumber.present) {
      map['line_number'] = Variable<int>(lineNumber.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntryLinesCompanion(')
          ..write('id: $id, ')
          ..write('journalEntryId: $journalEntryId, ')
          ..write('contactId: $contactId, ')
          ..write('accountId: $accountId, ')
          ..write('description: $description, ')
          ..write('debitAmount: $debitAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $MpesaTransactionsTable extends MpesaTransactions
    with TableInfo<$MpesaTransactionsTable, MpesaTransaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MpesaTransactionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _receiptNumberMeta = const VerificationMeta(
    'receiptNumber',
  );
  @override
  late final GeneratedColumn<String> receiptNumber = GeneratedColumn<String>(
    'receipt_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completionTimeMeta = const VerificationMeta(
    'completionTime',
  );
  @override
  late final GeneratedColumn<DateTime> completionTime =
      GeneratedColumn<DateTime>(
        'completion_time',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _detailsMeta = const VerificationMeta(
    'details',
  );
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
    'details',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionStatusMeta = const VerificationMeta(
    'transactionStatus',
  );
  @override
  late final GeneratedColumn<String> transactionStatus =
      GeneratedColumn<String>(
        'transaction_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _paidInAmountMeta = const VerificationMeta(
    'paidInAmount',
  );
  @override
  late final GeneratedColumn<double> paidInAmount = GeneratedColumn<double>(
    'paid_in_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _withdrawnAmountMeta = const VerificationMeta(
    'withdrawnAmount',
  );
  @override
  late final GeneratedColumn<double> withdrawnAmount = GeneratedColumn<double>(
    'withdrawn_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _balanceAmountMeta = const VerificationMeta(
    'balanceAmount',
  );
  @override
  late final GeneratedColumn<double> balanceAmount = GeneratedColumn<double>(
    'balance_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionTypeMeta = const VerificationMeta(
    'transactionType',
  );
  @override
  late final GeneratedColumn<String> transactionType = GeneratedColumn<String>(
    'transaction_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _otherPartyMeta = const VerificationMeta(
    'otherParty',
  );
  @override
  late final GeneratedColumn<String> otherParty = GeneratedColumn<String>(
    'other_party',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<MpesaTransactionSource, String>
  source =
      GeneratedColumn<String>(
        'source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<MpesaTransactionSource>(
        $MpesaTransactionsTable.$convertersource,
      );
  static const VerificationMeta _savedAtMeta = const VerificationMeta(
    'savedAt',
  );
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
    'saved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    receiptNumber,
    completionTime,
    details,
    transactionStatus,
    paidInAmount,
    withdrawnAmount,
    balanceAmount,
    transactionType,
    otherParty,
    source,
    savedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mpesa_transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<MpesaTransaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('receipt_number')) {
      context.handle(
        _receiptNumberMeta,
        receiptNumber.isAcceptableOrUnknown(
          data['receipt_number']!,
          _receiptNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receiptNumberMeta);
    }
    if (data.containsKey('completion_time')) {
      context.handle(
        _completionTimeMeta,
        completionTime.isAcceptableOrUnknown(
          data['completion_time']!,
          _completionTimeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completionTimeMeta);
    }
    if (data.containsKey('details')) {
      context.handle(
        _detailsMeta,
        details.isAcceptableOrUnknown(data['details']!, _detailsMeta),
      );
    } else if (isInserting) {
      context.missing(_detailsMeta);
    }
    if (data.containsKey('transaction_status')) {
      context.handle(
        _transactionStatusMeta,
        transactionStatus.isAcceptableOrUnknown(
          data['transaction_status']!,
          _transactionStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionStatusMeta);
    }
    if (data.containsKey('paid_in_amount')) {
      context.handle(
        _paidInAmountMeta,
        paidInAmount.isAcceptableOrUnknown(
          data['paid_in_amount']!,
          _paidInAmountMeta,
        ),
      );
    }
    if (data.containsKey('withdrawn_amount')) {
      context.handle(
        _withdrawnAmountMeta,
        withdrawnAmount.isAcceptableOrUnknown(
          data['withdrawn_amount']!,
          _withdrawnAmountMeta,
        ),
      );
    }
    if (data.containsKey('balance_amount')) {
      context.handle(
        _balanceAmountMeta,
        balanceAmount.isAcceptableOrUnknown(
          data['balance_amount']!,
          _balanceAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_balanceAmountMeta);
    }
    if (data.containsKey('transaction_type')) {
      context.handle(
        _transactionTypeMeta,
        transactionType.isAcceptableOrUnknown(
          data['transaction_type']!,
          _transactionTypeMeta,
        ),
      );
    }
    if (data.containsKey('other_party')) {
      context.handle(
        _otherPartyMeta,
        otherParty.isAcceptableOrUnknown(data['other_party']!, _otherPartyMeta),
      );
    }
    if (data.containsKey('saved_at')) {
      context.handle(
        _savedAtMeta,
        savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MpesaTransaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MpesaTransaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      receiptNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_number'],
      )!,
      completionTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completion_time'],
      )!,
      details: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}details'],
      )!,
      transactionStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_status'],
      )!,
      paidInAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}paid_in_amount'],
      ),
      withdrawnAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}withdrawn_amount'],
      ),
      balanceAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance_amount'],
      )!,
      transactionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_type'],
      ),
      otherParty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}other_party'],
      ),
      source: $MpesaTransactionsTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source'],
        )!,
      ),
      savedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}saved_at'],
      )!,
    );
  }

  @override
  $MpesaTransactionsTable createAlias(String alias) {
    return $MpesaTransactionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MpesaTransactionSource, String, String>
  $convertersource = const EnumNameConverter<MpesaTransactionSource>(
    MpesaTransactionSource.values,
  );
}

class MpesaTransaction extends DataClass
    implements Insertable<MpesaTransaction> {
  final int id;
  final String receiptNumber;
  final DateTime completionTime;
  final String details;
  final String transactionStatus;
  final double? paidInAmount;
  final double? withdrawnAmount;
  final double balanceAmount;
  final String? transactionType;
  final String? otherParty;
  final MpesaTransactionSource source;
  final DateTime savedAt;
  const MpesaTransaction({
    required this.id,
    required this.receiptNumber,
    required this.completionTime,
    required this.details,
    required this.transactionStatus,
    this.paidInAmount,
    this.withdrawnAmount,
    required this.balanceAmount,
    this.transactionType,
    this.otherParty,
    required this.source,
    required this.savedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['receipt_number'] = Variable<String>(receiptNumber);
    map['completion_time'] = Variable<DateTime>(completionTime);
    map['details'] = Variable<String>(details);
    map['transaction_status'] = Variable<String>(transactionStatus);
    if (!nullToAbsent || paidInAmount != null) {
      map['paid_in_amount'] = Variable<double>(paidInAmount);
    }
    if (!nullToAbsent || withdrawnAmount != null) {
      map['withdrawn_amount'] = Variable<double>(withdrawnAmount);
    }
    map['balance_amount'] = Variable<double>(balanceAmount);
    if (!nullToAbsent || transactionType != null) {
      map['transaction_type'] = Variable<String>(transactionType);
    }
    if (!nullToAbsent || otherParty != null) {
      map['other_party'] = Variable<String>(otherParty);
    }
    {
      map['source'] = Variable<String>(
        $MpesaTransactionsTable.$convertersource.toSql(source),
      );
    }
    map['saved_at'] = Variable<DateTime>(savedAt);
    return map;
  }

  MpesaTransactionsCompanion toCompanion(bool nullToAbsent) {
    return MpesaTransactionsCompanion(
      id: Value(id),
      receiptNumber: Value(receiptNumber),
      completionTime: Value(completionTime),
      details: Value(details),
      transactionStatus: Value(transactionStatus),
      paidInAmount: paidInAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(paidInAmount),
      withdrawnAmount: withdrawnAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(withdrawnAmount),
      balanceAmount: Value(balanceAmount),
      transactionType: transactionType == null && nullToAbsent
          ? const Value.absent()
          : Value(transactionType),
      otherParty: otherParty == null && nullToAbsent
          ? const Value.absent()
          : Value(otherParty),
      source: Value(source),
      savedAt: Value(savedAt),
    );
  }

  factory MpesaTransaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MpesaTransaction(
      id: serializer.fromJson<int>(json['id']),
      receiptNumber: serializer.fromJson<String>(json['receiptNumber']),
      completionTime: serializer.fromJson<DateTime>(json['completionTime']),
      details: serializer.fromJson<String>(json['details']),
      transactionStatus: serializer.fromJson<String>(json['transactionStatus']),
      paidInAmount: serializer.fromJson<double?>(json['paidInAmount']),
      withdrawnAmount: serializer.fromJson<double?>(json['withdrawnAmount']),
      balanceAmount: serializer.fromJson<double>(json['balanceAmount']),
      transactionType: serializer.fromJson<String?>(json['transactionType']),
      otherParty: serializer.fromJson<String?>(json['otherParty']),
      source: $MpesaTransactionsTable.$convertersource.fromJson(
        serializer.fromJson<String>(json['source']),
      ),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'receiptNumber': serializer.toJson<String>(receiptNumber),
      'completionTime': serializer.toJson<DateTime>(completionTime),
      'details': serializer.toJson<String>(details),
      'transactionStatus': serializer.toJson<String>(transactionStatus),
      'paidInAmount': serializer.toJson<double?>(paidInAmount),
      'withdrawnAmount': serializer.toJson<double?>(withdrawnAmount),
      'balanceAmount': serializer.toJson<double>(balanceAmount),
      'transactionType': serializer.toJson<String?>(transactionType),
      'otherParty': serializer.toJson<String?>(otherParty),
      'source': serializer.toJson<String>(
        $MpesaTransactionsTable.$convertersource.toJson(source),
      ),
      'savedAt': serializer.toJson<DateTime>(savedAt),
    };
  }

  MpesaTransaction copyWith({
    int? id,
    String? receiptNumber,
    DateTime? completionTime,
    String? details,
    String? transactionStatus,
    Value<double?> paidInAmount = const Value.absent(),
    Value<double?> withdrawnAmount = const Value.absent(),
    double? balanceAmount,
    Value<String?> transactionType = const Value.absent(),
    Value<String?> otherParty = const Value.absent(),
    MpesaTransactionSource? source,
    DateTime? savedAt,
  }) => MpesaTransaction(
    id: id ?? this.id,
    receiptNumber: receiptNumber ?? this.receiptNumber,
    completionTime: completionTime ?? this.completionTime,
    details: details ?? this.details,
    transactionStatus: transactionStatus ?? this.transactionStatus,
    paidInAmount: paidInAmount.present ? paidInAmount.value : this.paidInAmount,
    withdrawnAmount: withdrawnAmount.present
        ? withdrawnAmount.value
        : this.withdrawnAmount,
    balanceAmount: balanceAmount ?? this.balanceAmount,
    transactionType: transactionType.present
        ? transactionType.value
        : this.transactionType,
    otherParty: otherParty.present ? otherParty.value : this.otherParty,
    source: source ?? this.source,
    savedAt: savedAt ?? this.savedAt,
  );
  MpesaTransaction copyWithCompanion(MpesaTransactionsCompanion data) {
    return MpesaTransaction(
      id: data.id.present ? data.id.value : this.id,
      receiptNumber: data.receiptNumber.present
          ? data.receiptNumber.value
          : this.receiptNumber,
      completionTime: data.completionTime.present
          ? data.completionTime.value
          : this.completionTime,
      details: data.details.present ? data.details.value : this.details,
      transactionStatus: data.transactionStatus.present
          ? data.transactionStatus.value
          : this.transactionStatus,
      paidInAmount: data.paidInAmount.present
          ? data.paidInAmount.value
          : this.paidInAmount,
      withdrawnAmount: data.withdrawnAmount.present
          ? data.withdrawnAmount.value
          : this.withdrawnAmount,
      balanceAmount: data.balanceAmount.present
          ? data.balanceAmount.value
          : this.balanceAmount,
      transactionType: data.transactionType.present
          ? data.transactionType.value
          : this.transactionType,
      otherParty: data.otherParty.present
          ? data.otherParty.value
          : this.otherParty,
      source: data.source.present ? data.source.value : this.source,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MpesaTransaction(')
          ..write('id: $id, ')
          ..write('receiptNumber: $receiptNumber, ')
          ..write('completionTime: $completionTime, ')
          ..write('details: $details, ')
          ..write('transactionStatus: $transactionStatus, ')
          ..write('paidInAmount: $paidInAmount, ')
          ..write('withdrawnAmount: $withdrawnAmount, ')
          ..write('balanceAmount: $balanceAmount, ')
          ..write('transactionType: $transactionType, ')
          ..write('otherParty: $otherParty, ')
          ..write('source: $source, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    receiptNumber,
    completionTime,
    details,
    transactionStatus,
    paidInAmount,
    withdrawnAmount,
    balanceAmount,
    transactionType,
    otherParty,
    source,
    savedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MpesaTransaction &&
          other.id == this.id &&
          other.receiptNumber == this.receiptNumber &&
          other.completionTime == this.completionTime &&
          other.details == this.details &&
          other.transactionStatus == this.transactionStatus &&
          other.paidInAmount == this.paidInAmount &&
          other.withdrawnAmount == this.withdrawnAmount &&
          other.balanceAmount == this.balanceAmount &&
          other.transactionType == this.transactionType &&
          other.otherParty == this.otherParty &&
          other.source == this.source &&
          other.savedAt == this.savedAt);
}

class MpesaTransactionsCompanion extends UpdateCompanion<MpesaTransaction> {
  final Value<int> id;
  final Value<String> receiptNumber;
  final Value<DateTime> completionTime;
  final Value<String> details;
  final Value<String> transactionStatus;
  final Value<double?> paidInAmount;
  final Value<double?> withdrawnAmount;
  final Value<double> balanceAmount;
  final Value<String?> transactionType;
  final Value<String?> otherParty;
  final Value<MpesaTransactionSource> source;
  final Value<DateTime> savedAt;
  const MpesaTransactionsCompanion({
    this.id = const Value.absent(),
    this.receiptNumber = const Value.absent(),
    this.completionTime = const Value.absent(),
    this.details = const Value.absent(),
    this.transactionStatus = const Value.absent(),
    this.paidInAmount = const Value.absent(),
    this.withdrawnAmount = const Value.absent(),
    this.balanceAmount = const Value.absent(),
    this.transactionType = const Value.absent(),
    this.otherParty = const Value.absent(),
    this.source = const Value.absent(),
    this.savedAt = const Value.absent(),
  });
  MpesaTransactionsCompanion.insert({
    this.id = const Value.absent(),
    required String receiptNumber,
    required DateTime completionTime,
    required String details,
    required String transactionStatus,
    this.paidInAmount = const Value.absent(),
    this.withdrawnAmount = const Value.absent(),
    required double balanceAmount,
    this.transactionType = const Value.absent(),
    this.otherParty = const Value.absent(),
    required MpesaTransactionSource source,
    this.savedAt = const Value.absent(),
  }) : receiptNumber = Value(receiptNumber),
       completionTime = Value(completionTime),
       details = Value(details),
       transactionStatus = Value(transactionStatus),
       balanceAmount = Value(balanceAmount),
       source = Value(source);
  static Insertable<MpesaTransaction> custom({
    Expression<int>? id,
    Expression<String>? receiptNumber,
    Expression<DateTime>? completionTime,
    Expression<String>? details,
    Expression<String>? transactionStatus,
    Expression<double>? paidInAmount,
    Expression<double>? withdrawnAmount,
    Expression<double>? balanceAmount,
    Expression<String>? transactionType,
    Expression<String>? otherParty,
    Expression<String>? source,
    Expression<DateTime>? savedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (receiptNumber != null) 'receipt_number': receiptNumber,
      if (completionTime != null) 'completion_time': completionTime,
      if (details != null) 'details': details,
      if (transactionStatus != null) 'transaction_status': transactionStatus,
      if (paidInAmount != null) 'paid_in_amount': paidInAmount,
      if (withdrawnAmount != null) 'withdrawn_amount': withdrawnAmount,
      if (balanceAmount != null) 'balance_amount': balanceAmount,
      if (transactionType != null) 'transaction_type': transactionType,
      if (otherParty != null) 'other_party': otherParty,
      if (source != null) 'source': source,
      if (savedAt != null) 'saved_at': savedAt,
    });
  }

  MpesaTransactionsCompanion copyWith({
    Value<int>? id,
    Value<String>? receiptNumber,
    Value<DateTime>? completionTime,
    Value<String>? details,
    Value<String>? transactionStatus,
    Value<double?>? paidInAmount,
    Value<double?>? withdrawnAmount,
    Value<double>? balanceAmount,
    Value<String?>? transactionType,
    Value<String?>? otherParty,
    Value<MpesaTransactionSource>? source,
    Value<DateTime>? savedAt,
  }) {
    return MpesaTransactionsCompanion(
      id: id ?? this.id,
      receiptNumber: receiptNumber ?? this.receiptNumber,
      completionTime: completionTime ?? this.completionTime,
      details: details ?? this.details,
      transactionStatus: transactionStatus ?? this.transactionStatus,
      paidInAmount: paidInAmount ?? this.paidInAmount,
      withdrawnAmount: withdrawnAmount ?? this.withdrawnAmount,
      balanceAmount: balanceAmount ?? this.balanceAmount,
      transactionType: transactionType ?? this.transactionType,
      otherParty: otherParty ?? this.otherParty,
      source: source ?? this.source,
      savedAt: savedAt ?? this.savedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (receiptNumber.present) {
      map['receipt_number'] = Variable<String>(receiptNumber.value);
    }
    if (completionTime.present) {
      map['completion_time'] = Variable<DateTime>(completionTime.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (transactionStatus.present) {
      map['transaction_status'] = Variable<String>(transactionStatus.value);
    }
    if (paidInAmount.present) {
      map['paid_in_amount'] = Variable<double>(paidInAmount.value);
    }
    if (withdrawnAmount.present) {
      map['withdrawn_amount'] = Variable<double>(withdrawnAmount.value);
    }
    if (balanceAmount.present) {
      map['balance_amount'] = Variable<double>(balanceAmount.value);
    }
    if (transactionType.present) {
      map['transaction_type'] = Variable<String>(transactionType.value);
    }
    if (otherParty.present) {
      map['other_party'] = Variable<String>(otherParty.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(
        $MpesaTransactionsTable.$convertersource.toSql(source.value),
      );
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MpesaTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('receiptNumber: $receiptNumber, ')
          ..write('completionTime: $completionTime, ')
          ..write('details: $details, ')
          ..write('transactionStatus: $transactionStatus, ')
          ..write('paidInAmount: $paidInAmount, ')
          ..write('withdrawnAmount: $withdrawnAmount, ')
          ..write('balanceAmount: $balanceAmount, ')
          ..write('transactionType: $transactionType, ')
          ..write('otherParty: $otherParty, ')
          ..write('source: $source, ')
          ..write('savedAt: $savedAt')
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
  late final $AccountingPeriodsTable accountingPeriods =
      $AccountingPeriodsTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  late final $ContactsTable contacts = $ContactsTable(this);
  late final $StatementImportBatchesTable statementImportBatches =
      $StatementImportBatchesTable(this);
  late final $ImportedMpesaTransactionTable importedMpesaTransaction =
      $ImportedMpesaTransactionTable(this);
  late final $JournalEntriesTable journalEntries = $JournalEntriesTable(this);
  late final $JournalEntryLinesTable journalEntryLines =
      $JournalEntryLinesTable(this);
  late final $MpesaTransactionsTable mpesaTransactions =
      $MpesaTransactionsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    accountTypes,
    accountSubtypes,
    accounts,
    accountingPeriods,
    auditLogs,
    contacts,
    statementImportBatches,
    importedMpesaTransaction,
    journalEntries,
    journalEntryLines,
    mpesaTransactions,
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

  static MultiTypedResultKey<$JournalEntryLinesTable, List<JournalEntryLine>>
  _journalEntryLinesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.journalEntryLines,
        aliasName: 'accounts__id__journal_entry_lines__account_id',
      );

  $$JournalEntryLinesTableProcessedTableManager get journalEntryLinesRefs {
    final manager = $$JournalEntryLinesTableTableManager(
      $_db,
      $_db.journalEntryLines,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _journalEntryLinesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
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

  Expression<bool> journalEntryLinesRefs(
    Expression<bool> Function($$JournalEntryLinesTableFilterComposer f) f,
  ) {
    final $$JournalEntryLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalEntryLines,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntryLinesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntryLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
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

  Expression<T> journalEntryLinesRefs<T extends Object>(
    Expression<T> Function($$JournalEntryLinesTableAnnotationComposer a) f,
  ) {
    final $$JournalEntryLinesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.journalEntryLines,
          getReferencedColumn: (t) => t.accountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$JournalEntryLinesTableAnnotationComposer(
                $db: $db,
                $table: $db.journalEntryLines,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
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
          PrefetchHooks Function({
            bool accountSubTypeId,
            bool journalEntryLinesRefs,
          })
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
          prefetchHooksCallback:
              ({accountSubTypeId = false, journalEntryLinesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (journalEntryLinesRefs) db.journalEntryLines,
                  ],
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
                    return [
                      if (journalEntryLinesRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          JournalEntryLine
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._journalEntryLinesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).journalEntryLinesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.accountId == item.id,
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
      PrefetchHooks Function({
        bool accountSubTypeId,
        bool journalEntryLinesRefs,
      })
    >;
typedef $$AccountingPeriodsTableCreateCompanionBuilder =
    AccountingPeriodsCompanion Function({
      Value<int> id,
      required String name,
      required String code,
      required DateTime startDate,
      required DateTime endDate,
      Value<AccountingPeriodStatus> status,
      required bool isOpeningPeriod,
      Value<DateTime> createdAt,
      Value<DateTime?> lockedAt,
    });
typedef $$AccountingPeriodsTableUpdateCompanionBuilder =
    AccountingPeriodsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> code,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<AccountingPeriodStatus> status,
      Value<bool> isOpeningPeriod,
      Value<DateTime> createdAt,
      Value<DateTime?> lockedAt,
    });

class $$AccountingPeriodsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountingPeriodsTable> {
  $$AccountingPeriodsTableFilterComposer({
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

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    AccountingPeriodStatus,
    AccountingPeriodStatus,
    String
  >
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get isOpeningPeriod => $composableBuilder(
    column: $table.isOpeningPeriod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lockedAt => $composableBuilder(
    column: $table.lockedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AccountingPeriodsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountingPeriodsTable> {
  $$AccountingPeriodsTableOrderingComposer({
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

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOpeningPeriod => $composableBuilder(
    column: $table.isOpeningPeriod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lockedAt => $composableBuilder(
    column: $table.lockedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AccountingPeriodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountingPeriodsTable> {
  $$AccountingPeriodsTableAnnotationComposer({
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

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AccountingPeriodStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isOpeningPeriod => $composableBuilder(
    column: $table.isOpeningPeriod,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lockedAt =>
      $composableBuilder(column: $table.lockedAt, builder: (column) => column);
}

class $$AccountingPeriodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountingPeriodsTable,
          AccountingPeriod,
          $$AccountingPeriodsTableFilterComposer,
          $$AccountingPeriodsTableOrderingComposer,
          $$AccountingPeriodsTableAnnotationComposer,
          $$AccountingPeriodsTableCreateCompanionBuilder,
          $$AccountingPeriodsTableUpdateCompanionBuilder,
          (
            AccountingPeriod,
            BaseReferences<
              _$AppDatabase,
              $AccountingPeriodsTable,
              AccountingPeriod
            >,
          ),
          AccountingPeriod,
          PrefetchHooks Function()
        > {
  $$AccountingPeriodsTableTableManager(
    _$AppDatabase db,
    $AccountingPeriodsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountingPeriodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountingPeriodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountingPeriodsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<AccountingPeriodStatus> status = const Value.absent(),
                Value<bool> isOpeningPeriod = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> lockedAt = const Value.absent(),
              }) => AccountingPeriodsCompanion(
                id: id,
                name: name,
                code: code,
                startDate: startDate,
                endDate: endDate,
                status: status,
                isOpeningPeriod: isOpeningPeriod,
                createdAt: createdAt,
                lockedAt: lockedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String code,
                required DateTime startDate,
                required DateTime endDate,
                Value<AccountingPeriodStatus> status = const Value.absent(),
                required bool isOpeningPeriod,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> lockedAt = const Value.absent(),
              }) => AccountingPeriodsCompanion.insert(
                id: id,
                name: name,
                code: code,
                startDate: startDate,
                endDate: endDate,
                status: status,
                isOpeningPeriod: isOpeningPeriod,
                createdAt: createdAt,
                lockedAt: lockedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountingPeriodsTable, AccountingPeriod>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AccountingPeriodsTable,
                    AccountingPeriod
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AccountingPeriodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountingPeriodsTable,
      AccountingPeriod,
      $$AccountingPeriodsTableFilterComposer,
      $$AccountingPeriodsTableOrderingComposer,
      $$AccountingPeriodsTableAnnotationComposer,
      $$AccountingPeriodsTableCreateCompanionBuilder,
      $$AccountingPeriodsTableUpdateCompanionBuilder,
      (
        AccountingPeriod,
        BaseReferences<
          _$AppDatabase,
          $AccountingPeriodsTable,
          AccountingPeriod
        >,
      ),
      AccountingPeriod,
      PrefetchHooks Function()
    >;
typedef $$AuditLogsTableCreateCompanionBuilder =
    AuditLogsCompanion Function({
      Value<int> id,
      required String entityType,
      required int entityId,
      required Action action,
      Value<String?> oldValue,
      Value<String?> newValue,
      Value<DateTime> performedAt,
    });
typedef $$AuditLogsTableUpdateCompanionBuilder =
    AuditLogsCompanion Function({
      Value<int> id,
      Value<String> entityType,
      Value<int> entityId,
      Value<Action> action,
      Value<String?> oldValue,
      Value<String?> newValue,
      Value<DateTime> performedAt,
    });

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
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

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Action, Action, String> get action =>
      $composableBuilder(
        column: $table.action,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get oldValue => $composableBuilder(
    column: $table.oldValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newValue => $composableBuilder(
    column: $table.newValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get performedAt => $composableBuilder(
    column: $table.performedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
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

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oldValue => $composableBuilder(
    column: $table.oldValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newValue => $composableBuilder(
    column: $table.newValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get performedAt => $composableBuilder(
    column: $table.performedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Action, String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get oldValue =>
      $composableBuilder(column: $table.oldValue, builder: (column) => column);

  GeneratedColumn<String> get newValue =>
      $composableBuilder(column: $table.newValue, builder: (column) => column);

  GeneratedColumn<DateTime> get performedAt => $composableBuilder(
    column: $table.performedAt,
    builder: (column) => column,
  );
}

class $$AuditLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditLogsTable,
          AuditLog,
          $$AuditLogsTableFilterComposer,
          $$AuditLogsTableOrderingComposer,
          $$AuditLogsTableAnnotationComposer,
          $$AuditLogsTableCreateCompanionBuilder,
          $$AuditLogsTableUpdateCompanionBuilder,
          (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
          AuditLog,
          PrefetchHooks Function()
        > {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<int> entityId = const Value.absent(),
                Value<Action> action = const Value.absent(),
                Value<String?> oldValue = const Value.absent(),
                Value<String?> newValue = const Value.absent(),
                Value<DateTime> performedAt = const Value.absent(),
              }) => AuditLogsCompanion(
                id: id,
                entityType: entityType,
                entityId: entityId,
                action: action,
                oldValue: oldValue,
                newValue: newValue,
                performedAt: performedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String entityType,
                required int entityId,
                required Action action,
                Value<String?> oldValue = const Value.absent(),
                Value<String?> newValue = const Value.absent(),
                Value<DateTime> performedAt = const Value.absent(),
              }) => AuditLogsCompanion.insert(
                id: id,
                entityType: entityType,
                entityId: entityId,
                action: action,
                oldValue: oldValue,
                newValue: newValue,
                performedAt: performedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AuditLogsTable, AuditLog>(table),
                  BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditLogsTable,
      AuditLog,
      $$AuditLogsTableFilterComposer,
      $$AuditLogsTableOrderingComposer,
      $$AuditLogsTableAnnotationComposer,
      $$AuditLogsTableCreateCompanionBuilder,
      $$AuditLogsTableUpdateCompanionBuilder,
      (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
      AuditLog,
      PrefetchHooks Function()
    >;
typedef $$ContactsTableCreateCompanionBuilder =
    ContactsCompanion Function({
      Value<int> id,
      required String name,
      required ContactType contactType,
      Value<String?> phoneNumber,
      Value<String?> email,
      Value<String?> address,
      Value<String?> taxPin,
      Value<bool> isActive,
      Value<DateTime> createdAt,
    });
typedef $$ContactsTableUpdateCompanionBuilder =
    ContactsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<ContactType> contactType,
      Value<String?> phoneNumber,
      Value<String?> email,
      Value<String?> address,
      Value<String?> taxPin,
      Value<bool> isActive,
      Value<DateTime> createdAt,
    });

final class $$ContactsTableReferences
    extends BaseReferences<_$AppDatabase, $ContactsTable, Contact> {
  $$ContactsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$JournalEntryLinesTable, List<JournalEntryLine>>
  _journalEntryLinesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.journalEntryLines,
        aliasName: 'contacts__id__journal_entry_lines__contact_id',
      );

  $$JournalEntryLinesTableProcessedTableManager get journalEntryLinesRefs {
    final manager = $$JournalEntryLinesTableTableManager(
      $_db,
      $_db.journalEntryLines,
    ).filter((f) => f.contactId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _journalEntryLinesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ContactsTableFilterComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<ContactType, ContactType, String>
  get contactType => $composableBuilder(
    column: $table.contactType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taxPin => $composableBuilder(
    column: $table.taxPin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> journalEntryLinesRefs(
    Expression<bool> Function($$JournalEntryLinesTableFilterComposer f) f,
  ) {
    final $$JournalEntryLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalEntryLines,
      getReferencedColumn: (t) => t.contactId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntryLinesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntryLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ContactsTableOrderingComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableOrderingComposer({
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

  ColumnOrderings<String> get contactType => $composableBuilder(
    column: $table.contactType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taxPin => $composableBuilder(
    column: $table.taxPin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContactsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableAnnotationComposer({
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

  GeneratedColumnWithTypeConverter<ContactType, String> get contactType =>
      $composableBuilder(
        column: $table.contactType,
        builder: (column) => column,
      );

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get taxPin =>
      $composableBuilder(column: $table.taxPin, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> journalEntryLinesRefs<T extends Object>(
    Expression<T> Function($$JournalEntryLinesTableAnnotationComposer a) f,
  ) {
    final $$JournalEntryLinesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.journalEntryLines,
          getReferencedColumn: (t) => t.contactId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$JournalEntryLinesTableAnnotationComposer(
                $db: $db,
                $table: $db.journalEntryLines,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ContactsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContactsTable,
          Contact,
          $$ContactsTableFilterComposer,
          $$ContactsTableOrderingComposer,
          $$ContactsTableAnnotationComposer,
          $$ContactsTableCreateCompanionBuilder,
          $$ContactsTableUpdateCompanionBuilder,
          (Contact, $$ContactsTableReferences),
          Contact,
          PrefetchHooks Function({bool journalEntryLinesRefs})
        > {
  $$ContactsTableTableManager(_$AppDatabase db, $ContactsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContactsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContactsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContactsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<ContactType> contactType = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> taxPin = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ContactsCompanion(
                id: id,
                name: name,
                contactType: contactType,
                phoneNumber: phoneNumber,
                email: email,
                address: address,
                taxPin: taxPin,
                isActive: isActive,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required ContactType contactType,
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> taxPin = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ContactsCompanion.insert(
                id: id,
                name: name,
                contactType: contactType,
                phoneNumber: phoneNumber,
                email: email,
                address: address,
                taxPin: taxPin,
                isActive: isActive,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContactsTable, Contact>(table),
                  $$ContactsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({journalEntryLinesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (journalEntryLinesRefs) db.journalEntryLines,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (journalEntryLinesRefs)
                    await $_getPrefetchedData<
                      Contact,
                      $ContactsTable,
                      JournalEntryLine
                    >(
                      currentTable: table,
                      referencedTable: $$ContactsTableReferences
                          ._journalEntryLinesRefsTable(db),
                      managerFromTypedResult: (p0) => $$ContactsTableReferences(
                        db,
                        table,
                        p0,
                      ).journalEntryLinesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.contactId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ContactsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContactsTable,
      Contact,
      $$ContactsTableFilterComposer,
      $$ContactsTableOrderingComposer,
      $$ContactsTableAnnotationComposer,
      $$ContactsTableCreateCompanionBuilder,
      $$ContactsTableUpdateCompanionBuilder,
      (Contact, $$ContactsTableReferences),
      Contact,
      PrefetchHooks Function({bool journalEntryLinesRefs})
    >;
typedef $$StatementImportBatchesTableCreateCompanionBuilder =
    StatementImportBatchesCompanion Function({
      Value<int> id,
      required String fileName,
      required String fileHash,
      required StatementType statementType,
      Value<int?> accountId,
      required DateTime startDate,
      required DateTime endDate,
      required int totalTransactions,
      required ExtractionStatus status,
      Value<DateTime> importedAt,
    });
typedef $$StatementImportBatchesTableUpdateCompanionBuilder =
    StatementImportBatchesCompanion Function({
      Value<int> id,
      Value<String> fileName,
      Value<String> fileHash,
      Value<StatementType> statementType,
      Value<int?> accountId,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<int> totalTransactions,
      Value<ExtractionStatus> status,
      Value<DateTime> importedAt,
    });

final class $$StatementImportBatchesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $StatementImportBatchesTable,
          StatementImportBatche
        > {
  $$StatementImportBatchesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $ImportedMpesaTransactionTable,
    List<ImportedMpesaTransactionData>
  >
  _importedMpesaTransactionRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.importedMpesaTransaction,
    aliasName:
        'statement_import_batches__id__imported_mpesa_transaction__batch_id',
  );

  $$ImportedMpesaTransactionTableProcessedTableManager
  get importedMpesaTransactionRefs {
    final manager = $$ImportedMpesaTransactionTableTableManager(
      $_db,
      $_db.importedMpesaTransaction,
    ).filter((f) => f.batchId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _importedMpesaTransactionRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StatementImportBatchesTableFilterComposer
    extends Composer<_$AppDatabase, $StatementImportBatchesTable> {
  $$StatementImportBatchesTableFilterComposer({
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

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileHash => $composableBuilder(
    column: $table.fileHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<StatementType, StatementType, String>
  get statementType => $composableBuilder(
    column: $table.statementType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalTransactions => $composableBuilder(
    column: $table.totalTransactions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ExtractionStatus, ExtractionStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> importedMpesaTransactionRefs(
    Expression<bool> Function($$ImportedMpesaTransactionTableFilterComposer f)
    f,
  ) {
    final $$ImportedMpesaTransactionTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.importedMpesaTransaction,
          getReferencedColumn: (t) => t.batchId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ImportedMpesaTransactionTableFilterComposer(
                $db: $db,
                $table: $db.importedMpesaTransaction,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$StatementImportBatchesTableOrderingComposer
    extends Composer<_$AppDatabase, $StatementImportBatchesTable> {
  $$StatementImportBatchesTableOrderingComposer({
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

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileHash => $composableBuilder(
    column: $table.fileHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statementType => $composableBuilder(
    column: $table.statementType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalTransactions => $composableBuilder(
    column: $table.totalTransactions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StatementImportBatchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $StatementImportBatchesTable> {
  $$StatementImportBatchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get fileHash =>
      $composableBuilder(column: $table.fileHash, builder: (column) => column);

  GeneratedColumnWithTypeConverter<StatementType, String> get statementType =>
      $composableBuilder(
        column: $table.statementType,
        builder: (column) => column,
      );

  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<int> get totalTransactions => $composableBuilder(
    column: $table.totalTransactions,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<ExtractionStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => column,
  );

  Expression<T> importedMpesaTransactionRefs<T extends Object>(
    Expression<T> Function($$ImportedMpesaTransactionTableAnnotationComposer a)
    f,
  ) {
    final $$ImportedMpesaTransactionTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.importedMpesaTransaction,
          getReferencedColumn: (t) => t.batchId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ImportedMpesaTransactionTableAnnotationComposer(
                $db: $db,
                $table: $db.importedMpesaTransaction,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$StatementImportBatchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StatementImportBatchesTable,
          StatementImportBatche,
          $$StatementImportBatchesTableFilterComposer,
          $$StatementImportBatchesTableOrderingComposer,
          $$StatementImportBatchesTableAnnotationComposer,
          $$StatementImportBatchesTableCreateCompanionBuilder,
          $$StatementImportBatchesTableUpdateCompanionBuilder,
          (StatementImportBatche, $$StatementImportBatchesTableReferences),
          StatementImportBatche,
          PrefetchHooks Function({bool importedMpesaTransactionRefs})
        > {
  $$StatementImportBatchesTableTableManager(
    _$AppDatabase db,
    $StatementImportBatchesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StatementImportBatchesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$StatementImportBatchesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$StatementImportBatchesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> fileHash = const Value.absent(),
                Value<StatementType> statementType = const Value.absent(),
                Value<int?> accountId = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<int> totalTransactions = const Value.absent(),
                Value<ExtractionStatus> status = const Value.absent(),
                Value<DateTime> importedAt = const Value.absent(),
              }) => StatementImportBatchesCompanion(
                id: id,
                fileName: fileName,
                fileHash: fileHash,
                statementType: statementType,
                accountId: accountId,
                startDate: startDate,
                endDate: endDate,
                totalTransactions: totalTransactions,
                status: status,
                importedAt: importedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String fileName,
                required String fileHash,
                required StatementType statementType,
                Value<int?> accountId = const Value.absent(),
                required DateTime startDate,
                required DateTime endDate,
                required int totalTransactions,
                required ExtractionStatus status,
                Value<DateTime> importedAt = const Value.absent(),
              }) => StatementImportBatchesCompanion.insert(
                id: id,
                fileName: fileName,
                fileHash: fileHash,
                statementType: statementType,
                accountId: accountId,
                startDate: startDate,
                endDate: endDate,
                totalTransactions: totalTransactions,
                status: status,
                importedAt: importedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $StatementImportBatchesTable,
                    StatementImportBatche
                  >(table),
                  $$StatementImportBatchesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({importedMpesaTransactionRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (importedMpesaTransactionRefs) db.importedMpesaTransaction,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (importedMpesaTransactionRefs)
                    await $_getPrefetchedData<
                      StatementImportBatche,
                      $StatementImportBatchesTable,
                      ImportedMpesaTransactionData
                    >(
                      currentTable: table,
                      referencedTable: $$StatementImportBatchesTableReferences
                          ._importedMpesaTransactionRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$StatementImportBatchesTableReferences(
                            db,
                            table,
                            p0,
                          ).importedMpesaTransactionRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.batchId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$StatementImportBatchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StatementImportBatchesTable,
      StatementImportBatche,
      $$StatementImportBatchesTableFilterComposer,
      $$StatementImportBatchesTableOrderingComposer,
      $$StatementImportBatchesTableAnnotationComposer,
      $$StatementImportBatchesTableCreateCompanionBuilder,
      $$StatementImportBatchesTableUpdateCompanionBuilder,
      (StatementImportBatche, $$StatementImportBatchesTableReferences),
      StatementImportBatche,
      PrefetchHooks Function({bool importedMpesaTransactionRefs})
    >;
typedef $$ImportedMpesaTransactionTableCreateCompanionBuilder =
    ImportedMpesaTransactionCompanion Function({
      Value<int> id,
      required int batchId,
      required String receiptNumber,
      required DateTime transactionDate,
      Value<String?> description,
      Value<String?> counterParty,
      Value<int?> paidInAmount,
      Value<int?> withdrawnAmount,
      Value<int?> balanceAmount,
      Value<Status> status,
      Value<int?> journalEntryId,
      Value<DateTime> createdAt,
    });
typedef $$ImportedMpesaTransactionTableUpdateCompanionBuilder =
    ImportedMpesaTransactionCompanion Function({
      Value<int> id,
      Value<int> batchId,
      Value<String> receiptNumber,
      Value<DateTime> transactionDate,
      Value<String?> description,
      Value<String?> counterParty,
      Value<int?> paidInAmount,
      Value<int?> withdrawnAmount,
      Value<int?> balanceAmount,
      Value<Status> status,
      Value<int?> journalEntryId,
      Value<DateTime> createdAt,
    });

final class $$ImportedMpesaTransactionTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ImportedMpesaTransactionTable,
          ImportedMpesaTransactionData
        > {
  $$ImportedMpesaTransactionTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StatementImportBatchesTable _batchIdTable(_$AppDatabase db) =>
      db.statementImportBatches.createAlias(
        'imported_mpesa_transaction__batch_id__statement_import_batches__id',
      );

  $$StatementImportBatchesTableProcessedTableManager get batchId {
    final $_column = $_itemColumn<int>('batch_id')!;

    final manager = $$StatementImportBatchesTableTableManager(
      $_db,
      $_db.statementImportBatches,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_batchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ImportedMpesaTransactionTableFilterComposer
    extends Composer<_$AppDatabase, $ImportedMpesaTransactionTable> {
  $$ImportedMpesaTransactionTableFilterComposer({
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

  ColumnFilters<String> get receiptNumber => $composableBuilder(
    column: $table.receiptNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get counterParty => $composableBuilder(
    column: $table.counterParty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paidInAmount => $composableBuilder(
    column: $table.paidInAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get withdrawnAmount => $composableBuilder(
    column: $table.withdrawnAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get balanceAmount => $composableBuilder(
    column: $table.balanceAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Status, Status, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get journalEntryId => $composableBuilder(
    column: $table.journalEntryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$StatementImportBatchesTableFilterComposer get batchId {
    final $$StatementImportBatchesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.batchId,
          referencedTable: $db.statementImportBatches,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StatementImportBatchesTableFilterComposer(
                $db: $db,
                $table: $db.statementImportBatches,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ImportedMpesaTransactionTableOrderingComposer
    extends Composer<_$AppDatabase, $ImportedMpesaTransactionTable> {
  $$ImportedMpesaTransactionTableOrderingComposer({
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

  ColumnOrderings<String> get receiptNumber => $composableBuilder(
    column: $table.receiptNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get counterParty => $composableBuilder(
    column: $table.counterParty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paidInAmount => $composableBuilder(
    column: $table.paidInAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get withdrawnAmount => $composableBuilder(
    column: $table.withdrawnAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get balanceAmount => $composableBuilder(
    column: $table.balanceAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get journalEntryId => $composableBuilder(
    column: $table.journalEntryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$StatementImportBatchesTableOrderingComposer get batchId {
    final $$StatementImportBatchesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.batchId,
          referencedTable: $db.statementImportBatches,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StatementImportBatchesTableOrderingComposer(
                $db: $db,
                $table: $db.statementImportBatches,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ImportedMpesaTransactionTableAnnotationComposer
    extends Composer<_$AppDatabase, $ImportedMpesaTransactionTable> {
  $$ImportedMpesaTransactionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get receiptNumber => $composableBuilder(
    column: $table.receiptNumber,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get counterParty => $composableBuilder(
    column: $table.counterParty,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paidInAmount => $composableBuilder(
    column: $table.paidInAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get withdrawnAmount => $composableBuilder(
    column: $table.withdrawnAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get balanceAmount => $composableBuilder(
    column: $table.balanceAmount,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Status, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get journalEntryId => $composableBuilder(
    column: $table.journalEntryId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$StatementImportBatchesTableAnnotationComposer get batchId {
    final $$StatementImportBatchesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.batchId,
          referencedTable: $db.statementImportBatches,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StatementImportBatchesTableAnnotationComposer(
                $db: $db,
                $table: $db.statementImportBatches,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ImportedMpesaTransactionTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ImportedMpesaTransactionTable,
          ImportedMpesaTransactionData,
          $$ImportedMpesaTransactionTableFilterComposer,
          $$ImportedMpesaTransactionTableOrderingComposer,
          $$ImportedMpesaTransactionTableAnnotationComposer,
          $$ImportedMpesaTransactionTableCreateCompanionBuilder,
          $$ImportedMpesaTransactionTableUpdateCompanionBuilder,
          (
            ImportedMpesaTransactionData,
            $$ImportedMpesaTransactionTableReferences,
          ),
          ImportedMpesaTransactionData,
          PrefetchHooks Function({bool batchId})
        > {
  $$ImportedMpesaTransactionTableTableManager(
    _$AppDatabase db,
    $ImportedMpesaTransactionTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ImportedMpesaTransactionTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ImportedMpesaTransactionTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ImportedMpesaTransactionTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> batchId = const Value.absent(),
                Value<String> receiptNumber = const Value.absent(),
                Value<DateTime> transactionDate = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> counterParty = const Value.absent(),
                Value<int?> paidInAmount = const Value.absent(),
                Value<int?> withdrawnAmount = const Value.absent(),
                Value<int?> balanceAmount = const Value.absent(),
                Value<Status> status = const Value.absent(),
                Value<int?> journalEntryId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ImportedMpesaTransactionCompanion(
                id: id,
                batchId: batchId,
                receiptNumber: receiptNumber,
                transactionDate: transactionDate,
                description: description,
                counterParty: counterParty,
                paidInAmount: paidInAmount,
                withdrawnAmount: withdrawnAmount,
                balanceAmount: balanceAmount,
                status: status,
                journalEntryId: journalEntryId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int batchId,
                required String receiptNumber,
                required DateTime transactionDate,
                Value<String?> description = const Value.absent(),
                Value<String?> counterParty = const Value.absent(),
                Value<int?> paidInAmount = const Value.absent(),
                Value<int?> withdrawnAmount = const Value.absent(),
                Value<int?> balanceAmount = const Value.absent(),
                Value<Status> status = const Value.absent(),
                Value<int?> journalEntryId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ImportedMpesaTransactionCompanion.insert(
                id: id,
                batchId: batchId,
                receiptNumber: receiptNumber,
                transactionDate: transactionDate,
                description: description,
                counterParty: counterParty,
                paidInAmount: paidInAmount,
                withdrawnAmount: withdrawnAmount,
                balanceAmount: balanceAmount,
                status: status,
                journalEntryId: journalEntryId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ImportedMpesaTransactionTable,
                    ImportedMpesaTransactionData
                  >(table),
                  $$ImportedMpesaTransactionTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({batchId = false}) {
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
                    if (batchId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.batchId,
                                referencedTable:
                                    $$ImportedMpesaTransactionTableReferences
                                        ._batchIdTable(db),
                                referencedColumn:
                                    $$ImportedMpesaTransactionTableReferences
                                        ._batchIdTable(db)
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

typedef $$ImportedMpesaTransactionTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ImportedMpesaTransactionTable,
      ImportedMpesaTransactionData,
      $$ImportedMpesaTransactionTableFilterComposer,
      $$ImportedMpesaTransactionTableOrderingComposer,
      $$ImportedMpesaTransactionTableAnnotationComposer,
      $$ImportedMpesaTransactionTableCreateCompanionBuilder,
      $$ImportedMpesaTransactionTableUpdateCompanionBuilder,
      (ImportedMpesaTransactionData, $$ImportedMpesaTransactionTableReferences),
      ImportedMpesaTransactionData,
      PrefetchHooks Function({bool batchId})
    >;
typedef $$JournalEntriesTableCreateCompanionBuilder =
    JournalEntriesCompanion Function({
      Value<int> id,
      required String entryNumber,
      required DateTime transactionDate,
      required String description,
      Value<String?> reference,
      Value<JournalEntryStatus> status,
      Value<JournalEntrySouce> source,
      Value<int> debitAmount,
      Value<int> creditAmount,
      Value<DateTime?> postedAt,
      Value<int?> reversesEntryId,
      Value<String?> reversalReason,
      Value<bool> isReversed,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$JournalEntriesTableUpdateCompanionBuilder =
    JournalEntriesCompanion Function({
      Value<int> id,
      Value<String> entryNumber,
      Value<DateTime> transactionDate,
      Value<String> description,
      Value<String?> reference,
      Value<JournalEntryStatus> status,
      Value<JournalEntrySouce> source,
      Value<int> debitAmount,
      Value<int> creditAmount,
      Value<DateTime?> postedAt,
      Value<int?> reversesEntryId,
      Value<String?> reversalReason,
      Value<bool> isReversed,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$JournalEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $JournalEntriesTable, JournalEntry> {
  $$JournalEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$JournalEntryLinesTable, List<JournalEntryLine>>
  _journalEntryLinesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.journalEntryLines,
        aliasName: 'journal_entries__id__journal_entry_lines__journal_entry_id',
      );

  $$JournalEntryLinesTableProcessedTableManager get journalEntryLinesRefs {
    final manager = $$JournalEntryLinesTableTableManager(
      $_db,
      $_db.journalEntryLines,
    ).filter((f) => f.journalEntryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _journalEntryLinesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$JournalEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableFilterComposer({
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

  ColumnFilters<String> get entryNumber => $composableBuilder(
    column: $table.entryNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<JournalEntryStatus, JournalEntryStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<JournalEntrySouce, JournalEntrySouce, String>
  get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get debitAmount => $composableBuilder(
    column: $table.debitAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get postedAt => $composableBuilder(
    column: $table.postedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reversesEntryId => $composableBuilder(
    column: $table.reversesEntryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reversalReason => $composableBuilder(
    column: $table.reversalReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReversed => $composableBuilder(
    column: $table.isReversed,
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

  Expression<bool> journalEntryLinesRefs(
    Expression<bool> Function($$JournalEntryLinesTableFilterComposer f) f,
  ) {
    final $$JournalEntryLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalEntryLines,
      getReferencedColumn: (t) => t.journalEntryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntryLinesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntryLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$JournalEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get entryNumber => $composableBuilder(
    column: $table.entryNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get debitAmount => $composableBuilder(
    column: $table.debitAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get postedAt => $composableBuilder(
    column: $table.postedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reversesEntryId => $composableBuilder(
    column: $table.reversesEntryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reversalReason => $composableBuilder(
    column: $table.reversalReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReversed => $composableBuilder(
    column: $table.isReversed,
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

class $$JournalEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entryNumber => $composableBuilder(
    column: $table.entryNumber,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumnWithTypeConverter<JournalEntryStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumnWithTypeConverter<JournalEntrySouce, String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get debitAmount => $composableBuilder(
    column: $table.debitAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get postedAt =>
      $composableBuilder(column: $table.postedAt, builder: (column) => column);

  GeneratedColumn<int> get reversesEntryId => $composableBuilder(
    column: $table.reversesEntryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reversalReason => $composableBuilder(
    column: $table.reversalReason,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isReversed => $composableBuilder(
    column: $table.isReversed,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> journalEntryLinesRefs<T extends Object>(
    Expression<T> Function($$JournalEntryLinesTableAnnotationComposer a) f,
  ) {
    final $$JournalEntryLinesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.journalEntryLines,
          getReferencedColumn: (t) => t.journalEntryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$JournalEntryLinesTableAnnotationComposer(
                $db: $db,
                $table: $db.journalEntryLines,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$JournalEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JournalEntriesTable,
          JournalEntry,
          $$JournalEntriesTableFilterComposer,
          $$JournalEntriesTableOrderingComposer,
          $$JournalEntriesTableAnnotationComposer,
          $$JournalEntriesTableCreateCompanionBuilder,
          $$JournalEntriesTableUpdateCompanionBuilder,
          (JournalEntry, $$JournalEntriesTableReferences),
          JournalEntry,
          PrefetchHooks Function({bool journalEntryLinesRefs})
        > {
  $$JournalEntriesTableTableManager(
    _$AppDatabase db,
    $JournalEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> entryNumber = const Value.absent(),
                Value<DateTime> transactionDate = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> reference = const Value.absent(),
                Value<JournalEntryStatus> status = const Value.absent(),
                Value<JournalEntrySouce> source = const Value.absent(),
                Value<int> debitAmount = const Value.absent(),
                Value<int> creditAmount = const Value.absent(),
                Value<DateTime?> postedAt = const Value.absent(),
                Value<int?> reversesEntryId = const Value.absent(),
                Value<String?> reversalReason = const Value.absent(),
                Value<bool> isReversed = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => JournalEntriesCompanion(
                id: id,
                entryNumber: entryNumber,
                transactionDate: transactionDate,
                description: description,
                reference: reference,
                status: status,
                source: source,
                debitAmount: debitAmount,
                creditAmount: creditAmount,
                postedAt: postedAt,
                reversesEntryId: reversesEntryId,
                reversalReason: reversalReason,
                isReversed: isReversed,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String entryNumber,
                required DateTime transactionDate,
                required String description,
                Value<String?> reference = const Value.absent(),
                Value<JournalEntryStatus> status = const Value.absent(),
                Value<JournalEntrySouce> source = const Value.absent(),
                Value<int> debitAmount = const Value.absent(),
                Value<int> creditAmount = const Value.absent(),
                Value<DateTime?> postedAt = const Value.absent(),
                Value<int?> reversesEntryId = const Value.absent(),
                Value<String?> reversalReason = const Value.absent(),
                Value<bool> isReversed = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => JournalEntriesCompanion.insert(
                id: id,
                entryNumber: entryNumber,
                transactionDate: transactionDate,
                description: description,
                reference: reference,
                status: status,
                source: source,
                debitAmount: debitAmount,
                creditAmount: creditAmount,
                postedAt: postedAt,
                reversesEntryId: reversesEntryId,
                reversalReason: reversalReason,
                isReversed: isReversed,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JournalEntriesTable, JournalEntry>(table),
                  $$JournalEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({journalEntryLinesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (journalEntryLinesRefs) db.journalEntryLines,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (journalEntryLinesRefs)
                    await $_getPrefetchedData<
                      JournalEntry,
                      $JournalEntriesTable,
                      JournalEntryLine
                    >(
                      currentTable: table,
                      referencedTable: $$JournalEntriesTableReferences
                          ._journalEntryLinesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$JournalEntriesTableReferences(
                            db,
                            table,
                            p0,
                          ).journalEntryLinesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.journalEntryId == item.id,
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

typedef $$JournalEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JournalEntriesTable,
      JournalEntry,
      $$JournalEntriesTableFilterComposer,
      $$JournalEntriesTableOrderingComposer,
      $$JournalEntriesTableAnnotationComposer,
      $$JournalEntriesTableCreateCompanionBuilder,
      $$JournalEntriesTableUpdateCompanionBuilder,
      (JournalEntry, $$JournalEntriesTableReferences),
      JournalEntry,
      PrefetchHooks Function({bool journalEntryLinesRefs})
    >;
typedef $$JournalEntryLinesTableCreateCompanionBuilder =
    JournalEntryLinesCompanion Function({
      Value<int> id,
      required int journalEntryId,
      Value<int?> contactId,
      required int accountId,
      Value<String?> description,
      Value<int> debitAmount,
      Value<int> creditAmount,
      required int lineNumber,
      Value<DateTime> createdAt,
    });
typedef $$JournalEntryLinesTableUpdateCompanionBuilder =
    JournalEntryLinesCompanion Function({
      Value<int> id,
      Value<int> journalEntryId,
      Value<int?> contactId,
      Value<int> accountId,
      Value<String?> description,
      Value<int> debitAmount,
      Value<int> creditAmount,
      Value<int> lineNumber,
      Value<DateTime> createdAt,
    });

final class $$JournalEntryLinesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $JournalEntryLinesTable,
          JournalEntryLine
        > {
  $$JournalEntryLinesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $JournalEntriesTable _journalEntryIdTable(_$AppDatabase db) =>
      db.journalEntries.createAlias(
        'journal_entry_lines__journal_entry_id__journal_entries__id',
      );

  $$JournalEntriesTableProcessedTableManager get journalEntryId {
    final $_column = $_itemColumn<int>('journal_entry_id')!;

    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_journalEntryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ContactsTable _contactIdTable(_$AppDatabase db) =>
      db.contacts.createAlias('journal_entry_lines__contact_id__contacts__id');

  $$ContactsTableProcessedTableManager? get contactId {
    final $_column = $_itemColumn<int>('contact_id');
    if ($_column == null) return null;
    final manager = $$ContactsTableTableManager(
      $_db,
      $_db.contacts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_contactIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AccountsTable _accountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('journal_entry_lines__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<int>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$JournalEntryLinesTableFilterComposer
    extends Composer<_$AppDatabase, $JournalEntryLinesTable> {
  $$JournalEntryLinesTableFilterComposer({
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

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get debitAmount => $composableBuilder(
    column: $table.debitAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lineNumber => $composableBuilder(
    column: $table.lineNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$JournalEntriesTableFilterComposer get journalEntryId {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journalEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContactsTableFilterComposer get contactId {
    final $$ContactsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.contactId,
      referencedTable: $db.contacts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContactsTableFilterComposer(
            $db: $db,
            $table: $db.contacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$JournalEntryLinesTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalEntryLinesTable> {
  $$JournalEntryLinesTableOrderingComposer({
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

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get debitAmount => $composableBuilder(
    column: $table.debitAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lineNumber => $composableBuilder(
    column: $table.lineNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$JournalEntriesTableOrderingComposer get journalEntryId {
    final $$JournalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journalEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContactsTableOrderingComposer get contactId {
    final $$ContactsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.contactId,
      referencedTable: $db.contacts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContactsTableOrderingComposer(
            $db: $db,
            $table: $db.contacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$JournalEntryLinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalEntryLinesTable> {
  $$JournalEntryLinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get debitAmount => $composableBuilder(
    column: $table.debitAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lineNumber => $composableBuilder(
    column: $table.lineNumber,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$JournalEntriesTableAnnotationComposer get journalEntryId {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journalEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContactsTableAnnotationComposer get contactId {
    final $$ContactsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.contactId,
      referencedTable: $db.contacts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContactsTableAnnotationComposer(
            $db: $db,
            $table: $db.contacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$JournalEntryLinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JournalEntryLinesTable,
          JournalEntryLine,
          $$JournalEntryLinesTableFilterComposer,
          $$JournalEntryLinesTableOrderingComposer,
          $$JournalEntryLinesTableAnnotationComposer,
          $$JournalEntryLinesTableCreateCompanionBuilder,
          $$JournalEntryLinesTableUpdateCompanionBuilder,
          (JournalEntryLine, $$JournalEntryLinesTableReferences),
          JournalEntryLine,
          PrefetchHooks Function({
            bool journalEntryId,
            bool contactId,
            bool accountId,
          })
        > {
  $$JournalEntryLinesTableTableManager(
    _$AppDatabase db,
    $JournalEntryLinesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalEntryLinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalEntryLinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalEntryLinesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> journalEntryId = const Value.absent(),
                Value<int?> contactId = const Value.absent(),
                Value<int> accountId = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> debitAmount = const Value.absent(),
                Value<int> creditAmount = const Value.absent(),
                Value<int> lineNumber = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => JournalEntryLinesCompanion(
                id: id,
                journalEntryId: journalEntryId,
                contactId: contactId,
                accountId: accountId,
                description: description,
                debitAmount: debitAmount,
                creditAmount: creditAmount,
                lineNumber: lineNumber,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int journalEntryId,
                Value<int?> contactId = const Value.absent(),
                required int accountId,
                Value<String?> description = const Value.absent(),
                Value<int> debitAmount = const Value.absent(),
                Value<int> creditAmount = const Value.absent(),
                required int lineNumber,
                Value<DateTime> createdAt = const Value.absent(),
              }) => JournalEntryLinesCompanion.insert(
                id: id,
                journalEntryId: journalEntryId,
                contactId: contactId,
                accountId: accountId,
                description: description,
                debitAmount: debitAmount,
                creditAmount: creditAmount,
                lineNumber: lineNumber,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JournalEntryLinesTable, JournalEntryLine>(table),
                  $$JournalEntryLinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({journalEntryId = false, contactId = false, accountId = false}) {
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
                        if (journalEntryId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.journalEntryId,
                                    referencedTable:
                                        $$JournalEntryLinesTableReferences
                                            ._journalEntryIdTable(db),
                                    referencedColumn:
                                        $$JournalEntryLinesTableReferences
                                            ._journalEntryIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (contactId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.contactId,
                                    referencedTable:
                                        $$JournalEntryLinesTableReferences
                                            ._contactIdTable(db),
                                    referencedColumn:
                                        $$JournalEntryLinesTableReferences
                                            ._contactIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (accountId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.accountId,
                                    referencedTable:
                                        $$JournalEntryLinesTableReferences
                                            ._accountIdTable(db),
                                    referencedColumn:
                                        $$JournalEntryLinesTableReferences
                                            ._accountIdTable(db)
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

typedef $$JournalEntryLinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JournalEntryLinesTable,
      JournalEntryLine,
      $$JournalEntryLinesTableFilterComposer,
      $$JournalEntryLinesTableOrderingComposer,
      $$JournalEntryLinesTableAnnotationComposer,
      $$JournalEntryLinesTableCreateCompanionBuilder,
      $$JournalEntryLinesTableUpdateCompanionBuilder,
      (JournalEntryLine, $$JournalEntryLinesTableReferences),
      JournalEntryLine,
      PrefetchHooks Function({
        bool journalEntryId,
        bool contactId,
        bool accountId,
      })
    >;
typedef $$MpesaTransactionsTableCreateCompanionBuilder =
    MpesaTransactionsCompanion Function({
      Value<int> id,
      required String receiptNumber,
      required DateTime completionTime,
      required String details,
      required String transactionStatus,
      Value<double?> paidInAmount,
      Value<double?> withdrawnAmount,
      required double balanceAmount,
      Value<String?> transactionType,
      Value<String?> otherParty,
      required MpesaTransactionSource source,
      Value<DateTime> savedAt,
    });
typedef $$MpesaTransactionsTableUpdateCompanionBuilder =
    MpesaTransactionsCompanion Function({
      Value<int> id,
      Value<String> receiptNumber,
      Value<DateTime> completionTime,
      Value<String> details,
      Value<String> transactionStatus,
      Value<double?> paidInAmount,
      Value<double?> withdrawnAmount,
      Value<double> balanceAmount,
      Value<String?> transactionType,
      Value<String?> otherParty,
      Value<MpesaTransactionSource> source,
      Value<DateTime> savedAt,
    });

class $$MpesaTransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $MpesaTransactionsTable> {
  $$MpesaTransactionsTableFilterComposer({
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

  ColumnFilters<String> get receiptNumber => $composableBuilder(
    column: $table.receiptNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completionTime => $composableBuilder(
    column: $table.completionTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionStatus => $composableBuilder(
    column: $table.transactionStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get paidInAmount => $composableBuilder(
    column: $table.paidInAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get withdrawnAmount => $composableBuilder(
    column: $table.withdrawnAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balanceAmount => $composableBuilder(
    column: $table.balanceAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get otherParty => $composableBuilder(
    column: $table.otherParty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    MpesaTransactionSource,
    MpesaTransactionSource,
    String
  >
  get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MpesaTransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $MpesaTransactionsTable> {
  $$MpesaTransactionsTableOrderingComposer({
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

  ColumnOrderings<String> get receiptNumber => $composableBuilder(
    column: $table.receiptNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completionTime => $composableBuilder(
    column: $table.completionTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionStatus => $composableBuilder(
    column: $table.transactionStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get paidInAmount => $composableBuilder(
    column: $table.paidInAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get withdrawnAmount => $composableBuilder(
    column: $table.withdrawnAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balanceAmount => $composableBuilder(
    column: $table.balanceAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get otherParty => $composableBuilder(
    column: $table.otherParty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MpesaTransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MpesaTransactionsTable> {
  $$MpesaTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get receiptNumber => $composableBuilder(
    column: $table.receiptNumber,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completionTime => $composableBuilder(
    column: $table.completionTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<String> get transactionStatus => $composableBuilder(
    column: $table.transactionStatus,
    builder: (column) => column,
  );

  GeneratedColumn<double> get paidInAmount => $composableBuilder(
    column: $table.paidInAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get withdrawnAmount => $composableBuilder(
    column: $table.withdrawnAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get balanceAmount => $composableBuilder(
    column: $table.balanceAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get otherParty => $composableBuilder(
    column: $table.otherParty,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<MpesaTransactionSource, String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);
}

class $$MpesaTransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MpesaTransactionsTable,
          MpesaTransaction,
          $$MpesaTransactionsTableFilterComposer,
          $$MpesaTransactionsTableOrderingComposer,
          $$MpesaTransactionsTableAnnotationComposer,
          $$MpesaTransactionsTableCreateCompanionBuilder,
          $$MpesaTransactionsTableUpdateCompanionBuilder,
          (
            MpesaTransaction,
            BaseReferences<
              _$AppDatabase,
              $MpesaTransactionsTable,
              MpesaTransaction
            >,
          ),
          MpesaTransaction,
          PrefetchHooks Function()
        > {
  $$MpesaTransactionsTableTableManager(
    _$AppDatabase db,
    $MpesaTransactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MpesaTransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MpesaTransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MpesaTransactionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> receiptNumber = const Value.absent(),
                Value<DateTime> completionTime = const Value.absent(),
                Value<String> details = const Value.absent(),
                Value<String> transactionStatus = const Value.absent(),
                Value<double?> paidInAmount = const Value.absent(),
                Value<double?> withdrawnAmount = const Value.absent(),
                Value<double> balanceAmount = const Value.absent(),
                Value<String?> transactionType = const Value.absent(),
                Value<String?> otherParty = const Value.absent(),
                Value<MpesaTransactionSource> source = const Value.absent(),
                Value<DateTime> savedAt = const Value.absent(),
              }) => MpesaTransactionsCompanion(
                id: id,
                receiptNumber: receiptNumber,
                completionTime: completionTime,
                details: details,
                transactionStatus: transactionStatus,
                paidInAmount: paidInAmount,
                withdrawnAmount: withdrawnAmount,
                balanceAmount: balanceAmount,
                transactionType: transactionType,
                otherParty: otherParty,
                source: source,
                savedAt: savedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String receiptNumber,
                required DateTime completionTime,
                required String details,
                required String transactionStatus,
                Value<double?> paidInAmount = const Value.absent(),
                Value<double?> withdrawnAmount = const Value.absent(),
                required double balanceAmount,
                Value<String?> transactionType = const Value.absent(),
                Value<String?> otherParty = const Value.absent(),
                required MpesaTransactionSource source,
                Value<DateTime> savedAt = const Value.absent(),
              }) => MpesaTransactionsCompanion.insert(
                id: id,
                receiptNumber: receiptNumber,
                completionTime: completionTime,
                details: details,
                transactionStatus: transactionStatus,
                paidInAmount: paidInAmount,
                withdrawnAmount: withdrawnAmount,
                balanceAmount: balanceAmount,
                transactionType: transactionType,
                otherParty: otherParty,
                source: source,
                savedAt: savedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MpesaTransactionsTable, MpesaTransaction>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MpesaTransactionsTable,
                    MpesaTransaction
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MpesaTransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MpesaTransactionsTable,
      MpesaTransaction,
      $$MpesaTransactionsTableFilterComposer,
      $$MpesaTransactionsTableOrderingComposer,
      $$MpesaTransactionsTableAnnotationComposer,
      $$MpesaTransactionsTableCreateCompanionBuilder,
      $$MpesaTransactionsTableUpdateCompanionBuilder,
      (
        MpesaTransaction,
        BaseReferences<
          _$AppDatabase,
          $MpesaTransactionsTable,
          MpesaTransaction
        >,
      ),
      MpesaTransaction,
      PrefetchHooks Function()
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
  $$AccountingPeriodsTableTableManager get accountingPeriods =>
      $$AccountingPeriodsTableTableManager(_db, _db.accountingPeriods);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
  $$ContactsTableTableManager get contacts =>
      $$ContactsTableTableManager(_db, _db.contacts);
  $$StatementImportBatchesTableTableManager get statementImportBatches =>
      $$StatementImportBatchesTableTableManager(
        _db,
        _db.statementImportBatches,
      );
  $$ImportedMpesaTransactionTableTableManager get importedMpesaTransaction =>
      $$ImportedMpesaTransactionTableTableManager(
        _db,
        _db.importedMpesaTransaction,
      );
  $$JournalEntriesTableTableManager get journalEntries =>
      $$JournalEntriesTableTableManager(_db, _db.journalEntries);
  $$JournalEntryLinesTableTableManager get journalEntryLines =>
      $$JournalEntryLinesTableTableManager(_db, _db.journalEntryLines);
  $$MpesaTransactionsTableTableManager get mpesaTransactions =>
      $$MpesaTransactionsTableTableManager(_db, _db.mpesaTransactions);
}
