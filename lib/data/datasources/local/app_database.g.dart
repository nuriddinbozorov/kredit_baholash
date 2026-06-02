// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ClientsTableTable extends ClientsTable
    with TableInfo<$ClientsTableTable, ClientsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 100),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
    'birth_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 10),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maritalStatusMeta = const VerificationMeta(
    'maritalStatus',
  );
  @override
  late final GeneratedColumn<String> maritalStatus = GeneratedColumn<String>(
    'marital_status',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 20),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dependentsCountMeta = const VerificationMeta(
    'dependentsCount',
  );
  @override
  late final GeneratedColumn<int> dependentsCount = GeneratedColumn<int>(
    'dependents_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _educationLevelMeta = const VerificationMeta(
    'educationLevel',
  );
  @override
  late final GeneratedColumn<String> educationLevel = GeneratedColumn<String>(
    'education_level',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 30),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _employmentStatusMeta = const VerificationMeta(
    'employmentStatus',
  );
  @override
  late final GeneratedColumn<String> employmentStatus = GeneratedColumn<String>(
    'employment_status',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 30),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _employmentYearsMeta = const VerificationMeta(
    'employmentYears',
  );
  @override
  late final GeneratedColumn<double> employmentYears = GeneratedColumn<double>(
    'employment_years',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _regionMeta = const VerificationMeta('region');
  @override
  late final GeneratedColumn<String> region = GeneratedColumn<String>(
    'region',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 40),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 20),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fullName,
    birthDate,
    gender,
    maritalStatus,
    dependentsCount,
    educationLevel,
    employmentStatus,
    employmentYears,
    region,
    phone,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clients';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClientsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    } else if (isInserting) {
      context.missing(_birthDateMeta);
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    } else if (isInserting) {
      context.missing(_genderMeta);
    }
    if (data.containsKey('marital_status')) {
      context.handle(
        _maritalStatusMeta,
        maritalStatus.isAcceptableOrUnknown(
          data['marital_status']!,
          _maritalStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maritalStatusMeta);
    }
    if (data.containsKey('dependents_count')) {
      context.handle(
        _dependentsCountMeta,
        dependentsCount.isAcceptableOrUnknown(
          data['dependents_count']!,
          _dependentsCountMeta,
        ),
      );
    }
    if (data.containsKey('education_level')) {
      context.handle(
        _educationLevelMeta,
        educationLevel.isAcceptableOrUnknown(
          data['education_level']!,
          _educationLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_educationLevelMeta);
    }
    if (data.containsKey('employment_status')) {
      context.handle(
        _employmentStatusMeta,
        employmentStatus.isAcceptableOrUnknown(
          data['employment_status']!,
          _employmentStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_employmentStatusMeta);
    }
    if (data.containsKey('employment_years')) {
      context.handle(
        _employmentYearsMeta,
        employmentYears.isAcceptableOrUnknown(
          data['employment_years']!,
          _employmentYearsMeta,
        ),
      );
    }
    if (data.containsKey('region')) {
      context.handle(
        _regionMeta,
        region.isAcceptableOrUnknown(data['region']!, _regionMeta),
      );
    } else if (isInserting) {
      context.missing(_regionMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneMeta);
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
  ClientsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClientsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_date'],
      )!,
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      )!,
      maritalStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}marital_status'],
      )!,
      dependentsCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dependents_count'],
      )!,
      educationLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}education_level'],
      )!,
      employmentStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}employment_status'],
      )!,
      employmentYears: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}employment_years'],
      )!,
      region: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}region'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ClientsTableTable createAlias(String alias) {
    return $ClientsTableTable(attachedDatabase, alias);
  }
}

class ClientsTableData extends DataClass
    implements Insertable<ClientsTableData> {
  final int id;
  final String fullName;
  final DateTime birthDate;
  final String gender;
  final String maritalStatus;
  final int dependentsCount;
  final String educationLevel;
  final String employmentStatus;
  final double employmentYears;
  final String region;
  final String phone;
  final DateTime createdAt;
  const ClientsTableData({
    required this.id,
    required this.fullName,
    required this.birthDate,
    required this.gender,
    required this.maritalStatus,
    required this.dependentsCount,
    required this.educationLevel,
    required this.employmentStatus,
    required this.employmentYears,
    required this.region,
    required this.phone,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['full_name'] = Variable<String>(fullName);
    map['birth_date'] = Variable<DateTime>(birthDate);
    map['gender'] = Variable<String>(gender);
    map['marital_status'] = Variable<String>(maritalStatus);
    map['dependents_count'] = Variable<int>(dependentsCount);
    map['education_level'] = Variable<String>(educationLevel);
    map['employment_status'] = Variable<String>(employmentStatus);
    map['employment_years'] = Variable<double>(employmentYears);
    map['region'] = Variable<String>(region);
    map['phone'] = Variable<String>(phone);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ClientsTableCompanion toCompanion(bool nullToAbsent) {
    return ClientsTableCompanion(
      id: Value(id),
      fullName: Value(fullName),
      birthDate: Value(birthDate),
      gender: Value(gender),
      maritalStatus: Value(maritalStatus),
      dependentsCount: Value(dependentsCount),
      educationLevel: Value(educationLevel),
      employmentStatus: Value(employmentStatus),
      employmentYears: Value(employmentYears),
      region: Value(region),
      phone: Value(phone),
      createdAt: Value(createdAt),
    );
  }

  factory ClientsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClientsTableData(
      id: serializer.fromJson<int>(json['id']),
      fullName: serializer.fromJson<String>(json['fullName']),
      birthDate: serializer.fromJson<DateTime>(json['birthDate']),
      gender: serializer.fromJson<String>(json['gender']),
      maritalStatus: serializer.fromJson<String>(json['maritalStatus']),
      dependentsCount: serializer.fromJson<int>(json['dependentsCount']),
      educationLevel: serializer.fromJson<String>(json['educationLevel']),
      employmentStatus: serializer.fromJson<String>(json['employmentStatus']),
      employmentYears: serializer.fromJson<double>(json['employmentYears']),
      region: serializer.fromJson<String>(json['region']),
      phone: serializer.fromJson<String>(json['phone']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fullName': serializer.toJson<String>(fullName),
      'birthDate': serializer.toJson<DateTime>(birthDate),
      'gender': serializer.toJson<String>(gender),
      'maritalStatus': serializer.toJson<String>(maritalStatus),
      'dependentsCount': serializer.toJson<int>(dependentsCount),
      'educationLevel': serializer.toJson<String>(educationLevel),
      'employmentStatus': serializer.toJson<String>(employmentStatus),
      'employmentYears': serializer.toJson<double>(employmentYears),
      'region': serializer.toJson<String>(region),
      'phone': serializer.toJson<String>(phone),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ClientsTableData copyWith({
    int? id,
    String? fullName,
    DateTime? birthDate,
    String? gender,
    String? maritalStatus,
    int? dependentsCount,
    String? educationLevel,
    String? employmentStatus,
    double? employmentYears,
    String? region,
    String? phone,
    DateTime? createdAt,
  }) => ClientsTableData(
    id: id ?? this.id,
    fullName: fullName ?? this.fullName,
    birthDate: birthDate ?? this.birthDate,
    gender: gender ?? this.gender,
    maritalStatus: maritalStatus ?? this.maritalStatus,
    dependentsCount: dependentsCount ?? this.dependentsCount,
    educationLevel: educationLevel ?? this.educationLevel,
    employmentStatus: employmentStatus ?? this.employmentStatus,
    employmentYears: employmentYears ?? this.employmentYears,
    region: region ?? this.region,
    phone: phone ?? this.phone,
    createdAt: createdAt ?? this.createdAt,
  );
  ClientsTableData copyWithCompanion(ClientsTableCompanion data) {
    return ClientsTableData(
      id: data.id.present ? data.id.value : this.id,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      gender: data.gender.present ? data.gender.value : this.gender,
      maritalStatus: data.maritalStatus.present
          ? data.maritalStatus.value
          : this.maritalStatus,
      dependentsCount: data.dependentsCount.present
          ? data.dependentsCount.value
          : this.dependentsCount,
      educationLevel: data.educationLevel.present
          ? data.educationLevel.value
          : this.educationLevel,
      employmentStatus: data.employmentStatus.present
          ? data.employmentStatus.value
          : this.employmentStatus,
      employmentYears: data.employmentYears.present
          ? data.employmentYears.value
          : this.employmentYears,
      region: data.region.present ? data.region.value : this.region,
      phone: data.phone.present ? data.phone.value : this.phone,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClientsTableData(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('birthDate: $birthDate, ')
          ..write('gender: $gender, ')
          ..write('maritalStatus: $maritalStatus, ')
          ..write('dependentsCount: $dependentsCount, ')
          ..write('educationLevel: $educationLevel, ')
          ..write('employmentStatus: $employmentStatus, ')
          ..write('employmentYears: $employmentYears, ')
          ..write('region: $region, ')
          ..write('phone: $phone, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fullName,
    birthDate,
    gender,
    maritalStatus,
    dependentsCount,
    educationLevel,
    employmentStatus,
    employmentYears,
    region,
    phone,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientsTableData &&
          other.id == this.id &&
          other.fullName == this.fullName &&
          other.birthDate == this.birthDate &&
          other.gender == this.gender &&
          other.maritalStatus == this.maritalStatus &&
          other.dependentsCount == this.dependentsCount &&
          other.educationLevel == this.educationLevel &&
          other.employmentStatus == this.employmentStatus &&
          other.employmentYears == this.employmentYears &&
          other.region == this.region &&
          other.phone == this.phone &&
          other.createdAt == this.createdAt);
}

class ClientsTableCompanion extends UpdateCompanion<ClientsTableData> {
  final Value<int> id;
  final Value<String> fullName;
  final Value<DateTime> birthDate;
  final Value<String> gender;
  final Value<String> maritalStatus;
  final Value<int> dependentsCount;
  final Value<String> educationLevel;
  final Value<String> employmentStatus;
  final Value<double> employmentYears;
  final Value<String> region;
  final Value<String> phone;
  final Value<DateTime> createdAt;
  const ClientsTableCompanion({
    this.id = const Value.absent(),
    this.fullName = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.gender = const Value.absent(),
    this.maritalStatus = const Value.absent(),
    this.dependentsCount = const Value.absent(),
    this.educationLevel = const Value.absent(),
    this.employmentStatus = const Value.absent(),
    this.employmentYears = const Value.absent(),
    this.region = const Value.absent(),
    this.phone = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ClientsTableCompanion.insert({
    this.id = const Value.absent(),
    required String fullName,
    required DateTime birthDate,
    required String gender,
    required String maritalStatus,
    this.dependentsCount = const Value.absent(),
    required String educationLevel,
    required String employmentStatus,
    this.employmentYears = const Value.absent(),
    required String region,
    required String phone,
    this.createdAt = const Value.absent(),
  }) : fullName = Value(fullName),
       birthDate = Value(birthDate),
       gender = Value(gender),
       maritalStatus = Value(maritalStatus),
       educationLevel = Value(educationLevel),
       employmentStatus = Value(employmentStatus),
       region = Value(region),
       phone = Value(phone);
  static Insertable<ClientsTableData> custom({
    Expression<int>? id,
    Expression<String>? fullName,
    Expression<DateTime>? birthDate,
    Expression<String>? gender,
    Expression<String>? maritalStatus,
    Expression<int>? dependentsCount,
    Expression<String>? educationLevel,
    Expression<String>? employmentStatus,
    Expression<double>? employmentYears,
    Expression<String>? region,
    Expression<String>? phone,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fullName != null) 'full_name': fullName,
      if (birthDate != null) 'birth_date': birthDate,
      if (gender != null) 'gender': gender,
      if (maritalStatus != null) 'marital_status': maritalStatus,
      if (dependentsCount != null) 'dependents_count': dependentsCount,
      if (educationLevel != null) 'education_level': educationLevel,
      if (employmentStatus != null) 'employment_status': employmentStatus,
      if (employmentYears != null) 'employment_years': employmentYears,
      if (region != null) 'region': region,
      if (phone != null) 'phone': phone,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ClientsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? fullName,
    Value<DateTime>? birthDate,
    Value<String>? gender,
    Value<String>? maritalStatus,
    Value<int>? dependentsCount,
    Value<String>? educationLevel,
    Value<String>? employmentStatus,
    Value<double>? employmentYears,
    Value<String>? region,
    Value<String>? phone,
    Value<DateTime>? createdAt,
  }) {
    return ClientsTableCompanion(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      birthDate: birthDate ?? this.birthDate,
      gender: gender ?? this.gender,
      maritalStatus: maritalStatus ?? this.maritalStatus,
      dependentsCount: dependentsCount ?? this.dependentsCount,
      educationLevel: educationLevel ?? this.educationLevel,
      employmentStatus: employmentStatus ?? this.employmentStatus,
      employmentYears: employmentYears ?? this.employmentYears,
      region: region ?? this.region,
      phone: phone ?? this.phone,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (maritalStatus.present) {
      map['marital_status'] = Variable<String>(maritalStatus.value);
    }
    if (dependentsCount.present) {
      map['dependents_count'] = Variable<int>(dependentsCount.value);
    }
    if (educationLevel.present) {
      map['education_level'] = Variable<String>(educationLevel.value);
    }
    if (employmentStatus.present) {
      map['employment_status'] = Variable<String>(employmentStatus.value);
    }
    if (employmentYears.present) {
      map['employment_years'] = Variable<double>(employmentYears.value);
    }
    if (region.present) {
      map['region'] = Variable<String>(region.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientsTableCompanion(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('birthDate: $birthDate, ')
          ..write('gender: $gender, ')
          ..write('maritalStatus: $maritalStatus, ')
          ..write('dependentsCount: $dependentsCount, ')
          ..write('educationLevel: $educationLevel, ')
          ..write('employmentStatus: $employmentStatus, ')
          ..write('employmentYears: $employmentYears, ')
          ..write('region: $region, ')
          ..write('phone: $phone, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FinancialProfilesTableTable extends FinancialProfilesTable
    with TableInfo<$FinancialProfilesTableTable, FinancialProfilesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinancialProfilesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
    'client_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clients (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _monthlyIncomeMeta = const VerificationMeta(
    'monthlyIncome',
  );
  @override
  late final GeneratedColumn<double> monthlyIncome = GeneratedColumn<double>(
    'monthly_income',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthlyExpensesMeta = const VerificationMeta(
    'monthlyExpenses',
  );
  @override
  late final GeneratedColumn<double> monthlyExpenses = GeneratedColumn<double>(
    'monthly_expenses',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _existingDebtMeta = const VerificationMeta(
    'existingDebt',
  );
  @override
  late final GeneratedColumn<double> existingDebt = GeneratedColumn<double>(
    'existing_debt',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _savingsMeta = const VerificationMeta(
    'savings',
  );
  @override
  late final GeneratedColumn<double> savings = GeneratedColumn<double>(
    'savings',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _assetsValueMeta = const VerificationMeta(
    'assetsValue',
  );
  @override
  late final GeneratedColumn<double> assetsValue = GeneratedColumn<double>(
    'assets_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hasPropertyMeta = const VerificationMeta(
    'hasProperty',
  );
  @override
  late final GeneratedColumn<bool> hasProperty = GeneratedColumn<bool>(
    'has_property',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_property" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hasCarMeta = const VerificationMeta('hasCar');
  @override
  late final GeneratedColumn<bool> hasCar = GeneratedColumn<bool>(
    'has_car',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_car" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _debtToIncomeRatioMeta = const VerificationMeta(
    'debtToIncomeRatio',
  );
  @override
  late final GeneratedColumn<double> debtToIncomeRatio =
      GeneratedColumn<double>(
        'debt_to_income_ratio',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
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
    clientId,
    monthlyIncome,
    monthlyExpenses,
    existingDebt,
    savings,
    assetsValue,
    hasProperty,
    hasCar,
    debtToIncomeRatio,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'financial_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinancialProfilesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('monthly_income')) {
      context.handle(
        _monthlyIncomeMeta,
        monthlyIncome.isAcceptableOrUnknown(
          data['monthly_income']!,
          _monthlyIncomeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_monthlyIncomeMeta);
    }
    if (data.containsKey('monthly_expenses')) {
      context.handle(
        _monthlyExpensesMeta,
        monthlyExpenses.isAcceptableOrUnknown(
          data['monthly_expenses']!,
          _monthlyExpensesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_monthlyExpensesMeta);
    }
    if (data.containsKey('existing_debt')) {
      context.handle(
        _existingDebtMeta,
        existingDebt.isAcceptableOrUnknown(
          data['existing_debt']!,
          _existingDebtMeta,
        ),
      );
    }
    if (data.containsKey('savings')) {
      context.handle(
        _savingsMeta,
        savings.isAcceptableOrUnknown(data['savings']!, _savingsMeta),
      );
    }
    if (data.containsKey('assets_value')) {
      context.handle(
        _assetsValueMeta,
        assetsValue.isAcceptableOrUnknown(
          data['assets_value']!,
          _assetsValueMeta,
        ),
      );
    }
    if (data.containsKey('has_property')) {
      context.handle(
        _hasPropertyMeta,
        hasProperty.isAcceptableOrUnknown(
          data['has_property']!,
          _hasPropertyMeta,
        ),
      );
    }
    if (data.containsKey('has_car')) {
      context.handle(
        _hasCarMeta,
        hasCar.isAcceptableOrUnknown(data['has_car']!, _hasCarMeta),
      );
    }
    if (data.containsKey('debt_to_income_ratio')) {
      context.handle(
        _debtToIncomeRatioMeta,
        debtToIncomeRatio.isAcceptableOrUnknown(
          data['debt_to_income_ratio']!,
          _debtToIncomeRatioMeta,
        ),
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
  FinancialProfilesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinancialProfilesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}client_id'],
      )!,
      monthlyIncome: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monthly_income'],
      )!,
      monthlyExpenses: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monthly_expenses'],
      )!,
      existingDebt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}existing_debt'],
      )!,
      savings: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}savings'],
      )!,
      assetsValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}assets_value'],
      )!,
      hasProperty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_property'],
      )!,
      hasCar: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_car'],
      )!,
      debtToIncomeRatio: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}debt_to_income_ratio'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $FinancialProfilesTableTable createAlias(String alias) {
    return $FinancialProfilesTableTable(attachedDatabase, alias);
  }
}

class FinancialProfilesTableData extends DataClass
    implements Insertable<FinancialProfilesTableData> {
  final int id;
  final int clientId;
  final double monthlyIncome;
  final double monthlyExpenses;
  final double existingDebt;
  final double savings;
  final double assetsValue;
  final bool hasProperty;
  final bool hasCar;
  final double debtToIncomeRatio;
  final DateTime updatedAt;
  const FinancialProfilesTableData({
    required this.id,
    required this.clientId,
    required this.monthlyIncome,
    required this.monthlyExpenses,
    required this.existingDebt,
    required this.savings,
    required this.assetsValue,
    required this.hasProperty,
    required this.hasCar,
    required this.debtToIncomeRatio,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_id'] = Variable<int>(clientId);
    map['monthly_income'] = Variable<double>(monthlyIncome);
    map['monthly_expenses'] = Variable<double>(monthlyExpenses);
    map['existing_debt'] = Variable<double>(existingDebt);
    map['savings'] = Variable<double>(savings);
    map['assets_value'] = Variable<double>(assetsValue);
    map['has_property'] = Variable<bool>(hasProperty);
    map['has_car'] = Variable<bool>(hasCar);
    map['debt_to_income_ratio'] = Variable<double>(debtToIncomeRatio);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  FinancialProfilesTableCompanion toCompanion(bool nullToAbsent) {
    return FinancialProfilesTableCompanion(
      id: Value(id),
      clientId: Value(clientId),
      monthlyIncome: Value(monthlyIncome),
      monthlyExpenses: Value(monthlyExpenses),
      existingDebt: Value(existingDebt),
      savings: Value(savings),
      assetsValue: Value(assetsValue),
      hasProperty: Value(hasProperty),
      hasCar: Value(hasCar),
      debtToIncomeRatio: Value(debtToIncomeRatio),
      updatedAt: Value(updatedAt),
    );
  }

  factory FinancialProfilesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinancialProfilesTableData(
      id: serializer.fromJson<int>(json['id']),
      clientId: serializer.fromJson<int>(json['clientId']),
      monthlyIncome: serializer.fromJson<double>(json['monthlyIncome']),
      monthlyExpenses: serializer.fromJson<double>(json['monthlyExpenses']),
      existingDebt: serializer.fromJson<double>(json['existingDebt']),
      savings: serializer.fromJson<double>(json['savings']),
      assetsValue: serializer.fromJson<double>(json['assetsValue']),
      hasProperty: serializer.fromJson<bool>(json['hasProperty']),
      hasCar: serializer.fromJson<bool>(json['hasCar']),
      debtToIncomeRatio: serializer.fromJson<double>(json['debtToIncomeRatio']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientId': serializer.toJson<int>(clientId),
      'monthlyIncome': serializer.toJson<double>(monthlyIncome),
      'monthlyExpenses': serializer.toJson<double>(monthlyExpenses),
      'existingDebt': serializer.toJson<double>(existingDebt),
      'savings': serializer.toJson<double>(savings),
      'assetsValue': serializer.toJson<double>(assetsValue),
      'hasProperty': serializer.toJson<bool>(hasProperty),
      'hasCar': serializer.toJson<bool>(hasCar),
      'debtToIncomeRatio': serializer.toJson<double>(debtToIncomeRatio),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  FinancialProfilesTableData copyWith({
    int? id,
    int? clientId,
    double? monthlyIncome,
    double? monthlyExpenses,
    double? existingDebt,
    double? savings,
    double? assetsValue,
    bool? hasProperty,
    bool? hasCar,
    double? debtToIncomeRatio,
    DateTime? updatedAt,
  }) => FinancialProfilesTableData(
    id: id ?? this.id,
    clientId: clientId ?? this.clientId,
    monthlyIncome: monthlyIncome ?? this.monthlyIncome,
    monthlyExpenses: monthlyExpenses ?? this.monthlyExpenses,
    existingDebt: existingDebt ?? this.existingDebt,
    savings: savings ?? this.savings,
    assetsValue: assetsValue ?? this.assetsValue,
    hasProperty: hasProperty ?? this.hasProperty,
    hasCar: hasCar ?? this.hasCar,
    debtToIncomeRatio: debtToIncomeRatio ?? this.debtToIncomeRatio,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FinancialProfilesTableData copyWithCompanion(
    FinancialProfilesTableCompanion data,
  ) {
    return FinancialProfilesTableData(
      id: data.id.present ? data.id.value : this.id,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      monthlyIncome: data.monthlyIncome.present
          ? data.monthlyIncome.value
          : this.monthlyIncome,
      monthlyExpenses: data.monthlyExpenses.present
          ? data.monthlyExpenses.value
          : this.monthlyExpenses,
      existingDebt: data.existingDebt.present
          ? data.existingDebt.value
          : this.existingDebt,
      savings: data.savings.present ? data.savings.value : this.savings,
      assetsValue: data.assetsValue.present
          ? data.assetsValue.value
          : this.assetsValue,
      hasProperty: data.hasProperty.present
          ? data.hasProperty.value
          : this.hasProperty,
      hasCar: data.hasCar.present ? data.hasCar.value : this.hasCar,
      debtToIncomeRatio: data.debtToIncomeRatio.present
          ? data.debtToIncomeRatio.value
          : this.debtToIncomeRatio,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinancialProfilesTableData(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('monthlyIncome: $monthlyIncome, ')
          ..write('monthlyExpenses: $monthlyExpenses, ')
          ..write('existingDebt: $existingDebt, ')
          ..write('savings: $savings, ')
          ..write('assetsValue: $assetsValue, ')
          ..write('hasProperty: $hasProperty, ')
          ..write('hasCar: $hasCar, ')
          ..write('debtToIncomeRatio: $debtToIncomeRatio, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clientId,
    monthlyIncome,
    monthlyExpenses,
    existingDebt,
    savings,
    assetsValue,
    hasProperty,
    hasCar,
    debtToIncomeRatio,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinancialProfilesTableData &&
          other.id == this.id &&
          other.clientId == this.clientId &&
          other.monthlyIncome == this.monthlyIncome &&
          other.monthlyExpenses == this.monthlyExpenses &&
          other.existingDebt == this.existingDebt &&
          other.savings == this.savings &&
          other.assetsValue == this.assetsValue &&
          other.hasProperty == this.hasProperty &&
          other.hasCar == this.hasCar &&
          other.debtToIncomeRatio == this.debtToIncomeRatio &&
          other.updatedAt == this.updatedAt);
}

class FinancialProfilesTableCompanion
    extends UpdateCompanion<FinancialProfilesTableData> {
  final Value<int> id;
  final Value<int> clientId;
  final Value<double> monthlyIncome;
  final Value<double> monthlyExpenses;
  final Value<double> existingDebt;
  final Value<double> savings;
  final Value<double> assetsValue;
  final Value<bool> hasProperty;
  final Value<bool> hasCar;
  final Value<double> debtToIncomeRatio;
  final Value<DateTime> updatedAt;
  const FinancialProfilesTableCompanion({
    this.id = const Value.absent(),
    this.clientId = const Value.absent(),
    this.monthlyIncome = const Value.absent(),
    this.monthlyExpenses = const Value.absent(),
    this.existingDebt = const Value.absent(),
    this.savings = const Value.absent(),
    this.assetsValue = const Value.absent(),
    this.hasProperty = const Value.absent(),
    this.hasCar = const Value.absent(),
    this.debtToIncomeRatio = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  FinancialProfilesTableCompanion.insert({
    this.id = const Value.absent(),
    required int clientId,
    required double monthlyIncome,
    required double monthlyExpenses,
    this.existingDebt = const Value.absent(),
    this.savings = const Value.absent(),
    this.assetsValue = const Value.absent(),
    this.hasProperty = const Value.absent(),
    this.hasCar = const Value.absent(),
    this.debtToIncomeRatio = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : clientId = Value(clientId),
       monthlyIncome = Value(monthlyIncome),
       monthlyExpenses = Value(monthlyExpenses);
  static Insertable<FinancialProfilesTableData> custom({
    Expression<int>? id,
    Expression<int>? clientId,
    Expression<double>? monthlyIncome,
    Expression<double>? monthlyExpenses,
    Expression<double>? existingDebt,
    Expression<double>? savings,
    Expression<double>? assetsValue,
    Expression<bool>? hasProperty,
    Expression<bool>? hasCar,
    Expression<double>? debtToIncomeRatio,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientId != null) 'client_id': clientId,
      if (monthlyIncome != null) 'monthly_income': monthlyIncome,
      if (monthlyExpenses != null) 'monthly_expenses': monthlyExpenses,
      if (existingDebt != null) 'existing_debt': existingDebt,
      if (savings != null) 'savings': savings,
      if (assetsValue != null) 'assets_value': assetsValue,
      if (hasProperty != null) 'has_property': hasProperty,
      if (hasCar != null) 'has_car': hasCar,
      if (debtToIncomeRatio != null) 'debt_to_income_ratio': debtToIncomeRatio,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  FinancialProfilesTableCompanion copyWith({
    Value<int>? id,
    Value<int>? clientId,
    Value<double>? monthlyIncome,
    Value<double>? monthlyExpenses,
    Value<double>? existingDebt,
    Value<double>? savings,
    Value<double>? assetsValue,
    Value<bool>? hasProperty,
    Value<bool>? hasCar,
    Value<double>? debtToIncomeRatio,
    Value<DateTime>? updatedAt,
  }) {
    return FinancialProfilesTableCompanion(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      monthlyIncome: monthlyIncome ?? this.monthlyIncome,
      monthlyExpenses: monthlyExpenses ?? this.monthlyExpenses,
      existingDebt: existingDebt ?? this.existingDebt,
      savings: savings ?? this.savings,
      assetsValue: assetsValue ?? this.assetsValue,
      hasProperty: hasProperty ?? this.hasProperty,
      hasCar: hasCar ?? this.hasCar,
      debtToIncomeRatio: debtToIncomeRatio ?? this.debtToIncomeRatio,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (monthlyIncome.present) {
      map['monthly_income'] = Variable<double>(monthlyIncome.value);
    }
    if (monthlyExpenses.present) {
      map['monthly_expenses'] = Variable<double>(monthlyExpenses.value);
    }
    if (existingDebt.present) {
      map['existing_debt'] = Variable<double>(existingDebt.value);
    }
    if (savings.present) {
      map['savings'] = Variable<double>(savings.value);
    }
    if (assetsValue.present) {
      map['assets_value'] = Variable<double>(assetsValue.value);
    }
    if (hasProperty.present) {
      map['has_property'] = Variable<bool>(hasProperty.value);
    }
    if (hasCar.present) {
      map['has_car'] = Variable<bool>(hasCar.value);
    }
    if (debtToIncomeRatio.present) {
      map['debt_to_income_ratio'] = Variable<double>(debtToIncomeRatio.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinancialProfilesTableCompanion(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('monthlyIncome: $monthlyIncome, ')
          ..write('monthlyExpenses: $monthlyExpenses, ')
          ..write('existingDebt: $existingDebt, ')
          ..write('savings: $savings, ')
          ..write('assetsValue: $assetsValue, ')
          ..write('hasProperty: $hasProperty, ')
          ..write('hasCar: $hasCar, ')
          ..write('debtToIncomeRatio: $debtToIncomeRatio, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CreditHistoriesTableTable extends CreditHistoriesTable
    with TableInfo<$CreditHistoriesTableTable, CreditHistoriesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CreditHistoriesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
    'client_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clients (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _previousLoansCountMeta =
      const VerificationMeta('previousLoansCount');
  @override
  late final GeneratedColumn<int> previousLoansCount = GeneratedColumn<int>(
    'previous_loans_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _defaultsCountMeta = const VerificationMeta(
    'defaultsCount',
  );
  @override
  late final GeneratedColumn<int> defaultsCount = GeneratedColumn<int>(
    'defaults_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _latePaymentsCountMeta = const VerificationMeta(
    'latePaymentsCount',
  );
  @override
  late final GeneratedColumn<int> latePaymentsCount = GeneratedColumn<int>(
    'late_payments_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maxDelayDaysMeta = const VerificationMeta(
    'maxDelayDays',
  );
  @override
  late final GeneratedColumn<int> maxDelayDays = GeneratedColumn<int>(
    'max_delay_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _currentCreditScoreMeta =
      const VerificationMeta('currentCreditScore');
  @override
  late final GeneratedColumn<int> currentCreditScore = GeneratedColumn<int>(
    'current_credit_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(600),
  );
  static const VerificationMeta _totalCreditUsedMeta = const VerificationMeta(
    'totalCreditUsed',
  );
  @override
  late final GeneratedColumn<double> totalCreditUsed = GeneratedColumn<double>(
    'total_credit_used',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _oldestAccountYearsMeta =
      const VerificationMeta('oldestAccountYears');
  @override
  late final GeneratedColumn<double> oldestAccountYears =
      GeneratedColumn<double>(
        'oldest_account_years',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clientId,
    previousLoansCount,
    defaultsCount,
    latePaymentsCount,
    maxDelayDays,
    currentCreditScore,
    totalCreditUsed,
    oldestAccountYears,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'credit_histories';
  @override
  VerificationContext validateIntegrity(
    Insertable<CreditHistoriesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('previous_loans_count')) {
      context.handle(
        _previousLoansCountMeta,
        previousLoansCount.isAcceptableOrUnknown(
          data['previous_loans_count']!,
          _previousLoansCountMeta,
        ),
      );
    }
    if (data.containsKey('defaults_count')) {
      context.handle(
        _defaultsCountMeta,
        defaultsCount.isAcceptableOrUnknown(
          data['defaults_count']!,
          _defaultsCountMeta,
        ),
      );
    }
    if (data.containsKey('late_payments_count')) {
      context.handle(
        _latePaymentsCountMeta,
        latePaymentsCount.isAcceptableOrUnknown(
          data['late_payments_count']!,
          _latePaymentsCountMeta,
        ),
      );
    }
    if (data.containsKey('max_delay_days')) {
      context.handle(
        _maxDelayDaysMeta,
        maxDelayDays.isAcceptableOrUnknown(
          data['max_delay_days']!,
          _maxDelayDaysMeta,
        ),
      );
    }
    if (data.containsKey('current_credit_score')) {
      context.handle(
        _currentCreditScoreMeta,
        currentCreditScore.isAcceptableOrUnknown(
          data['current_credit_score']!,
          _currentCreditScoreMeta,
        ),
      );
    }
    if (data.containsKey('total_credit_used')) {
      context.handle(
        _totalCreditUsedMeta,
        totalCreditUsed.isAcceptableOrUnknown(
          data['total_credit_used']!,
          _totalCreditUsedMeta,
        ),
      );
    }
    if (data.containsKey('oldest_account_years')) {
      context.handle(
        _oldestAccountYearsMeta,
        oldestAccountYears.isAcceptableOrUnknown(
          data['oldest_account_years']!,
          _oldestAccountYearsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CreditHistoriesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CreditHistoriesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}client_id'],
      )!,
      previousLoansCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}previous_loans_count'],
      )!,
      defaultsCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}defaults_count'],
      )!,
      latePaymentsCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}late_payments_count'],
      )!,
      maxDelayDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_delay_days'],
      )!,
      currentCreditScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_credit_score'],
      )!,
      totalCreditUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_credit_used'],
      )!,
      oldestAccountYears: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}oldest_account_years'],
      )!,
    );
  }

  @override
  $CreditHistoriesTableTable createAlias(String alias) {
    return $CreditHistoriesTableTable(attachedDatabase, alias);
  }
}

class CreditHistoriesTableData extends DataClass
    implements Insertable<CreditHistoriesTableData> {
  final int id;
  final int clientId;
  final int previousLoansCount;
  final int defaultsCount;
  final int latePaymentsCount;
  final int maxDelayDays;
  final int currentCreditScore;
  final double totalCreditUsed;
  final double oldestAccountYears;
  const CreditHistoriesTableData({
    required this.id,
    required this.clientId,
    required this.previousLoansCount,
    required this.defaultsCount,
    required this.latePaymentsCount,
    required this.maxDelayDays,
    required this.currentCreditScore,
    required this.totalCreditUsed,
    required this.oldestAccountYears,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_id'] = Variable<int>(clientId);
    map['previous_loans_count'] = Variable<int>(previousLoansCount);
    map['defaults_count'] = Variable<int>(defaultsCount);
    map['late_payments_count'] = Variable<int>(latePaymentsCount);
    map['max_delay_days'] = Variable<int>(maxDelayDays);
    map['current_credit_score'] = Variable<int>(currentCreditScore);
    map['total_credit_used'] = Variable<double>(totalCreditUsed);
    map['oldest_account_years'] = Variable<double>(oldestAccountYears);
    return map;
  }

  CreditHistoriesTableCompanion toCompanion(bool nullToAbsent) {
    return CreditHistoriesTableCompanion(
      id: Value(id),
      clientId: Value(clientId),
      previousLoansCount: Value(previousLoansCount),
      defaultsCount: Value(defaultsCount),
      latePaymentsCount: Value(latePaymentsCount),
      maxDelayDays: Value(maxDelayDays),
      currentCreditScore: Value(currentCreditScore),
      totalCreditUsed: Value(totalCreditUsed),
      oldestAccountYears: Value(oldestAccountYears),
    );
  }

  factory CreditHistoriesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CreditHistoriesTableData(
      id: serializer.fromJson<int>(json['id']),
      clientId: serializer.fromJson<int>(json['clientId']),
      previousLoansCount: serializer.fromJson<int>(json['previousLoansCount']),
      defaultsCount: serializer.fromJson<int>(json['defaultsCount']),
      latePaymentsCount: serializer.fromJson<int>(json['latePaymentsCount']),
      maxDelayDays: serializer.fromJson<int>(json['maxDelayDays']),
      currentCreditScore: serializer.fromJson<int>(json['currentCreditScore']),
      totalCreditUsed: serializer.fromJson<double>(json['totalCreditUsed']),
      oldestAccountYears: serializer.fromJson<double>(
        json['oldestAccountYears'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientId': serializer.toJson<int>(clientId),
      'previousLoansCount': serializer.toJson<int>(previousLoansCount),
      'defaultsCount': serializer.toJson<int>(defaultsCount),
      'latePaymentsCount': serializer.toJson<int>(latePaymentsCount),
      'maxDelayDays': serializer.toJson<int>(maxDelayDays),
      'currentCreditScore': serializer.toJson<int>(currentCreditScore),
      'totalCreditUsed': serializer.toJson<double>(totalCreditUsed),
      'oldestAccountYears': serializer.toJson<double>(oldestAccountYears),
    };
  }

  CreditHistoriesTableData copyWith({
    int? id,
    int? clientId,
    int? previousLoansCount,
    int? defaultsCount,
    int? latePaymentsCount,
    int? maxDelayDays,
    int? currentCreditScore,
    double? totalCreditUsed,
    double? oldestAccountYears,
  }) => CreditHistoriesTableData(
    id: id ?? this.id,
    clientId: clientId ?? this.clientId,
    previousLoansCount: previousLoansCount ?? this.previousLoansCount,
    defaultsCount: defaultsCount ?? this.defaultsCount,
    latePaymentsCount: latePaymentsCount ?? this.latePaymentsCount,
    maxDelayDays: maxDelayDays ?? this.maxDelayDays,
    currentCreditScore: currentCreditScore ?? this.currentCreditScore,
    totalCreditUsed: totalCreditUsed ?? this.totalCreditUsed,
    oldestAccountYears: oldestAccountYears ?? this.oldestAccountYears,
  );
  CreditHistoriesTableData copyWithCompanion(
    CreditHistoriesTableCompanion data,
  ) {
    return CreditHistoriesTableData(
      id: data.id.present ? data.id.value : this.id,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      previousLoansCount: data.previousLoansCount.present
          ? data.previousLoansCount.value
          : this.previousLoansCount,
      defaultsCount: data.defaultsCount.present
          ? data.defaultsCount.value
          : this.defaultsCount,
      latePaymentsCount: data.latePaymentsCount.present
          ? data.latePaymentsCount.value
          : this.latePaymentsCount,
      maxDelayDays: data.maxDelayDays.present
          ? data.maxDelayDays.value
          : this.maxDelayDays,
      currentCreditScore: data.currentCreditScore.present
          ? data.currentCreditScore.value
          : this.currentCreditScore,
      totalCreditUsed: data.totalCreditUsed.present
          ? data.totalCreditUsed.value
          : this.totalCreditUsed,
      oldestAccountYears: data.oldestAccountYears.present
          ? data.oldestAccountYears.value
          : this.oldestAccountYears,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CreditHistoriesTableData(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('previousLoansCount: $previousLoansCount, ')
          ..write('defaultsCount: $defaultsCount, ')
          ..write('latePaymentsCount: $latePaymentsCount, ')
          ..write('maxDelayDays: $maxDelayDays, ')
          ..write('currentCreditScore: $currentCreditScore, ')
          ..write('totalCreditUsed: $totalCreditUsed, ')
          ..write('oldestAccountYears: $oldestAccountYears')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clientId,
    previousLoansCount,
    defaultsCount,
    latePaymentsCount,
    maxDelayDays,
    currentCreditScore,
    totalCreditUsed,
    oldestAccountYears,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CreditHistoriesTableData &&
          other.id == this.id &&
          other.clientId == this.clientId &&
          other.previousLoansCount == this.previousLoansCount &&
          other.defaultsCount == this.defaultsCount &&
          other.latePaymentsCount == this.latePaymentsCount &&
          other.maxDelayDays == this.maxDelayDays &&
          other.currentCreditScore == this.currentCreditScore &&
          other.totalCreditUsed == this.totalCreditUsed &&
          other.oldestAccountYears == this.oldestAccountYears);
}

class CreditHistoriesTableCompanion
    extends UpdateCompanion<CreditHistoriesTableData> {
  final Value<int> id;
  final Value<int> clientId;
  final Value<int> previousLoansCount;
  final Value<int> defaultsCount;
  final Value<int> latePaymentsCount;
  final Value<int> maxDelayDays;
  final Value<int> currentCreditScore;
  final Value<double> totalCreditUsed;
  final Value<double> oldestAccountYears;
  const CreditHistoriesTableCompanion({
    this.id = const Value.absent(),
    this.clientId = const Value.absent(),
    this.previousLoansCount = const Value.absent(),
    this.defaultsCount = const Value.absent(),
    this.latePaymentsCount = const Value.absent(),
    this.maxDelayDays = const Value.absent(),
    this.currentCreditScore = const Value.absent(),
    this.totalCreditUsed = const Value.absent(),
    this.oldestAccountYears = const Value.absent(),
  });
  CreditHistoriesTableCompanion.insert({
    this.id = const Value.absent(),
    required int clientId,
    this.previousLoansCount = const Value.absent(),
    this.defaultsCount = const Value.absent(),
    this.latePaymentsCount = const Value.absent(),
    this.maxDelayDays = const Value.absent(),
    this.currentCreditScore = const Value.absent(),
    this.totalCreditUsed = const Value.absent(),
    this.oldestAccountYears = const Value.absent(),
  }) : clientId = Value(clientId);
  static Insertable<CreditHistoriesTableData> custom({
    Expression<int>? id,
    Expression<int>? clientId,
    Expression<int>? previousLoansCount,
    Expression<int>? defaultsCount,
    Expression<int>? latePaymentsCount,
    Expression<int>? maxDelayDays,
    Expression<int>? currentCreditScore,
    Expression<double>? totalCreditUsed,
    Expression<double>? oldestAccountYears,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientId != null) 'client_id': clientId,
      if (previousLoansCount != null)
        'previous_loans_count': previousLoansCount,
      if (defaultsCount != null) 'defaults_count': defaultsCount,
      if (latePaymentsCount != null) 'late_payments_count': latePaymentsCount,
      if (maxDelayDays != null) 'max_delay_days': maxDelayDays,
      if (currentCreditScore != null)
        'current_credit_score': currentCreditScore,
      if (totalCreditUsed != null) 'total_credit_used': totalCreditUsed,
      if (oldestAccountYears != null)
        'oldest_account_years': oldestAccountYears,
    });
  }

  CreditHistoriesTableCompanion copyWith({
    Value<int>? id,
    Value<int>? clientId,
    Value<int>? previousLoansCount,
    Value<int>? defaultsCount,
    Value<int>? latePaymentsCount,
    Value<int>? maxDelayDays,
    Value<int>? currentCreditScore,
    Value<double>? totalCreditUsed,
    Value<double>? oldestAccountYears,
  }) {
    return CreditHistoriesTableCompanion(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      previousLoansCount: previousLoansCount ?? this.previousLoansCount,
      defaultsCount: defaultsCount ?? this.defaultsCount,
      latePaymentsCount: latePaymentsCount ?? this.latePaymentsCount,
      maxDelayDays: maxDelayDays ?? this.maxDelayDays,
      currentCreditScore: currentCreditScore ?? this.currentCreditScore,
      totalCreditUsed: totalCreditUsed ?? this.totalCreditUsed,
      oldestAccountYears: oldestAccountYears ?? this.oldestAccountYears,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (previousLoansCount.present) {
      map['previous_loans_count'] = Variable<int>(previousLoansCount.value);
    }
    if (defaultsCount.present) {
      map['defaults_count'] = Variable<int>(defaultsCount.value);
    }
    if (latePaymentsCount.present) {
      map['late_payments_count'] = Variable<int>(latePaymentsCount.value);
    }
    if (maxDelayDays.present) {
      map['max_delay_days'] = Variable<int>(maxDelayDays.value);
    }
    if (currentCreditScore.present) {
      map['current_credit_score'] = Variable<int>(currentCreditScore.value);
    }
    if (totalCreditUsed.present) {
      map['total_credit_used'] = Variable<double>(totalCreditUsed.value);
    }
    if (oldestAccountYears.present) {
      map['oldest_account_years'] = Variable<double>(oldestAccountYears.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CreditHistoriesTableCompanion(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('previousLoansCount: $previousLoansCount, ')
          ..write('defaultsCount: $defaultsCount, ')
          ..write('latePaymentsCount: $latePaymentsCount, ')
          ..write('maxDelayDays: $maxDelayDays, ')
          ..write('currentCreditScore: $currentCreditScore, ')
          ..write('totalCreditUsed: $totalCreditUsed, ')
          ..write('oldestAccountYears: $oldestAccountYears')
          ..write(')'))
        .toString();
  }
}

class $LoanApplicationsTableTable extends LoanApplicationsTable
    with TableInfo<$LoanApplicationsTableTable, LoanApplicationsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoanApplicationsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
    'client_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clients (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _termMonthsMeta = const VerificationMeta(
    'termMonths',
  );
  @override
  late final GeneratedColumn<int> termMonths = GeneratedColumn<int>(
    'term_months',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purposeMeta = const VerificationMeta(
    'purpose',
  );
  @override
  late final GeneratedColumn<String> purpose = GeneratedColumn<String>(
    'purpose',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _interestRateMeta = const VerificationMeta(
    'interestRate',
  );
  @override
  late final GeneratedColumn<double> interestRate = GeneratedColumn<double>(
    'interest_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _applicationDateMeta = const VerificationMeta(
    'applicationDate',
  );
  @override
  late final GeneratedColumn<DateTime> applicationDate =
      GeneratedColumn<DateTime>(
        'application_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clientId,
    amount,
    termMonths,
    purpose,
    interestRate,
    applicationDate,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loan_applications';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoanApplicationsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('term_months')) {
      context.handle(
        _termMonthsMeta,
        termMonths.isAcceptableOrUnknown(data['term_months']!, _termMonthsMeta),
      );
    } else if (isInserting) {
      context.missing(_termMonthsMeta);
    }
    if (data.containsKey('purpose')) {
      context.handle(
        _purposeMeta,
        purpose.isAcceptableOrUnknown(data['purpose']!, _purposeMeta),
      );
    } else if (isInserting) {
      context.missing(_purposeMeta);
    }
    if (data.containsKey('interest_rate')) {
      context.handle(
        _interestRateMeta,
        interestRate.isAcceptableOrUnknown(
          data['interest_rate']!,
          _interestRateMeta,
        ),
      );
    }
    if (data.containsKey('application_date')) {
      context.handle(
        _applicationDateMeta,
        applicationDate.isAcceptableOrUnknown(
          data['application_date']!,
          _applicationDateMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LoanApplicationsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoanApplicationsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}client_id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      termMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}term_months'],
      )!,
      purpose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purpose'],
      )!,
      interestRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}interest_rate'],
      )!,
      applicationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}application_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $LoanApplicationsTableTable createAlias(String alias) {
    return $LoanApplicationsTableTable(attachedDatabase, alias);
  }
}

class LoanApplicationsTableData extends DataClass
    implements Insertable<LoanApplicationsTableData> {
  final int id;
  final int clientId;
  final double amount;
  final int termMonths;
  final String purpose;
  final double interestRate;
  final DateTime applicationDate;
  final String status;
  const LoanApplicationsTableData({
    required this.id,
    required this.clientId,
    required this.amount,
    required this.termMonths,
    required this.purpose,
    required this.interestRate,
    required this.applicationDate,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_id'] = Variable<int>(clientId);
    map['amount'] = Variable<double>(amount);
    map['term_months'] = Variable<int>(termMonths);
    map['purpose'] = Variable<String>(purpose);
    map['interest_rate'] = Variable<double>(interestRate);
    map['application_date'] = Variable<DateTime>(applicationDate);
    map['status'] = Variable<String>(status);
    return map;
  }

  LoanApplicationsTableCompanion toCompanion(bool nullToAbsent) {
    return LoanApplicationsTableCompanion(
      id: Value(id),
      clientId: Value(clientId),
      amount: Value(amount),
      termMonths: Value(termMonths),
      purpose: Value(purpose),
      interestRate: Value(interestRate),
      applicationDate: Value(applicationDate),
      status: Value(status),
    );
  }

  factory LoanApplicationsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoanApplicationsTableData(
      id: serializer.fromJson<int>(json['id']),
      clientId: serializer.fromJson<int>(json['clientId']),
      amount: serializer.fromJson<double>(json['amount']),
      termMonths: serializer.fromJson<int>(json['termMonths']),
      purpose: serializer.fromJson<String>(json['purpose']),
      interestRate: serializer.fromJson<double>(json['interestRate']),
      applicationDate: serializer.fromJson<DateTime>(json['applicationDate']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientId': serializer.toJson<int>(clientId),
      'amount': serializer.toJson<double>(amount),
      'termMonths': serializer.toJson<int>(termMonths),
      'purpose': serializer.toJson<String>(purpose),
      'interestRate': serializer.toJson<double>(interestRate),
      'applicationDate': serializer.toJson<DateTime>(applicationDate),
      'status': serializer.toJson<String>(status),
    };
  }

  LoanApplicationsTableData copyWith({
    int? id,
    int? clientId,
    double? amount,
    int? termMonths,
    String? purpose,
    double? interestRate,
    DateTime? applicationDate,
    String? status,
  }) => LoanApplicationsTableData(
    id: id ?? this.id,
    clientId: clientId ?? this.clientId,
    amount: amount ?? this.amount,
    termMonths: termMonths ?? this.termMonths,
    purpose: purpose ?? this.purpose,
    interestRate: interestRate ?? this.interestRate,
    applicationDate: applicationDate ?? this.applicationDate,
    status: status ?? this.status,
  );
  LoanApplicationsTableData copyWithCompanion(
    LoanApplicationsTableCompanion data,
  ) {
    return LoanApplicationsTableData(
      id: data.id.present ? data.id.value : this.id,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      amount: data.amount.present ? data.amount.value : this.amount,
      termMonths: data.termMonths.present
          ? data.termMonths.value
          : this.termMonths,
      purpose: data.purpose.present ? data.purpose.value : this.purpose,
      interestRate: data.interestRate.present
          ? data.interestRate.value
          : this.interestRate,
      applicationDate: data.applicationDate.present
          ? data.applicationDate.value
          : this.applicationDate,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoanApplicationsTableData(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('amount: $amount, ')
          ..write('termMonths: $termMonths, ')
          ..write('purpose: $purpose, ')
          ..write('interestRate: $interestRate, ')
          ..write('applicationDate: $applicationDate, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clientId,
    amount,
    termMonths,
    purpose,
    interestRate,
    applicationDate,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoanApplicationsTableData &&
          other.id == this.id &&
          other.clientId == this.clientId &&
          other.amount == this.amount &&
          other.termMonths == this.termMonths &&
          other.purpose == this.purpose &&
          other.interestRate == this.interestRate &&
          other.applicationDate == this.applicationDate &&
          other.status == this.status);
}

class LoanApplicationsTableCompanion
    extends UpdateCompanion<LoanApplicationsTableData> {
  final Value<int> id;
  final Value<int> clientId;
  final Value<double> amount;
  final Value<int> termMonths;
  final Value<String> purpose;
  final Value<double> interestRate;
  final Value<DateTime> applicationDate;
  final Value<String> status;
  const LoanApplicationsTableCompanion({
    this.id = const Value.absent(),
    this.clientId = const Value.absent(),
    this.amount = const Value.absent(),
    this.termMonths = const Value.absent(),
    this.purpose = const Value.absent(),
    this.interestRate = const Value.absent(),
    this.applicationDate = const Value.absent(),
    this.status = const Value.absent(),
  });
  LoanApplicationsTableCompanion.insert({
    this.id = const Value.absent(),
    required int clientId,
    required double amount,
    required int termMonths,
    required String purpose,
    this.interestRate = const Value.absent(),
    this.applicationDate = const Value.absent(),
    this.status = const Value.absent(),
  }) : clientId = Value(clientId),
       amount = Value(amount),
       termMonths = Value(termMonths),
       purpose = Value(purpose);
  static Insertable<LoanApplicationsTableData> custom({
    Expression<int>? id,
    Expression<int>? clientId,
    Expression<double>? amount,
    Expression<int>? termMonths,
    Expression<String>? purpose,
    Expression<double>? interestRate,
    Expression<DateTime>? applicationDate,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientId != null) 'client_id': clientId,
      if (amount != null) 'amount': amount,
      if (termMonths != null) 'term_months': termMonths,
      if (purpose != null) 'purpose': purpose,
      if (interestRate != null) 'interest_rate': interestRate,
      if (applicationDate != null) 'application_date': applicationDate,
      if (status != null) 'status': status,
    });
  }

  LoanApplicationsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? clientId,
    Value<double>? amount,
    Value<int>? termMonths,
    Value<String>? purpose,
    Value<double>? interestRate,
    Value<DateTime>? applicationDate,
    Value<String>? status,
  }) {
    return LoanApplicationsTableCompanion(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      amount: amount ?? this.amount,
      termMonths: termMonths ?? this.termMonths,
      purpose: purpose ?? this.purpose,
      interestRate: interestRate ?? this.interestRate,
      applicationDate: applicationDate ?? this.applicationDate,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (termMonths.present) {
      map['term_months'] = Variable<int>(termMonths.value);
    }
    if (purpose.present) {
      map['purpose'] = Variable<String>(purpose.value);
    }
    if (interestRate.present) {
      map['interest_rate'] = Variable<double>(interestRate.value);
    }
    if (applicationDate.present) {
      map['application_date'] = Variable<DateTime>(applicationDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoanApplicationsTableCompanion(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('amount: $amount, ')
          ..write('termMonths: $termMonths, ')
          ..write('purpose: $purpose, ')
          ..write('interestRate: $interestRate, ')
          ..write('applicationDate: $applicationDate, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $AssessmentsTableTable extends AssessmentsTable
    with TableInfo<$AssessmentsTableTable, AssessmentsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AssessmentsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _applicationIdMeta = const VerificationMeta(
    'applicationId',
  );
  @override
  late final GeneratedColumn<int> applicationId = GeneratedColumn<int>(
    'application_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES loan_applications (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _modelTypeMeta = const VerificationMeta(
    'modelType',
  );
  @override
  late final GeneratedColumn<String> modelType = GeneratedColumn<String>(
    'model_type',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _riskProbabilityMeta = const VerificationMeta(
    'riskProbability',
  );
  @override
  late final GeneratedColumn<double> riskProbability = GeneratedColumn<double>(
    'risk_probability',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _riskScoreMeta = const VerificationMeta(
    'riskScore',
  );
  @override
  late final GeneratedColumn<int> riskScore = GeneratedColumn<int>(
    'risk_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _riskCategoryMeta = const VerificationMeta(
    'riskCategory',
  );
  @override
  late final GeneratedColumn<String> riskCategory = GeneratedColumn<String>(
    'risk_category',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _decisionMeta = const VerificationMeta(
    'decision',
  );
  @override
  late final GeneratedColumn<String> decision = GeneratedColumn<String>(
    'decision',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
    'confidence',
    aliasedName,
    false,
    type: DriftSqlType.double,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    applicationId,
    modelType,
    riskProbability,
    riskScore,
    riskCategory,
    decision,
    confidence,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'assessments';
  @override
  VerificationContext validateIntegrity(
    Insertable<AssessmentsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('application_id')) {
      context.handle(
        _applicationIdMeta,
        applicationId.isAcceptableOrUnknown(
          data['application_id']!,
          _applicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_applicationIdMeta);
    }
    if (data.containsKey('model_type')) {
      context.handle(
        _modelTypeMeta,
        modelType.isAcceptableOrUnknown(data['model_type']!, _modelTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_modelTypeMeta);
    }
    if (data.containsKey('risk_probability')) {
      context.handle(
        _riskProbabilityMeta,
        riskProbability.isAcceptableOrUnknown(
          data['risk_probability']!,
          _riskProbabilityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_riskProbabilityMeta);
    }
    if (data.containsKey('risk_score')) {
      context.handle(
        _riskScoreMeta,
        riskScore.isAcceptableOrUnknown(data['risk_score']!, _riskScoreMeta),
      );
    } else if (isInserting) {
      context.missing(_riskScoreMeta);
    }
    if (data.containsKey('risk_category')) {
      context.handle(
        _riskCategoryMeta,
        riskCategory.isAcceptableOrUnknown(
          data['risk_category']!,
          _riskCategoryMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_riskCategoryMeta);
    }
    if (data.containsKey('decision')) {
      context.handle(
        _decisionMeta,
        decision.isAcceptableOrUnknown(data['decision']!, _decisionMeta),
      );
    } else if (isInserting) {
      context.missing(_decisionMeta);
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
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
  AssessmentsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AssessmentsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      applicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}application_id'],
      )!,
      modelType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_type'],
      )!,
      riskProbability: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}risk_probability'],
      )!,
      riskScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}risk_score'],
      )!,
      riskCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}risk_category'],
      )!,
      decision: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}decision'],
      )!,
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AssessmentsTableTable createAlias(String alias) {
    return $AssessmentsTableTable(attachedDatabase, alias);
  }
}

class AssessmentsTableData extends DataClass
    implements Insertable<AssessmentsTableData> {
  final int id;
  final int applicationId;
  final String modelType;
  final double riskProbability;
  final int riskScore;
  final String riskCategory;
  final String decision;
  final double confidence;
  final DateTime createdAt;
  const AssessmentsTableData({
    required this.id,
    required this.applicationId,
    required this.modelType,
    required this.riskProbability,
    required this.riskScore,
    required this.riskCategory,
    required this.decision,
    required this.confidence,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['application_id'] = Variable<int>(applicationId);
    map['model_type'] = Variable<String>(modelType);
    map['risk_probability'] = Variable<double>(riskProbability);
    map['risk_score'] = Variable<int>(riskScore);
    map['risk_category'] = Variable<String>(riskCategory);
    map['decision'] = Variable<String>(decision);
    map['confidence'] = Variable<double>(confidence);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AssessmentsTableCompanion toCompanion(bool nullToAbsent) {
    return AssessmentsTableCompanion(
      id: Value(id),
      applicationId: Value(applicationId),
      modelType: Value(modelType),
      riskProbability: Value(riskProbability),
      riskScore: Value(riskScore),
      riskCategory: Value(riskCategory),
      decision: Value(decision),
      confidence: Value(confidence),
      createdAt: Value(createdAt),
    );
  }

  factory AssessmentsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AssessmentsTableData(
      id: serializer.fromJson<int>(json['id']),
      applicationId: serializer.fromJson<int>(json['applicationId']),
      modelType: serializer.fromJson<String>(json['modelType']),
      riskProbability: serializer.fromJson<double>(json['riskProbability']),
      riskScore: serializer.fromJson<int>(json['riskScore']),
      riskCategory: serializer.fromJson<String>(json['riskCategory']),
      decision: serializer.fromJson<String>(json['decision']),
      confidence: serializer.fromJson<double>(json['confidence']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'applicationId': serializer.toJson<int>(applicationId),
      'modelType': serializer.toJson<String>(modelType),
      'riskProbability': serializer.toJson<double>(riskProbability),
      'riskScore': serializer.toJson<int>(riskScore),
      'riskCategory': serializer.toJson<String>(riskCategory),
      'decision': serializer.toJson<String>(decision),
      'confidence': serializer.toJson<double>(confidence),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AssessmentsTableData copyWith({
    int? id,
    int? applicationId,
    String? modelType,
    double? riskProbability,
    int? riskScore,
    String? riskCategory,
    String? decision,
    double? confidence,
    DateTime? createdAt,
  }) => AssessmentsTableData(
    id: id ?? this.id,
    applicationId: applicationId ?? this.applicationId,
    modelType: modelType ?? this.modelType,
    riskProbability: riskProbability ?? this.riskProbability,
    riskScore: riskScore ?? this.riskScore,
    riskCategory: riskCategory ?? this.riskCategory,
    decision: decision ?? this.decision,
    confidence: confidence ?? this.confidence,
    createdAt: createdAt ?? this.createdAt,
  );
  AssessmentsTableData copyWithCompanion(AssessmentsTableCompanion data) {
    return AssessmentsTableData(
      id: data.id.present ? data.id.value : this.id,
      applicationId: data.applicationId.present
          ? data.applicationId.value
          : this.applicationId,
      modelType: data.modelType.present ? data.modelType.value : this.modelType,
      riskProbability: data.riskProbability.present
          ? data.riskProbability.value
          : this.riskProbability,
      riskScore: data.riskScore.present ? data.riskScore.value : this.riskScore,
      riskCategory: data.riskCategory.present
          ? data.riskCategory.value
          : this.riskCategory,
      decision: data.decision.present ? data.decision.value : this.decision,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AssessmentsTableData(')
          ..write('id: $id, ')
          ..write('applicationId: $applicationId, ')
          ..write('modelType: $modelType, ')
          ..write('riskProbability: $riskProbability, ')
          ..write('riskScore: $riskScore, ')
          ..write('riskCategory: $riskCategory, ')
          ..write('decision: $decision, ')
          ..write('confidence: $confidence, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    applicationId,
    modelType,
    riskProbability,
    riskScore,
    riskCategory,
    decision,
    confidence,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AssessmentsTableData &&
          other.id == this.id &&
          other.applicationId == this.applicationId &&
          other.modelType == this.modelType &&
          other.riskProbability == this.riskProbability &&
          other.riskScore == this.riskScore &&
          other.riskCategory == this.riskCategory &&
          other.decision == this.decision &&
          other.confidence == this.confidence &&
          other.createdAt == this.createdAt);
}

class AssessmentsTableCompanion extends UpdateCompanion<AssessmentsTableData> {
  final Value<int> id;
  final Value<int> applicationId;
  final Value<String> modelType;
  final Value<double> riskProbability;
  final Value<int> riskScore;
  final Value<String> riskCategory;
  final Value<String> decision;
  final Value<double> confidence;
  final Value<DateTime> createdAt;
  const AssessmentsTableCompanion({
    this.id = const Value.absent(),
    this.applicationId = const Value.absent(),
    this.modelType = const Value.absent(),
    this.riskProbability = const Value.absent(),
    this.riskScore = const Value.absent(),
    this.riskCategory = const Value.absent(),
    this.decision = const Value.absent(),
    this.confidence = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AssessmentsTableCompanion.insert({
    this.id = const Value.absent(),
    required int applicationId,
    required String modelType,
    required double riskProbability,
    required int riskScore,
    required String riskCategory,
    required String decision,
    this.confidence = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : applicationId = Value(applicationId),
       modelType = Value(modelType),
       riskProbability = Value(riskProbability),
       riskScore = Value(riskScore),
       riskCategory = Value(riskCategory),
       decision = Value(decision);
  static Insertable<AssessmentsTableData> custom({
    Expression<int>? id,
    Expression<int>? applicationId,
    Expression<String>? modelType,
    Expression<double>? riskProbability,
    Expression<int>? riskScore,
    Expression<String>? riskCategory,
    Expression<String>? decision,
    Expression<double>? confidence,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (applicationId != null) 'application_id': applicationId,
      if (modelType != null) 'model_type': modelType,
      if (riskProbability != null) 'risk_probability': riskProbability,
      if (riskScore != null) 'risk_score': riskScore,
      if (riskCategory != null) 'risk_category': riskCategory,
      if (decision != null) 'decision': decision,
      if (confidence != null) 'confidence': confidence,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AssessmentsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? applicationId,
    Value<String>? modelType,
    Value<double>? riskProbability,
    Value<int>? riskScore,
    Value<String>? riskCategory,
    Value<String>? decision,
    Value<double>? confidence,
    Value<DateTime>? createdAt,
  }) {
    return AssessmentsTableCompanion(
      id: id ?? this.id,
      applicationId: applicationId ?? this.applicationId,
      modelType: modelType ?? this.modelType,
      riskProbability: riskProbability ?? this.riskProbability,
      riskScore: riskScore ?? this.riskScore,
      riskCategory: riskCategory ?? this.riskCategory,
      decision: decision ?? this.decision,
      confidence: confidence ?? this.confidence,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (applicationId.present) {
      map['application_id'] = Variable<int>(applicationId.value);
    }
    if (modelType.present) {
      map['model_type'] = Variable<String>(modelType.value);
    }
    if (riskProbability.present) {
      map['risk_probability'] = Variable<double>(riskProbability.value);
    }
    if (riskScore.present) {
      map['risk_score'] = Variable<int>(riskScore.value);
    }
    if (riskCategory.present) {
      map['risk_category'] = Variable<String>(riskCategory.value);
    }
    if (decision.present) {
      map['decision'] = Variable<String>(decision.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AssessmentsTableCompanion(')
          ..write('id: $id, ')
          ..write('applicationId: $applicationId, ')
          ..write('modelType: $modelType, ')
          ..write('riskProbability: $riskProbability, ')
          ..write('riskScore: $riskScore, ')
          ..write('riskCategory: $riskCategory, ')
          ..write('decision: $decision, ')
          ..write('confidence: $confidence, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AssessmentFactorsTableTable extends AssessmentFactorsTable
    with TableInfo<$AssessmentFactorsTableTable, AssessmentFactorsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AssessmentFactorsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _assessmentIdMeta = const VerificationMeta(
    'assessmentId',
  );
  @override
  late final GeneratedColumn<int> assessmentId = GeneratedColumn<int>(
    'assessment_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES assessments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _factorNameMeta = const VerificationMeta(
    'factorName',
  );
  @override
  late final GeneratedColumn<String> factorName = GeneratedColumn<String>(
    'factor_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _factorValueMeta = const VerificationMeta(
    'factorValue',
  );
  @override
  late final GeneratedColumn<double> factorValue = GeneratedColumn<double>(
    'factor_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _impactWeightMeta = const VerificationMeta(
    'impactWeight',
  );
  @override
  late final GeneratedColumn<double> impactWeight = GeneratedColumn<double>(
    'impact_weight',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _directionMeta = const VerificationMeta(
    'direction',
  );
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
    'direction',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 5,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    assessmentId,
    factorName,
    factorValue,
    impactWeight,
    direction,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'assessment_factors';
  @override
  VerificationContext validateIntegrity(
    Insertable<AssessmentFactorsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('assessment_id')) {
      context.handle(
        _assessmentIdMeta,
        assessmentId.isAcceptableOrUnknown(
          data['assessment_id']!,
          _assessmentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_assessmentIdMeta);
    }
    if (data.containsKey('factor_name')) {
      context.handle(
        _factorNameMeta,
        factorName.isAcceptableOrUnknown(data['factor_name']!, _factorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_factorNameMeta);
    }
    if (data.containsKey('factor_value')) {
      context.handle(
        _factorValueMeta,
        factorValue.isAcceptableOrUnknown(
          data['factor_value']!,
          _factorValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_factorValueMeta);
    }
    if (data.containsKey('impact_weight')) {
      context.handle(
        _impactWeightMeta,
        impactWeight.isAcceptableOrUnknown(
          data['impact_weight']!,
          _impactWeightMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_impactWeightMeta);
    }
    if (data.containsKey('direction')) {
      context.handle(
        _directionMeta,
        direction.isAcceptableOrUnknown(data['direction']!, _directionMeta),
      );
    } else if (isInserting) {
      context.missing(_directionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AssessmentFactorsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AssessmentFactorsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      assessmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}assessment_id'],
      )!,
      factorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}factor_name'],
      )!,
      factorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}factor_value'],
      )!,
      impactWeight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}impact_weight'],
      )!,
      direction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direction'],
      )!,
    );
  }

  @override
  $AssessmentFactorsTableTable createAlias(String alias) {
    return $AssessmentFactorsTableTable(attachedDatabase, alias);
  }
}

class AssessmentFactorsTableData extends DataClass
    implements Insertable<AssessmentFactorsTableData> {
  final int id;
  final int assessmentId;
  final String factorName;
  final double factorValue;
  final double impactWeight;
  final String direction;
  const AssessmentFactorsTableData({
    required this.id,
    required this.assessmentId,
    required this.factorName,
    required this.factorValue,
    required this.impactWeight,
    required this.direction,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['assessment_id'] = Variable<int>(assessmentId);
    map['factor_name'] = Variable<String>(factorName);
    map['factor_value'] = Variable<double>(factorValue);
    map['impact_weight'] = Variable<double>(impactWeight);
    map['direction'] = Variable<String>(direction);
    return map;
  }

  AssessmentFactorsTableCompanion toCompanion(bool nullToAbsent) {
    return AssessmentFactorsTableCompanion(
      id: Value(id),
      assessmentId: Value(assessmentId),
      factorName: Value(factorName),
      factorValue: Value(factorValue),
      impactWeight: Value(impactWeight),
      direction: Value(direction),
    );
  }

  factory AssessmentFactorsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AssessmentFactorsTableData(
      id: serializer.fromJson<int>(json['id']),
      assessmentId: serializer.fromJson<int>(json['assessmentId']),
      factorName: serializer.fromJson<String>(json['factorName']),
      factorValue: serializer.fromJson<double>(json['factorValue']),
      impactWeight: serializer.fromJson<double>(json['impactWeight']),
      direction: serializer.fromJson<String>(json['direction']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'assessmentId': serializer.toJson<int>(assessmentId),
      'factorName': serializer.toJson<String>(factorName),
      'factorValue': serializer.toJson<double>(factorValue),
      'impactWeight': serializer.toJson<double>(impactWeight),
      'direction': serializer.toJson<String>(direction),
    };
  }

  AssessmentFactorsTableData copyWith({
    int? id,
    int? assessmentId,
    String? factorName,
    double? factorValue,
    double? impactWeight,
    String? direction,
  }) => AssessmentFactorsTableData(
    id: id ?? this.id,
    assessmentId: assessmentId ?? this.assessmentId,
    factorName: factorName ?? this.factorName,
    factorValue: factorValue ?? this.factorValue,
    impactWeight: impactWeight ?? this.impactWeight,
    direction: direction ?? this.direction,
  );
  AssessmentFactorsTableData copyWithCompanion(
    AssessmentFactorsTableCompanion data,
  ) {
    return AssessmentFactorsTableData(
      id: data.id.present ? data.id.value : this.id,
      assessmentId: data.assessmentId.present
          ? data.assessmentId.value
          : this.assessmentId,
      factorName: data.factorName.present
          ? data.factorName.value
          : this.factorName,
      factorValue: data.factorValue.present
          ? data.factorValue.value
          : this.factorValue,
      impactWeight: data.impactWeight.present
          ? data.impactWeight.value
          : this.impactWeight,
      direction: data.direction.present ? data.direction.value : this.direction,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AssessmentFactorsTableData(')
          ..write('id: $id, ')
          ..write('assessmentId: $assessmentId, ')
          ..write('factorName: $factorName, ')
          ..write('factorValue: $factorValue, ')
          ..write('impactWeight: $impactWeight, ')
          ..write('direction: $direction')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    assessmentId,
    factorName,
    factorValue,
    impactWeight,
    direction,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AssessmentFactorsTableData &&
          other.id == this.id &&
          other.assessmentId == this.assessmentId &&
          other.factorName == this.factorName &&
          other.factorValue == this.factorValue &&
          other.impactWeight == this.impactWeight &&
          other.direction == this.direction);
}

class AssessmentFactorsTableCompanion
    extends UpdateCompanion<AssessmentFactorsTableData> {
  final Value<int> id;
  final Value<int> assessmentId;
  final Value<String> factorName;
  final Value<double> factorValue;
  final Value<double> impactWeight;
  final Value<String> direction;
  const AssessmentFactorsTableCompanion({
    this.id = const Value.absent(),
    this.assessmentId = const Value.absent(),
    this.factorName = const Value.absent(),
    this.factorValue = const Value.absent(),
    this.impactWeight = const Value.absent(),
    this.direction = const Value.absent(),
  });
  AssessmentFactorsTableCompanion.insert({
    this.id = const Value.absent(),
    required int assessmentId,
    required String factorName,
    required double factorValue,
    required double impactWeight,
    required String direction,
  }) : assessmentId = Value(assessmentId),
       factorName = Value(factorName),
       factorValue = Value(factorValue),
       impactWeight = Value(impactWeight),
       direction = Value(direction);
  static Insertable<AssessmentFactorsTableData> custom({
    Expression<int>? id,
    Expression<int>? assessmentId,
    Expression<String>? factorName,
    Expression<double>? factorValue,
    Expression<double>? impactWeight,
    Expression<String>? direction,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (assessmentId != null) 'assessment_id': assessmentId,
      if (factorName != null) 'factor_name': factorName,
      if (factorValue != null) 'factor_value': factorValue,
      if (impactWeight != null) 'impact_weight': impactWeight,
      if (direction != null) 'direction': direction,
    });
  }

  AssessmentFactorsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? assessmentId,
    Value<String>? factorName,
    Value<double>? factorValue,
    Value<double>? impactWeight,
    Value<String>? direction,
  }) {
    return AssessmentFactorsTableCompanion(
      id: id ?? this.id,
      assessmentId: assessmentId ?? this.assessmentId,
      factorName: factorName ?? this.factorName,
      factorValue: factorValue ?? this.factorValue,
      impactWeight: impactWeight ?? this.impactWeight,
      direction: direction ?? this.direction,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (assessmentId.present) {
      map['assessment_id'] = Variable<int>(assessmentId.value);
    }
    if (factorName.present) {
      map['factor_name'] = Variable<String>(factorName.value);
    }
    if (factorValue.present) {
      map['factor_value'] = Variable<double>(factorValue.value);
    }
    if (impactWeight.present) {
      map['impact_weight'] = Variable<double>(impactWeight.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AssessmentFactorsTableCompanion(')
          ..write('id: $id, ')
          ..write('assessmentId: $assessmentId, ')
          ..write('factorName: $factorName, ')
          ..write('factorValue: $factorValue, ')
          ..write('impactWeight: $impactWeight, ')
          ..write('direction: $direction')
          ..write(')'))
        .toString();
  }
}

class $RecommendationsTableTable extends RecommendationsTable
    with TableInfo<$RecommendationsTableTable, RecommendationsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecommendationsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _assessmentIdMeta = const VerificationMeta(
    'assessmentId',
  );
  @override
  late final GeneratedColumn<int> assessmentId = GeneratedColumn<int>(
    'assessment_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES assessments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _recommendationTextMeta =
      const VerificationMeta('recommendationText');
  @override
  late final GeneratedColumn<String> recommendationText =
      GeneratedColumn<String>(
        'recommendation_text',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _mitigationMeasureMeta = const VerificationMeta(
    'mitigationMeasure',
  );
  @override
  late final GeneratedColumn<String> mitigationMeasure =
      GeneratedColumn<String>(
        'mitigation_measure',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    assessmentId,
    recommendationText,
    mitigationMeasure,
    priority,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recommendations';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecommendationsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('assessment_id')) {
      context.handle(
        _assessmentIdMeta,
        assessmentId.isAcceptableOrUnknown(
          data['assessment_id']!,
          _assessmentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_assessmentIdMeta);
    }
    if (data.containsKey('recommendation_text')) {
      context.handle(
        _recommendationTextMeta,
        recommendationText.isAcceptableOrUnknown(
          data['recommendation_text']!,
          _recommendationTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recommendationTextMeta);
    }
    if (data.containsKey('mitigation_measure')) {
      context.handle(
        _mitigationMeasureMeta,
        mitigationMeasure.isAcceptableOrUnknown(
          data['mitigation_measure']!,
          _mitigationMeasureMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mitigationMeasureMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecommendationsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecommendationsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      assessmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}assessment_id'],
      )!,
      recommendationText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recommendation_text'],
      )!,
      mitigationMeasure: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mitigation_measure'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
    );
  }

  @override
  $RecommendationsTableTable createAlias(String alias) {
    return $RecommendationsTableTable(attachedDatabase, alias);
  }
}

class RecommendationsTableData extends DataClass
    implements Insertable<RecommendationsTableData> {
  final int id;
  final int assessmentId;
  final String recommendationText;
  final String mitigationMeasure;
  final int priority;
  const RecommendationsTableData({
    required this.id,
    required this.assessmentId,
    required this.recommendationText,
    required this.mitigationMeasure,
    required this.priority,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['assessment_id'] = Variable<int>(assessmentId);
    map['recommendation_text'] = Variable<String>(recommendationText);
    map['mitigation_measure'] = Variable<String>(mitigationMeasure);
    map['priority'] = Variable<int>(priority);
    return map;
  }

  RecommendationsTableCompanion toCompanion(bool nullToAbsent) {
    return RecommendationsTableCompanion(
      id: Value(id),
      assessmentId: Value(assessmentId),
      recommendationText: Value(recommendationText),
      mitigationMeasure: Value(mitigationMeasure),
      priority: Value(priority),
    );
  }

  factory RecommendationsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecommendationsTableData(
      id: serializer.fromJson<int>(json['id']),
      assessmentId: serializer.fromJson<int>(json['assessmentId']),
      recommendationText: serializer.fromJson<String>(
        json['recommendationText'],
      ),
      mitigationMeasure: serializer.fromJson<String>(json['mitigationMeasure']),
      priority: serializer.fromJson<int>(json['priority']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'assessmentId': serializer.toJson<int>(assessmentId),
      'recommendationText': serializer.toJson<String>(recommendationText),
      'mitigationMeasure': serializer.toJson<String>(mitigationMeasure),
      'priority': serializer.toJson<int>(priority),
    };
  }

  RecommendationsTableData copyWith({
    int? id,
    int? assessmentId,
    String? recommendationText,
    String? mitigationMeasure,
    int? priority,
  }) => RecommendationsTableData(
    id: id ?? this.id,
    assessmentId: assessmentId ?? this.assessmentId,
    recommendationText: recommendationText ?? this.recommendationText,
    mitigationMeasure: mitigationMeasure ?? this.mitigationMeasure,
    priority: priority ?? this.priority,
  );
  RecommendationsTableData copyWithCompanion(
    RecommendationsTableCompanion data,
  ) {
    return RecommendationsTableData(
      id: data.id.present ? data.id.value : this.id,
      assessmentId: data.assessmentId.present
          ? data.assessmentId.value
          : this.assessmentId,
      recommendationText: data.recommendationText.present
          ? data.recommendationText.value
          : this.recommendationText,
      mitigationMeasure: data.mitigationMeasure.present
          ? data.mitigationMeasure.value
          : this.mitigationMeasure,
      priority: data.priority.present ? data.priority.value : this.priority,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationsTableData(')
          ..write('id: $id, ')
          ..write('assessmentId: $assessmentId, ')
          ..write('recommendationText: $recommendationText, ')
          ..write('mitigationMeasure: $mitigationMeasure, ')
          ..write('priority: $priority')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    assessmentId,
    recommendationText,
    mitigationMeasure,
    priority,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecommendationsTableData &&
          other.id == this.id &&
          other.assessmentId == this.assessmentId &&
          other.recommendationText == this.recommendationText &&
          other.mitigationMeasure == this.mitigationMeasure &&
          other.priority == this.priority);
}

class RecommendationsTableCompanion
    extends UpdateCompanion<RecommendationsTableData> {
  final Value<int> id;
  final Value<int> assessmentId;
  final Value<String> recommendationText;
  final Value<String> mitigationMeasure;
  final Value<int> priority;
  const RecommendationsTableCompanion({
    this.id = const Value.absent(),
    this.assessmentId = const Value.absent(),
    this.recommendationText = const Value.absent(),
    this.mitigationMeasure = const Value.absent(),
    this.priority = const Value.absent(),
  });
  RecommendationsTableCompanion.insert({
    this.id = const Value.absent(),
    required int assessmentId,
    required String recommendationText,
    required String mitigationMeasure,
    this.priority = const Value.absent(),
  }) : assessmentId = Value(assessmentId),
       recommendationText = Value(recommendationText),
       mitigationMeasure = Value(mitigationMeasure);
  static Insertable<RecommendationsTableData> custom({
    Expression<int>? id,
    Expression<int>? assessmentId,
    Expression<String>? recommendationText,
    Expression<String>? mitigationMeasure,
    Expression<int>? priority,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (assessmentId != null) 'assessment_id': assessmentId,
      if (recommendationText != null) 'recommendation_text': recommendationText,
      if (mitigationMeasure != null) 'mitigation_measure': mitigationMeasure,
      if (priority != null) 'priority': priority,
    });
  }

  RecommendationsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? assessmentId,
    Value<String>? recommendationText,
    Value<String>? mitigationMeasure,
    Value<int>? priority,
  }) {
    return RecommendationsTableCompanion(
      id: id ?? this.id,
      assessmentId: assessmentId ?? this.assessmentId,
      recommendationText: recommendationText ?? this.recommendationText,
      mitigationMeasure: mitigationMeasure ?? this.mitigationMeasure,
      priority: priority ?? this.priority,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (assessmentId.present) {
      map['assessment_id'] = Variable<int>(assessmentId.value);
    }
    if (recommendationText.present) {
      map['recommendation_text'] = Variable<String>(recommendationText.value);
    }
    if (mitigationMeasure.present) {
      map['mitigation_measure'] = Variable<String>(mitigationMeasure.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationsTableCompanion(')
          ..write('id: $id, ')
          ..write('assessmentId: $assessmentId, ')
          ..write('recommendationText: $recommendationText, ')
          ..write('mitigationMeasure: $mitigationMeasure, ')
          ..write('priority: $priority')
          ..write(')'))
        .toString();
  }
}

class $ModelMetadataTableTable extends ModelMetadataTable
    with TableInfo<$ModelMetadataTableTable, ModelMetadataTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModelMetadataTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _modelTypeMeta = const VerificationMeta(
    'modelType',
  );
  @override
  late final GeneratedColumn<String> modelType = GeneratedColumn<String>(
    'model_type',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<String> version = GeneratedColumn<String>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('1.0.0'),
  );
  static const VerificationMeta _accuracyMeta = const VerificationMeta(
    'accuracy',
  );
  @override
  late final GeneratedColumn<double> accuracy = GeneratedColumn<double>(
    'accuracy',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _precisionMeta = const VerificationMeta(
    'precision',
  );
  @override
  late final GeneratedColumn<double> precision = GeneratedColumn<double>(
    'precision',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _recallMeta = const VerificationMeta('recall');
  @override
  late final GeneratedColumn<double> recall = GeneratedColumn<double>(
    'recall',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _f1Meta = const VerificationMeta('f1');
  @override
  late final GeneratedColumn<double> f1 = GeneratedColumn<double>(
    'f1',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _rocAucMeta = const VerificationMeta('rocAuc');
  @override
  late final GeneratedColumn<double> rocAuc = GeneratedColumn<double>(
    'roc_auc',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _trainedAtMeta = const VerificationMeta(
    'trainedAt',
  );
  @override
  late final GeneratedColumn<DateTime> trainedAt = GeneratedColumn<DateTime>(
    'trained_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _featuresCountMeta = const VerificationMeta(
    'featuresCount',
  );
  @override
  late final GeneratedColumn<int> featuresCount = GeneratedColumn<int>(
    'features_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    modelType,
    version,
    accuracy,
    precision,
    recall,
    f1,
    rocAuc,
    trainedAt,
    featuresCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'model_metadata';
  @override
  VerificationContext validateIntegrity(
    Insertable<ModelMetadataTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('model_type')) {
      context.handle(
        _modelTypeMeta,
        modelType.isAcceptableOrUnknown(data['model_type']!, _modelTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_modelTypeMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('accuracy')) {
      context.handle(
        _accuracyMeta,
        accuracy.isAcceptableOrUnknown(data['accuracy']!, _accuracyMeta),
      );
    }
    if (data.containsKey('precision')) {
      context.handle(
        _precisionMeta,
        precision.isAcceptableOrUnknown(data['precision']!, _precisionMeta),
      );
    }
    if (data.containsKey('recall')) {
      context.handle(
        _recallMeta,
        recall.isAcceptableOrUnknown(data['recall']!, _recallMeta),
      );
    }
    if (data.containsKey('f1')) {
      context.handle(_f1Meta, f1.isAcceptableOrUnknown(data['f1']!, _f1Meta));
    }
    if (data.containsKey('roc_auc')) {
      context.handle(
        _rocAucMeta,
        rocAuc.isAcceptableOrUnknown(data['roc_auc']!, _rocAucMeta),
      );
    }
    if (data.containsKey('trained_at')) {
      context.handle(
        _trainedAtMeta,
        trainedAt.isAcceptableOrUnknown(data['trained_at']!, _trainedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_trainedAtMeta);
    }
    if (data.containsKey('features_count')) {
      context.handle(
        _featuresCountMeta,
        featuresCount.isAcceptableOrUnknown(
          data['features_count']!,
          _featuresCountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ModelMetadataTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ModelMetadataTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      modelType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_type'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}version'],
      )!,
      accuracy: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy'],
      )!,
      precision: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}precision'],
      )!,
      recall: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}recall'],
      )!,
      f1: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}f1'],
      )!,
      rocAuc: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}roc_auc'],
      )!,
      trainedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}trained_at'],
      )!,
      featuresCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}features_count'],
      )!,
    );
  }

  @override
  $ModelMetadataTableTable createAlias(String alias) {
    return $ModelMetadataTableTable(attachedDatabase, alias);
  }
}

class ModelMetadataTableData extends DataClass
    implements Insertable<ModelMetadataTableData> {
  final int id;
  final String modelType;
  final String version;
  final double accuracy;
  final double precision;
  final double recall;
  final double f1;
  final double rocAuc;
  final DateTime trainedAt;
  final int featuresCount;
  const ModelMetadataTableData({
    required this.id,
    required this.modelType,
    required this.version,
    required this.accuracy,
    required this.precision,
    required this.recall,
    required this.f1,
    required this.rocAuc,
    required this.trainedAt,
    required this.featuresCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['model_type'] = Variable<String>(modelType);
    map['version'] = Variable<String>(version);
    map['accuracy'] = Variable<double>(accuracy);
    map['precision'] = Variable<double>(precision);
    map['recall'] = Variable<double>(recall);
    map['f1'] = Variable<double>(f1);
    map['roc_auc'] = Variable<double>(rocAuc);
    map['trained_at'] = Variable<DateTime>(trainedAt);
    map['features_count'] = Variable<int>(featuresCount);
    return map;
  }

  ModelMetadataTableCompanion toCompanion(bool nullToAbsent) {
    return ModelMetadataTableCompanion(
      id: Value(id),
      modelType: Value(modelType),
      version: Value(version),
      accuracy: Value(accuracy),
      precision: Value(precision),
      recall: Value(recall),
      f1: Value(f1),
      rocAuc: Value(rocAuc),
      trainedAt: Value(trainedAt),
      featuresCount: Value(featuresCount),
    );
  }

  factory ModelMetadataTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ModelMetadataTableData(
      id: serializer.fromJson<int>(json['id']),
      modelType: serializer.fromJson<String>(json['modelType']),
      version: serializer.fromJson<String>(json['version']),
      accuracy: serializer.fromJson<double>(json['accuracy']),
      precision: serializer.fromJson<double>(json['precision']),
      recall: serializer.fromJson<double>(json['recall']),
      f1: serializer.fromJson<double>(json['f1']),
      rocAuc: serializer.fromJson<double>(json['rocAuc']),
      trainedAt: serializer.fromJson<DateTime>(json['trainedAt']),
      featuresCount: serializer.fromJson<int>(json['featuresCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'modelType': serializer.toJson<String>(modelType),
      'version': serializer.toJson<String>(version),
      'accuracy': serializer.toJson<double>(accuracy),
      'precision': serializer.toJson<double>(precision),
      'recall': serializer.toJson<double>(recall),
      'f1': serializer.toJson<double>(f1),
      'rocAuc': serializer.toJson<double>(rocAuc),
      'trainedAt': serializer.toJson<DateTime>(trainedAt),
      'featuresCount': serializer.toJson<int>(featuresCount),
    };
  }

  ModelMetadataTableData copyWith({
    int? id,
    String? modelType,
    String? version,
    double? accuracy,
    double? precision,
    double? recall,
    double? f1,
    double? rocAuc,
    DateTime? trainedAt,
    int? featuresCount,
  }) => ModelMetadataTableData(
    id: id ?? this.id,
    modelType: modelType ?? this.modelType,
    version: version ?? this.version,
    accuracy: accuracy ?? this.accuracy,
    precision: precision ?? this.precision,
    recall: recall ?? this.recall,
    f1: f1 ?? this.f1,
    rocAuc: rocAuc ?? this.rocAuc,
    trainedAt: trainedAt ?? this.trainedAt,
    featuresCount: featuresCount ?? this.featuresCount,
  );
  ModelMetadataTableData copyWithCompanion(ModelMetadataTableCompanion data) {
    return ModelMetadataTableData(
      id: data.id.present ? data.id.value : this.id,
      modelType: data.modelType.present ? data.modelType.value : this.modelType,
      version: data.version.present ? data.version.value : this.version,
      accuracy: data.accuracy.present ? data.accuracy.value : this.accuracy,
      precision: data.precision.present ? data.precision.value : this.precision,
      recall: data.recall.present ? data.recall.value : this.recall,
      f1: data.f1.present ? data.f1.value : this.f1,
      rocAuc: data.rocAuc.present ? data.rocAuc.value : this.rocAuc,
      trainedAt: data.trainedAt.present ? data.trainedAt.value : this.trainedAt,
      featuresCount: data.featuresCount.present
          ? data.featuresCount.value
          : this.featuresCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ModelMetadataTableData(')
          ..write('id: $id, ')
          ..write('modelType: $modelType, ')
          ..write('version: $version, ')
          ..write('accuracy: $accuracy, ')
          ..write('precision: $precision, ')
          ..write('recall: $recall, ')
          ..write('f1: $f1, ')
          ..write('rocAuc: $rocAuc, ')
          ..write('trainedAt: $trainedAt, ')
          ..write('featuresCount: $featuresCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    modelType,
    version,
    accuracy,
    precision,
    recall,
    f1,
    rocAuc,
    trainedAt,
    featuresCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ModelMetadataTableData &&
          other.id == this.id &&
          other.modelType == this.modelType &&
          other.version == this.version &&
          other.accuracy == this.accuracy &&
          other.precision == this.precision &&
          other.recall == this.recall &&
          other.f1 == this.f1 &&
          other.rocAuc == this.rocAuc &&
          other.trainedAt == this.trainedAt &&
          other.featuresCount == this.featuresCount);
}

class ModelMetadataTableCompanion
    extends UpdateCompanion<ModelMetadataTableData> {
  final Value<int> id;
  final Value<String> modelType;
  final Value<String> version;
  final Value<double> accuracy;
  final Value<double> precision;
  final Value<double> recall;
  final Value<double> f1;
  final Value<double> rocAuc;
  final Value<DateTime> trainedAt;
  final Value<int> featuresCount;
  const ModelMetadataTableCompanion({
    this.id = const Value.absent(),
    this.modelType = const Value.absent(),
    this.version = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.precision = const Value.absent(),
    this.recall = const Value.absent(),
    this.f1 = const Value.absent(),
    this.rocAuc = const Value.absent(),
    this.trainedAt = const Value.absent(),
    this.featuresCount = const Value.absent(),
  });
  ModelMetadataTableCompanion.insert({
    this.id = const Value.absent(),
    required String modelType,
    this.version = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.precision = const Value.absent(),
    this.recall = const Value.absent(),
    this.f1 = const Value.absent(),
    this.rocAuc = const Value.absent(),
    required DateTime trainedAt,
    this.featuresCount = const Value.absent(),
  }) : modelType = Value(modelType),
       trainedAt = Value(trainedAt);
  static Insertable<ModelMetadataTableData> custom({
    Expression<int>? id,
    Expression<String>? modelType,
    Expression<String>? version,
    Expression<double>? accuracy,
    Expression<double>? precision,
    Expression<double>? recall,
    Expression<double>? f1,
    Expression<double>? rocAuc,
    Expression<DateTime>? trainedAt,
    Expression<int>? featuresCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (modelType != null) 'model_type': modelType,
      if (version != null) 'version': version,
      if (accuracy != null) 'accuracy': accuracy,
      if (precision != null) 'precision': precision,
      if (recall != null) 'recall': recall,
      if (f1 != null) 'f1': f1,
      if (rocAuc != null) 'roc_auc': rocAuc,
      if (trainedAt != null) 'trained_at': trainedAt,
      if (featuresCount != null) 'features_count': featuresCount,
    });
  }

  ModelMetadataTableCompanion copyWith({
    Value<int>? id,
    Value<String>? modelType,
    Value<String>? version,
    Value<double>? accuracy,
    Value<double>? precision,
    Value<double>? recall,
    Value<double>? f1,
    Value<double>? rocAuc,
    Value<DateTime>? trainedAt,
    Value<int>? featuresCount,
  }) {
    return ModelMetadataTableCompanion(
      id: id ?? this.id,
      modelType: modelType ?? this.modelType,
      version: version ?? this.version,
      accuracy: accuracy ?? this.accuracy,
      precision: precision ?? this.precision,
      recall: recall ?? this.recall,
      f1: f1 ?? this.f1,
      rocAuc: rocAuc ?? this.rocAuc,
      trainedAt: trainedAt ?? this.trainedAt,
      featuresCount: featuresCount ?? this.featuresCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (modelType.present) {
      map['model_type'] = Variable<String>(modelType.value);
    }
    if (version.present) {
      map['version'] = Variable<String>(version.value);
    }
    if (accuracy.present) {
      map['accuracy'] = Variable<double>(accuracy.value);
    }
    if (precision.present) {
      map['precision'] = Variable<double>(precision.value);
    }
    if (recall.present) {
      map['recall'] = Variable<double>(recall.value);
    }
    if (f1.present) {
      map['f1'] = Variable<double>(f1.value);
    }
    if (rocAuc.present) {
      map['roc_auc'] = Variable<double>(rocAuc.value);
    }
    if (trainedAt.present) {
      map['trained_at'] = Variable<DateTime>(trainedAt.value);
    }
    if (featuresCount.present) {
      map['features_count'] = Variable<int>(featuresCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModelMetadataTableCompanion(')
          ..write('id: $id, ')
          ..write('modelType: $modelType, ')
          ..write('version: $version, ')
          ..write('accuracy: $accuracy, ')
          ..write('precision: $precision, ')
          ..write('recall: $recall, ')
          ..write('f1: $f1, ')
          ..write('rocAuc: $rocAuc, ')
          ..write('trainedAt: $trainedAt, ')
          ..write('featuresCount: $featuresCount')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ClientsTableTable clientsTable = $ClientsTableTable(this);
  late final $FinancialProfilesTableTable financialProfilesTable =
      $FinancialProfilesTableTable(this);
  late final $CreditHistoriesTableTable creditHistoriesTable =
      $CreditHistoriesTableTable(this);
  late final $LoanApplicationsTableTable loanApplicationsTable =
      $LoanApplicationsTableTable(this);
  late final $AssessmentsTableTable assessmentsTable = $AssessmentsTableTable(
    this,
  );
  late final $AssessmentFactorsTableTable assessmentFactorsTable =
      $AssessmentFactorsTableTable(this);
  late final $RecommendationsTableTable recommendationsTable =
      $RecommendationsTableTable(this);
  late final $ModelMetadataTableTable modelMetadataTable =
      $ModelMetadataTableTable(this);
  late final ClientsDao clientsDao = ClientsDao(this as AppDatabase);
  late final FinancialProfilesDao financialProfilesDao = FinancialProfilesDao(
    this as AppDatabase,
  );
  late final CreditHistoriesDao creditHistoriesDao = CreditHistoriesDao(
    this as AppDatabase,
  );
  late final LoanApplicationsDao loanApplicationsDao = LoanApplicationsDao(
    this as AppDatabase,
  );
  late final AssessmentsDao assessmentsDao = AssessmentsDao(
    this as AppDatabase,
  );
  late final ModelMetadataDao modelMetadataDao = ModelMetadataDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    clientsTable,
    financialProfilesTable,
    creditHistoriesTable,
    loanApplicationsTable,
    assessmentsTable,
    assessmentFactorsTable,
    recommendationsTable,
    modelMetadataTable,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'clients',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('financial_profiles', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'clients',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('credit_histories', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'clients',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('loan_applications', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'loan_applications',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('assessments', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'assessments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('assessment_factors', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'assessments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recommendations', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ClientsTableTableCreateCompanionBuilder =
    ClientsTableCompanion Function({
      Value<int> id,
      required String fullName,
      required DateTime birthDate,
      required String gender,
      required String maritalStatus,
      Value<int> dependentsCount,
      required String educationLevel,
      required String employmentStatus,
      Value<double> employmentYears,
      required String region,
      required String phone,
      Value<DateTime> createdAt,
    });
typedef $$ClientsTableTableUpdateCompanionBuilder =
    ClientsTableCompanion Function({
      Value<int> id,
      Value<String> fullName,
      Value<DateTime> birthDate,
      Value<String> gender,
      Value<String> maritalStatus,
      Value<int> dependentsCount,
      Value<String> educationLevel,
      Value<String> employmentStatus,
      Value<double> employmentYears,
      Value<String> region,
      Value<String> phone,
      Value<DateTime> createdAt,
    });

final class $$ClientsTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $ClientsTableTable, ClientsTableData> {
  $$ClientsTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $FinancialProfilesTableTable,
    List<FinancialProfilesTableData>
  >
  _financialProfilesTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.financialProfilesTable,
        aliasName: $_aliasNameGenerator(
          db.clientsTable.id,
          db.financialProfilesTable.clientId,
        ),
      );

  $$FinancialProfilesTableTableProcessedTableManager
  get financialProfilesTableRefs {
    final manager = $$FinancialProfilesTableTableTableManager(
      $_db,
      $_db.financialProfilesTable,
    ).filter((f) => f.clientId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _financialProfilesTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CreditHistoriesTableTable,
    List<CreditHistoriesTableData>
  >
  _creditHistoriesTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.creditHistoriesTable,
        aliasName: $_aliasNameGenerator(
          db.clientsTable.id,
          db.creditHistoriesTable.clientId,
        ),
      );

  $$CreditHistoriesTableTableProcessedTableManager
  get creditHistoriesTableRefs {
    final manager = $$CreditHistoriesTableTableTableManager(
      $_db,
      $_db.creditHistoriesTable,
    ).filter((f) => f.clientId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _creditHistoriesTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $LoanApplicationsTableTable,
    List<LoanApplicationsTableData>
  >
  _loanApplicationsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.loanApplicationsTable,
        aliasName: $_aliasNameGenerator(
          db.clientsTable.id,
          db.loanApplicationsTable.clientId,
        ),
      );

  $$LoanApplicationsTableTableProcessedTableManager
  get loanApplicationsTableRefs {
    final manager = $$LoanApplicationsTableTableTableManager(
      $_db,
      $_db.loanApplicationsTable,
    ).filter((f) => f.clientId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _loanApplicationsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ClientsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ClientsTableTable> {
  $$ClientsTableTableFilterComposer({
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

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get maritalStatus => $composableBuilder(
    column: $table.maritalStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dependentsCount => $composableBuilder(
    column: $table.dependentsCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get educationLevel => $composableBuilder(
    column: $table.educationLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get employmentStatus => $composableBuilder(
    column: $table.employmentStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get employmentYears => $composableBuilder(
    column: $table.employmentYears,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get region => $composableBuilder(
    column: $table.region,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> financialProfilesTableRefs(
    Expression<bool> Function($$FinancialProfilesTableTableFilterComposer f) f,
  ) {
    final $$FinancialProfilesTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.financialProfilesTable,
          getReferencedColumn: (t) => t.clientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FinancialProfilesTableTableFilterComposer(
                $db: $db,
                $table: $db.financialProfilesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> creditHistoriesTableRefs(
    Expression<bool> Function($$CreditHistoriesTableTableFilterComposer f) f,
  ) {
    final $$CreditHistoriesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.creditHistoriesTable,
      getReferencedColumn: (t) => t.clientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CreditHistoriesTableTableFilterComposer(
            $db: $db,
            $table: $db.creditHistoriesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> loanApplicationsTableRefs(
    Expression<bool> Function($$LoanApplicationsTableTableFilterComposer f) f,
  ) {
    final $$LoanApplicationsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.loanApplicationsTable,
          getReferencedColumn: (t) => t.clientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LoanApplicationsTableTableFilterComposer(
                $db: $db,
                $table: $db.loanApplicationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ClientsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientsTableTable> {
  $$ClientsTableTableOrderingComposer({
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

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get maritalStatus => $composableBuilder(
    column: $table.maritalStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dependentsCount => $composableBuilder(
    column: $table.dependentsCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get educationLevel => $composableBuilder(
    column: $table.educationLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get employmentStatus => $composableBuilder(
    column: $table.employmentStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get employmentYears => $composableBuilder(
    column: $table.employmentYears,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get region => $composableBuilder(
    column: $table.region,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClientsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientsTableTable> {
  $$ClientsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get maritalStatus => $composableBuilder(
    column: $table.maritalStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dependentsCount => $composableBuilder(
    column: $table.dependentsCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get educationLevel => $composableBuilder(
    column: $table.educationLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get employmentStatus => $composableBuilder(
    column: $table.employmentStatus,
    builder: (column) => column,
  );

  GeneratedColumn<double> get employmentYears => $composableBuilder(
    column: $table.employmentYears,
    builder: (column) => column,
  );

  GeneratedColumn<String> get region =>
      $composableBuilder(column: $table.region, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> financialProfilesTableRefs<T extends Object>(
    Expression<T> Function($$FinancialProfilesTableTableAnnotationComposer a) f,
  ) {
    final $$FinancialProfilesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.financialProfilesTable,
          getReferencedColumn: (t) => t.clientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FinancialProfilesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.financialProfilesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> creditHistoriesTableRefs<T extends Object>(
    Expression<T> Function($$CreditHistoriesTableTableAnnotationComposer a) f,
  ) {
    final $$CreditHistoriesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.creditHistoriesTable,
          getReferencedColumn: (t) => t.clientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CreditHistoriesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.creditHistoriesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> loanApplicationsTableRefs<T extends Object>(
    Expression<T> Function($$LoanApplicationsTableTableAnnotationComposer a) f,
  ) {
    final $$LoanApplicationsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.loanApplicationsTable,
          getReferencedColumn: (t) => t.clientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LoanApplicationsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.loanApplicationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ClientsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientsTableTable,
          ClientsTableData,
          $$ClientsTableTableFilterComposer,
          $$ClientsTableTableOrderingComposer,
          $$ClientsTableTableAnnotationComposer,
          $$ClientsTableTableCreateCompanionBuilder,
          $$ClientsTableTableUpdateCompanionBuilder,
          (ClientsTableData, $$ClientsTableTableReferences),
          ClientsTableData,
          PrefetchHooks Function({
            bool financialProfilesTableRefs,
            bool creditHistoriesTableRefs,
            bool loanApplicationsTableRefs,
          })
        > {
  $$ClientsTableTableTableManager(_$AppDatabase db, $ClientsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<DateTime> birthDate = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<String> maritalStatus = const Value.absent(),
                Value<int> dependentsCount = const Value.absent(),
                Value<String> educationLevel = const Value.absent(),
                Value<String> employmentStatus = const Value.absent(),
                Value<double> employmentYears = const Value.absent(),
                Value<String> region = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ClientsTableCompanion(
                id: id,
                fullName: fullName,
                birthDate: birthDate,
                gender: gender,
                maritalStatus: maritalStatus,
                dependentsCount: dependentsCount,
                educationLevel: educationLevel,
                employmentStatus: employmentStatus,
                employmentYears: employmentYears,
                region: region,
                phone: phone,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String fullName,
                required DateTime birthDate,
                required String gender,
                required String maritalStatus,
                Value<int> dependentsCount = const Value.absent(),
                required String educationLevel,
                required String employmentStatus,
                Value<double> employmentYears = const Value.absent(),
                required String region,
                required String phone,
                Value<DateTime> createdAt = const Value.absent(),
              }) => ClientsTableCompanion.insert(
                id: id,
                fullName: fullName,
                birthDate: birthDate,
                gender: gender,
                maritalStatus: maritalStatus,
                dependentsCount: dependentsCount,
                educationLevel: educationLevel,
                employmentStatus: employmentStatus,
                employmentYears: employmentYears,
                region: region,
                phone: phone,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ClientsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                financialProfilesTableRefs = false,
                creditHistoriesTableRefs = false,
                loanApplicationsTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (financialProfilesTableRefs) db.financialProfilesTable,
                    if (creditHistoriesTableRefs) db.creditHistoriesTable,
                    if (loanApplicationsTableRefs) db.loanApplicationsTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (financialProfilesTableRefs)
                        await $_getPrefetchedData<
                          ClientsTableData,
                          $ClientsTableTable,
                          FinancialProfilesTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ClientsTableTableReferences
                              ._financialProfilesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClientsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).financialProfilesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.clientId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (creditHistoriesTableRefs)
                        await $_getPrefetchedData<
                          ClientsTableData,
                          $ClientsTableTable,
                          CreditHistoriesTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ClientsTableTableReferences
                              ._creditHistoriesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClientsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).creditHistoriesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.clientId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (loanApplicationsTableRefs)
                        await $_getPrefetchedData<
                          ClientsTableData,
                          $ClientsTableTable,
                          LoanApplicationsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ClientsTableTableReferences
                              ._loanApplicationsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClientsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).loanApplicationsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.clientId == item.id,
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

typedef $$ClientsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientsTableTable,
      ClientsTableData,
      $$ClientsTableTableFilterComposer,
      $$ClientsTableTableOrderingComposer,
      $$ClientsTableTableAnnotationComposer,
      $$ClientsTableTableCreateCompanionBuilder,
      $$ClientsTableTableUpdateCompanionBuilder,
      (ClientsTableData, $$ClientsTableTableReferences),
      ClientsTableData,
      PrefetchHooks Function({
        bool financialProfilesTableRefs,
        bool creditHistoriesTableRefs,
        bool loanApplicationsTableRefs,
      })
    >;
typedef $$FinancialProfilesTableTableCreateCompanionBuilder =
    FinancialProfilesTableCompanion Function({
      Value<int> id,
      required int clientId,
      required double monthlyIncome,
      required double monthlyExpenses,
      Value<double> existingDebt,
      Value<double> savings,
      Value<double> assetsValue,
      Value<bool> hasProperty,
      Value<bool> hasCar,
      Value<double> debtToIncomeRatio,
      Value<DateTime> updatedAt,
    });
typedef $$FinancialProfilesTableTableUpdateCompanionBuilder =
    FinancialProfilesTableCompanion Function({
      Value<int> id,
      Value<int> clientId,
      Value<double> monthlyIncome,
      Value<double> monthlyExpenses,
      Value<double> existingDebt,
      Value<double> savings,
      Value<double> assetsValue,
      Value<bool> hasProperty,
      Value<bool> hasCar,
      Value<double> debtToIncomeRatio,
      Value<DateTime> updatedAt,
    });

final class $$FinancialProfilesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $FinancialProfilesTableTable,
          FinancialProfilesTableData
        > {
  $$FinancialProfilesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ClientsTableTable _clientIdTable(_$AppDatabase db) =>
      db.clientsTable.createAlias(
        $_aliasNameGenerator(
          db.financialProfilesTable.clientId,
          db.clientsTable.id,
        ),
      );

  $$ClientsTableTableProcessedTableManager get clientId {
    final $_column = $_itemColumn<int>('client_id')!;

    final manager = $$ClientsTableTableTableManager(
      $_db,
      $_db.clientsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FinancialProfilesTableTableFilterComposer
    extends Composer<_$AppDatabase, $FinancialProfilesTableTable> {
  $$FinancialProfilesTableTableFilterComposer({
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

  ColumnFilters<double> get monthlyIncome => $composableBuilder(
    column: $table.monthlyIncome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get monthlyExpenses => $composableBuilder(
    column: $table.monthlyExpenses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get existingDebt => $composableBuilder(
    column: $table.existingDebt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get savings => $composableBuilder(
    column: $table.savings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get assetsValue => $composableBuilder(
    column: $table.assetsValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasProperty => $composableBuilder(
    column: $table.hasProperty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasCar => $composableBuilder(
    column: $table.hasCar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get debtToIncomeRatio => $composableBuilder(
    column: $table.debtToIncomeRatio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ClientsTableTableFilterComposer get clientId {
    final $$ClientsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clientId,
      referencedTable: $db.clientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientsTableTableFilterComposer(
            $db: $db,
            $table: $db.clientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FinancialProfilesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FinancialProfilesTableTable> {
  $$FinancialProfilesTableTableOrderingComposer({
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

  ColumnOrderings<double> get monthlyIncome => $composableBuilder(
    column: $table.monthlyIncome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get monthlyExpenses => $composableBuilder(
    column: $table.monthlyExpenses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get existingDebt => $composableBuilder(
    column: $table.existingDebt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get savings => $composableBuilder(
    column: $table.savings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get assetsValue => $composableBuilder(
    column: $table.assetsValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasProperty => $composableBuilder(
    column: $table.hasProperty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasCar => $composableBuilder(
    column: $table.hasCar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get debtToIncomeRatio => $composableBuilder(
    column: $table.debtToIncomeRatio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClientsTableTableOrderingComposer get clientId {
    final $$ClientsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clientId,
      referencedTable: $db.clientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientsTableTableOrderingComposer(
            $db: $db,
            $table: $db.clientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FinancialProfilesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FinancialProfilesTableTable> {
  $$FinancialProfilesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get monthlyIncome => $composableBuilder(
    column: $table.monthlyIncome,
    builder: (column) => column,
  );

  GeneratedColumn<double> get monthlyExpenses => $composableBuilder(
    column: $table.monthlyExpenses,
    builder: (column) => column,
  );

  GeneratedColumn<double> get existingDebt => $composableBuilder(
    column: $table.existingDebt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get savings =>
      $composableBuilder(column: $table.savings, builder: (column) => column);

  GeneratedColumn<double> get assetsValue => $composableBuilder(
    column: $table.assetsValue,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasProperty => $composableBuilder(
    column: $table.hasProperty,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasCar =>
      $composableBuilder(column: $table.hasCar, builder: (column) => column);

  GeneratedColumn<double> get debtToIncomeRatio => $composableBuilder(
    column: $table.debtToIncomeRatio,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ClientsTableTableAnnotationComposer get clientId {
    final $$ClientsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clientId,
      referencedTable: $db.clientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.clientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FinancialProfilesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FinancialProfilesTableTable,
          FinancialProfilesTableData,
          $$FinancialProfilesTableTableFilterComposer,
          $$FinancialProfilesTableTableOrderingComposer,
          $$FinancialProfilesTableTableAnnotationComposer,
          $$FinancialProfilesTableTableCreateCompanionBuilder,
          $$FinancialProfilesTableTableUpdateCompanionBuilder,
          (FinancialProfilesTableData, $$FinancialProfilesTableTableReferences),
          FinancialProfilesTableData,
          PrefetchHooks Function({bool clientId})
        > {
  $$FinancialProfilesTableTableTableManager(
    _$AppDatabase db,
    $FinancialProfilesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinancialProfilesTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$FinancialProfilesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FinancialProfilesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> clientId = const Value.absent(),
                Value<double> monthlyIncome = const Value.absent(),
                Value<double> monthlyExpenses = const Value.absent(),
                Value<double> existingDebt = const Value.absent(),
                Value<double> savings = const Value.absent(),
                Value<double> assetsValue = const Value.absent(),
                Value<bool> hasProperty = const Value.absent(),
                Value<bool> hasCar = const Value.absent(),
                Value<double> debtToIncomeRatio = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => FinancialProfilesTableCompanion(
                id: id,
                clientId: clientId,
                monthlyIncome: monthlyIncome,
                monthlyExpenses: monthlyExpenses,
                existingDebt: existingDebt,
                savings: savings,
                assetsValue: assetsValue,
                hasProperty: hasProperty,
                hasCar: hasCar,
                debtToIncomeRatio: debtToIncomeRatio,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int clientId,
                required double monthlyIncome,
                required double monthlyExpenses,
                Value<double> existingDebt = const Value.absent(),
                Value<double> savings = const Value.absent(),
                Value<double> assetsValue = const Value.absent(),
                Value<bool> hasProperty = const Value.absent(),
                Value<bool> hasCar = const Value.absent(),
                Value<double> debtToIncomeRatio = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => FinancialProfilesTableCompanion.insert(
                id: id,
                clientId: clientId,
                monthlyIncome: monthlyIncome,
                monthlyExpenses: monthlyExpenses,
                existingDebt: existingDebt,
                savings: savings,
                assetsValue: assetsValue,
                hasProperty: hasProperty,
                hasCar: hasCar,
                debtToIncomeRatio: debtToIncomeRatio,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FinancialProfilesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({clientId = false}) {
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
                    if (clientId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.clientId,
                                referencedTable:
                                    $$FinancialProfilesTableTableReferences
                                        ._clientIdTable(db),
                                referencedColumn:
                                    $$FinancialProfilesTableTableReferences
                                        ._clientIdTable(db)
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

typedef $$FinancialProfilesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FinancialProfilesTableTable,
      FinancialProfilesTableData,
      $$FinancialProfilesTableTableFilterComposer,
      $$FinancialProfilesTableTableOrderingComposer,
      $$FinancialProfilesTableTableAnnotationComposer,
      $$FinancialProfilesTableTableCreateCompanionBuilder,
      $$FinancialProfilesTableTableUpdateCompanionBuilder,
      (FinancialProfilesTableData, $$FinancialProfilesTableTableReferences),
      FinancialProfilesTableData,
      PrefetchHooks Function({bool clientId})
    >;
typedef $$CreditHistoriesTableTableCreateCompanionBuilder =
    CreditHistoriesTableCompanion Function({
      Value<int> id,
      required int clientId,
      Value<int> previousLoansCount,
      Value<int> defaultsCount,
      Value<int> latePaymentsCount,
      Value<int> maxDelayDays,
      Value<int> currentCreditScore,
      Value<double> totalCreditUsed,
      Value<double> oldestAccountYears,
    });
typedef $$CreditHistoriesTableTableUpdateCompanionBuilder =
    CreditHistoriesTableCompanion Function({
      Value<int> id,
      Value<int> clientId,
      Value<int> previousLoansCount,
      Value<int> defaultsCount,
      Value<int> latePaymentsCount,
      Value<int> maxDelayDays,
      Value<int> currentCreditScore,
      Value<double> totalCreditUsed,
      Value<double> oldestAccountYears,
    });

final class $$CreditHistoriesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CreditHistoriesTableTable,
          CreditHistoriesTableData
        > {
  $$CreditHistoriesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ClientsTableTable _clientIdTable(_$AppDatabase db) =>
      db.clientsTable.createAlias(
        $_aliasNameGenerator(
          db.creditHistoriesTable.clientId,
          db.clientsTable.id,
        ),
      );

  $$ClientsTableTableProcessedTableManager get clientId {
    final $_column = $_itemColumn<int>('client_id')!;

    final manager = $$ClientsTableTableTableManager(
      $_db,
      $_db.clientsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CreditHistoriesTableTableFilterComposer
    extends Composer<_$AppDatabase, $CreditHistoriesTableTable> {
  $$CreditHistoriesTableTableFilterComposer({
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

  ColumnFilters<int> get previousLoansCount => $composableBuilder(
    column: $table.previousLoansCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultsCount => $composableBuilder(
    column: $table.defaultsCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get latePaymentsCount => $composableBuilder(
    column: $table.latePaymentsCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxDelayDays => $composableBuilder(
    column: $table.maxDelayDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentCreditScore => $composableBuilder(
    column: $table.currentCreditScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalCreditUsed => $composableBuilder(
    column: $table.totalCreditUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get oldestAccountYears => $composableBuilder(
    column: $table.oldestAccountYears,
    builder: (column) => ColumnFilters(column),
  );

  $$ClientsTableTableFilterComposer get clientId {
    final $$ClientsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clientId,
      referencedTable: $db.clientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientsTableTableFilterComposer(
            $db: $db,
            $table: $db.clientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CreditHistoriesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CreditHistoriesTableTable> {
  $$CreditHistoriesTableTableOrderingComposer({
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

  ColumnOrderings<int> get previousLoansCount => $composableBuilder(
    column: $table.previousLoansCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultsCount => $composableBuilder(
    column: $table.defaultsCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get latePaymentsCount => $composableBuilder(
    column: $table.latePaymentsCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxDelayDays => $composableBuilder(
    column: $table.maxDelayDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentCreditScore => $composableBuilder(
    column: $table.currentCreditScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalCreditUsed => $composableBuilder(
    column: $table.totalCreditUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get oldestAccountYears => $composableBuilder(
    column: $table.oldestAccountYears,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClientsTableTableOrderingComposer get clientId {
    final $$ClientsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clientId,
      referencedTable: $db.clientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientsTableTableOrderingComposer(
            $db: $db,
            $table: $db.clientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CreditHistoriesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CreditHistoriesTableTable> {
  $$CreditHistoriesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get previousLoansCount => $composableBuilder(
    column: $table.previousLoansCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultsCount => $composableBuilder(
    column: $table.defaultsCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get latePaymentsCount => $composableBuilder(
    column: $table.latePaymentsCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxDelayDays => $composableBuilder(
    column: $table.maxDelayDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentCreditScore => $composableBuilder(
    column: $table.currentCreditScore,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalCreditUsed => $composableBuilder(
    column: $table.totalCreditUsed,
    builder: (column) => column,
  );

  GeneratedColumn<double> get oldestAccountYears => $composableBuilder(
    column: $table.oldestAccountYears,
    builder: (column) => column,
  );

  $$ClientsTableTableAnnotationComposer get clientId {
    final $$ClientsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clientId,
      referencedTable: $db.clientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.clientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CreditHistoriesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CreditHistoriesTableTable,
          CreditHistoriesTableData,
          $$CreditHistoriesTableTableFilterComposer,
          $$CreditHistoriesTableTableOrderingComposer,
          $$CreditHistoriesTableTableAnnotationComposer,
          $$CreditHistoriesTableTableCreateCompanionBuilder,
          $$CreditHistoriesTableTableUpdateCompanionBuilder,
          (CreditHistoriesTableData, $$CreditHistoriesTableTableReferences),
          CreditHistoriesTableData,
          PrefetchHooks Function({bool clientId})
        > {
  $$CreditHistoriesTableTableTableManager(
    _$AppDatabase db,
    $CreditHistoriesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CreditHistoriesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CreditHistoriesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CreditHistoriesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> clientId = const Value.absent(),
                Value<int> previousLoansCount = const Value.absent(),
                Value<int> defaultsCount = const Value.absent(),
                Value<int> latePaymentsCount = const Value.absent(),
                Value<int> maxDelayDays = const Value.absent(),
                Value<int> currentCreditScore = const Value.absent(),
                Value<double> totalCreditUsed = const Value.absent(),
                Value<double> oldestAccountYears = const Value.absent(),
              }) => CreditHistoriesTableCompanion(
                id: id,
                clientId: clientId,
                previousLoansCount: previousLoansCount,
                defaultsCount: defaultsCount,
                latePaymentsCount: latePaymentsCount,
                maxDelayDays: maxDelayDays,
                currentCreditScore: currentCreditScore,
                totalCreditUsed: totalCreditUsed,
                oldestAccountYears: oldestAccountYears,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int clientId,
                Value<int> previousLoansCount = const Value.absent(),
                Value<int> defaultsCount = const Value.absent(),
                Value<int> latePaymentsCount = const Value.absent(),
                Value<int> maxDelayDays = const Value.absent(),
                Value<int> currentCreditScore = const Value.absent(),
                Value<double> totalCreditUsed = const Value.absent(),
                Value<double> oldestAccountYears = const Value.absent(),
              }) => CreditHistoriesTableCompanion.insert(
                id: id,
                clientId: clientId,
                previousLoansCount: previousLoansCount,
                defaultsCount: defaultsCount,
                latePaymentsCount: latePaymentsCount,
                maxDelayDays: maxDelayDays,
                currentCreditScore: currentCreditScore,
                totalCreditUsed: totalCreditUsed,
                oldestAccountYears: oldestAccountYears,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CreditHistoriesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({clientId = false}) {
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
                    if (clientId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.clientId,
                                referencedTable:
                                    $$CreditHistoriesTableTableReferences
                                        ._clientIdTable(db),
                                referencedColumn:
                                    $$CreditHistoriesTableTableReferences
                                        ._clientIdTable(db)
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

typedef $$CreditHistoriesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CreditHistoriesTableTable,
      CreditHistoriesTableData,
      $$CreditHistoriesTableTableFilterComposer,
      $$CreditHistoriesTableTableOrderingComposer,
      $$CreditHistoriesTableTableAnnotationComposer,
      $$CreditHistoriesTableTableCreateCompanionBuilder,
      $$CreditHistoriesTableTableUpdateCompanionBuilder,
      (CreditHistoriesTableData, $$CreditHistoriesTableTableReferences),
      CreditHistoriesTableData,
      PrefetchHooks Function({bool clientId})
    >;
typedef $$LoanApplicationsTableTableCreateCompanionBuilder =
    LoanApplicationsTableCompanion Function({
      Value<int> id,
      required int clientId,
      required double amount,
      required int termMonths,
      required String purpose,
      Value<double> interestRate,
      Value<DateTime> applicationDate,
      Value<String> status,
    });
typedef $$LoanApplicationsTableTableUpdateCompanionBuilder =
    LoanApplicationsTableCompanion Function({
      Value<int> id,
      Value<int> clientId,
      Value<double> amount,
      Value<int> termMonths,
      Value<String> purpose,
      Value<double> interestRate,
      Value<DateTime> applicationDate,
      Value<String> status,
    });

final class $$LoanApplicationsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LoanApplicationsTableTable,
          LoanApplicationsTableData
        > {
  $$LoanApplicationsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ClientsTableTable _clientIdTable(_$AppDatabase db) =>
      db.clientsTable.createAlias(
        $_aliasNameGenerator(
          db.loanApplicationsTable.clientId,
          db.clientsTable.id,
        ),
      );

  $$ClientsTableTableProcessedTableManager get clientId {
    final $_column = $_itemColumn<int>('client_id')!;

    final manager = $$ClientsTableTableTableManager(
      $_db,
      $_db.clientsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AssessmentsTableTable, List<AssessmentsTableData>>
  _assessmentsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.assessmentsTable,
    aliasName: $_aliasNameGenerator(
      db.loanApplicationsTable.id,
      db.assessmentsTable.applicationId,
    ),
  );

  $$AssessmentsTableTableProcessedTableManager get assessmentsTableRefs {
    final manager = $$AssessmentsTableTableTableManager(
      $_db,
      $_db.assessmentsTable,
    ).filter((f) => f.applicationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _assessmentsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LoanApplicationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $LoanApplicationsTableTable> {
  $$LoanApplicationsTableTableFilterComposer({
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

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get termMonths => $composableBuilder(
    column: $table.termMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purpose => $composableBuilder(
    column: $table.purpose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get applicationDate => $composableBuilder(
    column: $table.applicationDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$ClientsTableTableFilterComposer get clientId {
    final $$ClientsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clientId,
      referencedTable: $db.clientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientsTableTableFilterComposer(
            $db: $db,
            $table: $db.clientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> assessmentsTableRefs(
    Expression<bool> Function($$AssessmentsTableTableFilterComposer f) f,
  ) {
    final $$AssessmentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.assessmentsTable,
      getReferencedColumn: (t) => t.applicationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AssessmentsTableTableFilterComposer(
            $db: $db,
            $table: $db.assessmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LoanApplicationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $LoanApplicationsTableTable> {
  $$LoanApplicationsTableTableOrderingComposer({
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

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get termMonths => $composableBuilder(
    column: $table.termMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purpose => $composableBuilder(
    column: $table.purpose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get applicationDate => $composableBuilder(
    column: $table.applicationDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClientsTableTableOrderingComposer get clientId {
    final $$ClientsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clientId,
      referencedTable: $db.clientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientsTableTableOrderingComposer(
            $db: $db,
            $table: $db.clientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoanApplicationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoanApplicationsTableTable> {
  $$LoanApplicationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<int> get termMonths => $composableBuilder(
    column: $table.termMonths,
    builder: (column) => column,
  );

  GeneratedColumn<String> get purpose =>
      $composableBuilder(column: $table.purpose, builder: (column) => column);

  GeneratedColumn<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get applicationDate => $composableBuilder(
    column: $table.applicationDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$ClientsTableTableAnnotationComposer get clientId {
    final $$ClientsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clientId,
      referencedTable: $db.clientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.clientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> assessmentsTableRefs<T extends Object>(
    Expression<T> Function($$AssessmentsTableTableAnnotationComposer a) f,
  ) {
    final $$AssessmentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.assessmentsTable,
      getReferencedColumn: (t) => t.applicationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AssessmentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.assessmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LoanApplicationsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoanApplicationsTableTable,
          LoanApplicationsTableData,
          $$LoanApplicationsTableTableFilterComposer,
          $$LoanApplicationsTableTableOrderingComposer,
          $$LoanApplicationsTableTableAnnotationComposer,
          $$LoanApplicationsTableTableCreateCompanionBuilder,
          $$LoanApplicationsTableTableUpdateCompanionBuilder,
          (LoanApplicationsTableData, $$LoanApplicationsTableTableReferences),
          LoanApplicationsTableData,
          PrefetchHooks Function({bool clientId, bool assessmentsTableRefs})
        > {
  $$LoanApplicationsTableTableTableManager(
    _$AppDatabase db,
    $LoanApplicationsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoanApplicationsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LoanApplicationsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LoanApplicationsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> clientId = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<int> termMonths = const Value.absent(),
                Value<String> purpose = const Value.absent(),
                Value<double> interestRate = const Value.absent(),
                Value<DateTime> applicationDate = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => LoanApplicationsTableCompanion(
                id: id,
                clientId: clientId,
                amount: amount,
                termMonths: termMonths,
                purpose: purpose,
                interestRate: interestRate,
                applicationDate: applicationDate,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int clientId,
                required double amount,
                required int termMonths,
                required String purpose,
                Value<double> interestRate = const Value.absent(),
                Value<DateTime> applicationDate = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => LoanApplicationsTableCompanion.insert(
                id: id,
                clientId: clientId,
                amount: amount,
                termMonths: termMonths,
                purpose: purpose,
                interestRate: interestRate,
                applicationDate: applicationDate,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LoanApplicationsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({clientId = false, assessmentsTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (assessmentsTableRefs) db.assessmentsTable,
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
                        if (clientId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.clientId,
                                    referencedTable:
                                        $$LoanApplicationsTableTableReferences
                                            ._clientIdTable(db),
                                    referencedColumn:
                                        $$LoanApplicationsTableTableReferences
                                            ._clientIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (assessmentsTableRefs)
                        await $_getPrefetchedData<
                          LoanApplicationsTableData,
                          $LoanApplicationsTableTable,
                          AssessmentsTableData
                        >(
                          currentTable: table,
                          referencedTable:
                              $$LoanApplicationsTableTableReferences
                                  ._assessmentsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LoanApplicationsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).assessmentsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.applicationId == item.id,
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

typedef $$LoanApplicationsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoanApplicationsTableTable,
      LoanApplicationsTableData,
      $$LoanApplicationsTableTableFilterComposer,
      $$LoanApplicationsTableTableOrderingComposer,
      $$LoanApplicationsTableTableAnnotationComposer,
      $$LoanApplicationsTableTableCreateCompanionBuilder,
      $$LoanApplicationsTableTableUpdateCompanionBuilder,
      (LoanApplicationsTableData, $$LoanApplicationsTableTableReferences),
      LoanApplicationsTableData,
      PrefetchHooks Function({bool clientId, bool assessmentsTableRefs})
    >;
typedef $$AssessmentsTableTableCreateCompanionBuilder =
    AssessmentsTableCompanion Function({
      Value<int> id,
      required int applicationId,
      required String modelType,
      required double riskProbability,
      required int riskScore,
      required String riskCategory,
      required String decision,
      Value<double> confidence,
      Value<DateTime> createdAt,
    });
typedef $$AssessmentsTableTableUpdateCompanionBuilder =
    AssessmentsTableCompanion Function({
      Value<int> id,
      Value<int> applicationId,
      Value<String> modelType,
      Value<double> riskProbability,
      Value<int> riskScore,
      Value<String> riskCategory,
      Value<String> decision,
      Value<double> confidence,
      Value<DateTime> createdAt,
    });

final class $$AssessmentsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AssessmentsTableTable,
          AssessmentsTableData
        > {
  $$AssessmentsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LoanApplicationsTableTable _applicationIdTable(_$AppDatabase db) =>
      db.loanApplicationsTable.createAlias(
        $_aliasNameGenerator(
          db.assessmentsTable.applicationId,
          db.loanApplicationsTable.id,
        ),
      );

  $$LoanApplicationsTableTableProcessedTableManager get applicationId {
    final $_column = $_itemColumn<int>('application_id')!;

    final manager = $$LoanApplicationsTableTableTableManager(
      $_db,
      $_db.loanApplicationsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_applicationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $AssessmentFactorsTableTable,
    List<AssessmentFactorsTableData>
  >
  _assessmentFactorsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.assessmentFactorsTable,
        aliasName: $_aliasNameGenerator(
          db.assessmentsTable.id,
          db.assessmentFactorsTable.assessmentId,
        ),
      );

  $$AssessmentFactorsTableTableProcessedTableManager
  get assessmentFactorsTableRefs {
    final manager = $$AssessmentFactorsTableTableTableManager(
      $_db,
      $_db.assessmentFactorsTable,
    ).filter((f) => f.assessmentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _assessmentFactorsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $RecommendationsTableTable,
    List<RecommendationsTableData>
  >
  _recommendationsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recommendationsTable,
        aliasName: $_aliasNameGenerator(
          db.assessmentsTable.id,
          db.recommendationsTable.assessmentId,
        ),
      );

  $$RecommendationsTableTableProcessedTableManager
  get recommendationsTableRefs {
    final manager = $$RecommendationsTableTableTableManager(
      $_db,
      $_db.recommendationsTable,
    ).filter((f) => f.assessmentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recommendationsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AssessmentsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AssessmentsTableTable> {
  $$AssessmentsTableTableFilterComposer({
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

  ColumnFilters<String> get modelType => $composableBuilder(
    column: $table.modelType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get riskProbability => $composableBuilder(
    column: $table.riskProbability,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get riskScore => $composableBuilder(
    column: $table.riskScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get riskCategory => $composableBuilder(
    column: $table.riskCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get decision => $composableBuilder(
    column: $table.decision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$LoanApplicationsTableTableFilterComposer get applicationId {
    final $$LoanApplicationsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.applicationId,
          referencedTable: $db.loanApplicationsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LoanApplicationsTableTableFilterComposer(
                $db: $db,
                $table: $db.loanApplicationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<bool> assessmentFactorsTableRefs(
    Expression<bool> Function($$AssessmentFactorsTableTableFilterComposer f) f,
  ) {
    final $$AssessmentFactorsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.assessmentFactorsTable,
          getReferencedColumn: (t) => t.assessmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AssessmentFactorsTableTableFilterComposer(
                $db: $db,
                $table: $db.assessmentFactorsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> recommendationsTableRefs(
    Expression<bool> Function($$RecommendationsTableTableFilterComposer f) f,
  ) {
    final $$RecommendationsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recommendationsTable,
      getReferencedColumn: (t) => t.assessmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecommendationsTableTableFilterComposer(
            $db: $db,
            $table: $db.recommendationsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AssessmentsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AssessmentsTableTable> {
  $$AssessmentsTableTableOrderingComposer({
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

  ColumnOrderings<String> get modelType => $composableBuilder(
    column: $table.modelType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get riskProbability => $composableBuilder(
    column: $table.riskProbability,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get riskScore => $composableBuilder(
    column: $table.riskScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get riskCategory => $composableBuilder(
    column: $table.riskCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get decision => $composableBuilder(
    column: $table.decision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$LoanApplicationsTableTableOrderingComposer get applicationId {
    final $$LoanApplicationsTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.applicationId,
          referencedTable: $db.loanApplicationsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LoanApplicationsTableTableOrderingComposer(
                $db: $db,
                $table: $db.loanApplicationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$AssessmentsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AssessmentsTableTable> {
  $$AssessmentsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get modelType =>
      $composableBuilder(column: $table.modelType, builder: (column) => column);

  GeneratedColumn<double> get riskProbability => $composableBuilder(
    column: $table.riskProbability,
    builder: (column) => column,
  );

  GeneratedColumn<int> get riskScore =>
      $composableBuilder(column: $table.riskScore, builder: (column) => column);

  GeneratedColumn<String> get riskCategory => $composableBuilder(
    column: $table.riskCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get decision =>
      $composableBuilder(column: $table.decision, builder: (column) => column);

  GeneratedColumn<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$LoanApplicationsTableTableAnnotationComposer get applicationId {
    final $$LoanApplicationsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.applicationId,
          referencedTable: $db.loanApplicationsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LoanApplicationsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.loanApplicationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> assessmentFactorsTableRefs<T extends Object>(
    Expression<T> Function($$AssessmentFactorsTableTableAnnotationComposer a) f,
  ) {
    final $$AssessmentFactorsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.assessmentFactorsTable,
          getReferencedColumn: (t) => t.assessmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AssessmentFactorsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.assessmentFactorsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> recommendationsTableRefs<T extends Object>(
    Expression<T> Function($$RecommendationsTableTableAnnotationComposer a) f,
  ) {
    final $$RecommendationsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recommendationsTable,
          getReferencedColumn: (t) => t.assessmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecommendationsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.recommendationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$AssessmentsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AssessmentsTableTable,
          AssessmentsTableData,
          $$AssessmentsTableTableFilterComposer,
          $$AssessmentsTableTableOrderingComposer,
          $$AssessmentsTableTableAnnotationComposer,
          $$AssessmentsTableTableCreateCompanionBuilder,
          $$AssessmentsTableTableUpdateCompanionBuilder,
          (AssessmentsTableData, $$AssessmentsTableTableReferences),
          AssessmentsTableData,
          PrefetchHooks Function({
            bool applicationId,
            bool assessmentFactorsTableRefs,
            bool recommendationsTableRefs,
          })
        > {
  $$AssessmentsTableTableTableManager(
    _$AppDatabase db,
    $AssessmentsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AssessmentsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AssessmentsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AssessmentsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> applicationId = const Value.absent(),
                Value<String> modelType = const Value.absent(),
                Value<double> riskProbability = const Value.absent(),
                Value<int> riskScore = const Value.absent(),
                Value<String> riskCategory = const Value.absent(),
                Value<String> decision = const Value.absent(),
                Value<double> confidence = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AssessmentsTableCompanion(
                id: id,
                applicationId: applicationId,
                modelType: modelType,
                riskProbability: riskProbability,
                riskScore: riskScore,
                riskCategory: riskCategory,
                decision: decision,
                confidence: confidence,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int applicationId,
                required String modelType,
                required double riskProbability,
                required int riskScore,
                required String riskCategory,
                required String decision,
                Value<double> confidence = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AssessmentsTableCompanion.insert(
                id: id,
                applicationId: applicationId,
                modelType: modelType,
                riskProbability: riskProbability,
                riskScore: riskScore,
                riskCategory: riskCategory,
                decision: decision,
                confidence: confidence,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AssessmentsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                applicationId = false,
                assessmentFactorsTableRefs = false,
                recommendationsTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (assessmentFactorsTableRefs) db.assessmentFactorsTable,
                    if (recommendationsTableRefs) db.recommendationsTable,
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
                        if (applicationId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.applicationId,
                                    referencedTable:
                                        $$AssessmentsTableTableReferences
                                            ._applicationIdTable(db),
                                    referencedColumn:
                                        $$AssessmentsTableTableReferences
                                            ._applicationIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (assessmentFactorsTableRefs)
                        await $_getPrefetchedData<
                          AssessmentsTableData,
                          $AssessmentsTableTable,
                          AssessmentFactorsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$AssessmentsTableTableReferences
                              ._assessmentFactorsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AssessmentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).assessmentFactorsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.assessmentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (recommendationsTableRefs)
                        await $_getPrefetchedData<
                          AssessmentsTableData,
                          $AssessmentsTableTable,
                          RecommendationsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$AssessmentsTableTableReferences
                              ._recommendationsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AssessmentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).recommendationsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.assessmentId == item.id,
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

typedef $$AssessmentsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AssessmentsTableTable,
      AssessmentsTableData,
      $$AssessmentsTableTableFilterComposer,
      $$AssessmentsTableTableOrderingComposer,
      $$AssessmentsTableTableAnnotationComposer,
      $$AssessmentsTableTableCreateCompanionBuilder,
      $$AssessmentsTableTableUpdateCompanionBuilder,
      (AssessmentsTableData, $$AssessmentsTableTableReferences),
      AssessmentsTableData,
      PrefetchHooks Function({
        bool applicationId,
        bool assessmentFactorsTableRefs,
        bool recommendationsTableRefs,
      })
    >;
typedef $$AssessmentFactorsTableTableCreateCompanionBuilder =
    AssessmentFactorsTableCompanion Function({
      Value<int> id,
      required int assessmentId,
      required String factorName,
      required double factorValue,
      required double impactWeight,
      required String direction,
    });
typedef $$AssessmentFactorsTableTableUpdateCompanionBuilder =
    AssessmentFactorsTableCompanion Function({
      Value<int> id,
      Value<int> assessmentId,
      Value<String> factorName,
      Value<double> factorValue,
      Value<double> impactWeight,
      Value<String> direction,
    });

final class $$AssessmentFactorsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AssessmentFactorsTableTable,
          AssessmentFactorsTableData
        > {
  $$AssessmentFactorsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AssessmentsTableTable _assessmentIdTable(_$AppDatabase db) =>
      db.assessmentsTable.createAlias(
        $_aliasNameGenerator(
          db.assessmentFactorsTable.assessmentId,
          db.assessmentsTable.id,
        ),
      );

  $$AssessmentsTableTableProcessedTableManager get assessmentId {
    final $_column = $_itemColumn<int>('assessment_id')!;

    final manager = $$AssessmentsTableTableTableManager(
      $_db,
      $_db.assessmentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_assessmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AssessmentFactorsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AssessmentFactorsTableTable> {
  $$AssessmentFactorsTableTableFilterComposer({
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

  ColumnFilters<String> get factorName => $composableBuilder(
    column: $table.factorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get factorValue => $composableBuilder(
    column: $table.factorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get impactWeight => $composableBuilder(
    column: $table.impactWeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnFilters(column),
  );

  $$AssessmentsTableTableFilterComposer get assessmentId {
    final $$AssessmentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assessmentId,
      referencedTable: $db.assessmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AssessmentsTableTableFilterComposer(
            $db: $db,
            $table: $db.assessmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AssessmentFactorsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AssessmentFactorsTableTable> {
  $$AssessmentFactorsTableTableOrderingComposer({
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

  ColumnOrderings<String> get factorName => $composableBuilder(
    column: $table.factorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get factorValue => $composableBuilder(
    column: $table.factorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get impactWeight => $composableBuilder(
    column: $table.impactWeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnOrderings(column),
  );

  $$AssessmentsTableTableOrderingComposer get assessmentId {
    final $$AssessmentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assessmentId,
      referencedTable: $db.assessmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AssessmentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.assessmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AssessmentFactorsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AssessmentFactorsTableTable> {
  $$AssessmentFactorsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get factorName => $composableBuilder(
    column: $table.factorName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get factorValue => $composableBuilder(
    column: $table.factorValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get impactWeight => $composableBuilder(
    column: $table.impactWeight,
    builder: (column) => column,
  );

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  $$AssessmentsTableTableAnnotationComposer get assessmentId {
    final $$AssessmentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assessmentId,
      referencedTable: $db.assessmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AssessmentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.assessmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AssessmentFactorsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AssessmentFactorsTableTable,
          AssessmentFactorsTableData,
          $$AssessmentFactorsTableTableFilterComposer,
          $$AssessmentFactorsTableTableOrderingComposer,
          $$AssessmentFactorsTableTableAnnotationComposer,
          $$AssessmentFactorsTableTableCreateCompanionBuilder,
          $$AssessmentFactorsTableTableUpdateCompanionBuilder,
          (AssessmentFactorsTableData, $$AssessmentFactorsTableTableReferences),
          AssessmentFactorsTableData,
          PrefetchHooks Function({bool assessmentId})
        > {
  $$AssessmentFactorsTableTableTableManager(
    _$AppDatabase db,
    $AssessmentFactorsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AssessmentFactorsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AssessmentFactorsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AssessmentFactorsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> assessmentId = const Value.absent(),
                Value<String> factorName = const Value.absent(),
                Value<double> factorValue = const Value.absent(),
                Value<double> impactWeight = const Value.absent(),
                Value<String> direction = const Value.absent(),
              }) => AssessmentFactorsTableCompanion(
                id: id,
                assessmentId: assessmentId,
                factorName: factorName,
                factorValue: factorValue,
                impactWeight: impactWeight,
                direction: direction,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int assessmentId,
                required String factorName,
                required double factorValue,
                required double impactWeight,
                required String direction,
              }) => AssessmentFactorsTableCompanion.insert(
                id: id,
                assessmentId: assessmentId,
                factorName: factorName,
                factorValue: factorValue,
                impactWeight: impactWeight,
                direction: direction,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AssessmentFactorsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({assessmentId = false}) {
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
                    if (assessmentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.assessmentId,
                                referencedTable:
                                    $$AssessmentFactorsTableTableReferences
                                        ._assessmentIdTable(db),
                                referencedColumn:
                                    $$AssessmentFactorsTableTableReferences
                                        ._assessmentIdTable(db)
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

typedef $$AssessmentFactorsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AssessmentFactorsTableTable,
      AssessmentFactorsTableData,
      $$AssessmentFactorsTableTableFilterComposer,
      $$AssessmentFactorsTableTableOrderingComposer,
      $$AssessmentFactorsTableTableAnnotationComposer,
      $$AssessmentFactorsTableTableCreateCompanionBuilder,
      $$AssessmentFactorsTableTableUpdateCompanionBuilder,
      (AssessmentFactorsTableData, $$AssessmentFactorsTableTableReferences),
      AssessmentFactorsTableData,
      PrefetchHooks Function({bool assessmentId})
    >;
typedef $$RecommendationsTableTableCreateCompanionBuilder =
    RecommendationsTableCompanion Function({
      Value<int> id,
      required int assessmentId,
      required String recommendationText,
      required String mitigationMeasure,
      Value<int> priority,
    });
typedef $$RecommendationsTableTableUpdateCompanionBuilder =
    RecommendationsTableCompanion Function({
      Value<int> id,
      Value<int> assessmentId,
      Value<String> recommendationText,
      Value<String> mitigationMeasure,
      Value<int> priority,
    });

final class $$RecommendationsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $RecommendationsTableTable,
          RecommendationsTableData
        > {
  $$RecommendationsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AssessmentsTableTable _assessmentIdTable(_$AppDatabase db) =>
      db.assessmentsTable.createAlias(
        $_aliasNameGenerator(
          db.recommendationsTable.assessmentId,
          db.assessmentsTable.id,
        ),
      );

  $$AssessmentsTableTableProcessedTableManager get assessmentId {
    final $_column = $_itemColumn<int>('assessment_id')!;

    final manager = $$AssessmentsTableTableTableManager(
      $_db,
      $_db.assessmentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_assessmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecommendationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $RecommendationsTableTable> {
  $$RecommendationsTableTableFilterComposer({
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

  ColumnFilters<String> get recommendationText => $composableBuilder(
    column: $table.recommendationText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mitigationMeasure => $composableBuilder(
    column: $table.mitigationMeasure,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  $$AssessmentsTableTableFilterComposer get assessmentId {
    final $$AssessmentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assessmentId,
      referencedTable: $db.assessmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AssessmentsTableTableFilterComposer(
            $db: $db,
            $table: $db.assessmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecommendationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $RecommendationsTableTable> {
  $$RecommendationsTableTableOrderingComposer({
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

  ColumnOrderings<String> get recommendationText => $composableBuilder(
    column: $table.recommendationText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mitigationMeasure => $composableBuilder(
    column: $table.mitigationMeasure,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  $$AssessmentsTableTableOrderingComposer get assessmentId {
    final $$AssessmentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assessmentId,
      referencedTable: $db.assessmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AssessmentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.assessmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecommendationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecommendationsTableTable> {
  $$RecommendationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get recommendationText => $composableBuilder(
    column: $table.recommendationText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mitigationMeasure => $composableBuilder(
    column: $table.mitigationMeasure,
    builder: (column) => column,
  );

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  $$AssessmentsTableTableAnnotationComposer get assessmentId {
    final $$AssessmentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assessmentId,
      referencedTable: $db.assessmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AssessmentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.assessmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecommendationsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecommendationsTableTable,
          RecommendationsTableData,
          $$RecommendationsTableTableFilterComposer,
          $$RecommendationsTableTableOrderingComposer,
          $$RecommendationsTableTableAnnotationComposer,
          $$RecommendationsTableTableCreateCompanionBuilder,
          $$RecommendationsTableTableUpdateCompanionBuilder,
          (RecommendationsTableData, $$RecommendationsTableTableReferences),
          RecommendationsTableData,
          PrefetchHooks Function({bool assessmentId})
        > {
  $$RecommendationsTableTableTableManager(
    _$AppDatabase db,
    $RecommendationsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecommendationsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecommendationsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RecommendationsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> assessmentId = const Value.absent(),
                Value<String> recommendationText = const Value.absent(),
                Value<String> mitigationMeasure = const Value.absent(),
                Value<int> priority = const Value.absent(),
              }) => RecommendationsTableCompanion(
                id: id,
                assessmentId: assessmentId,
                recommendationText: recommendationText,
                mitigationMeasure: mitigationMeasure,
                priority: priority,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int assessmentId,
                required String recommendationText,
                required String mitigationMeasure,
                Value<int> priority = const Value.absent(),
              }) => RecommendationsTableCompanion.insert(
                id: id,
                assessmentId: assessmentId,
                recommendationText: recommendationText,
                mitigationMeasure: mitigationMeasure,
                priority: priority,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecommendationsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({assessmentId = false}) {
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
                    if (assessmentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.assessmentId,
                                referencedTable:
                                    $$RecommendationsTableTableReferences
                                        ._assessmentIdTable(db),
                                referencedColumn:
                                    $$RecommendationsTableTableReferences
                                        ._assessmentIdTable(db)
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

typedef $$RecommendationsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecommendationsTableTable,
      RecommendationsTableData,
      $$RecommendationsTableTableFilterComposer,
      $$RecommendationsTableTableOrderingComposer,
      $$RecommendationsTableTableAnnotationComposer,
      $$RecommendationsTableTableCreateCompanionBuilder,
      $$RecommendationsTableTableUpdateCompanionBuilder,
      (RecommendationsTableData, $$RecommendationsTableTableReferences),
      RecommendationsTableData,
      PrefetchHooks Function({bool assessmentId})
    >;
typedef $$ModelMetadataTableTableCreateCompanionBuilder =
    ModelMetadataTableCompanion Function({
      Value<int> id,
      required String modelType,
      Value<String> version,
      Value<double> accuracy,
      Value<double> precision,
      Value<double> recall,
      Value<double> f1,
      Value<double> rocAuc,
      required DateTime trainedAt,
      Value<int> featuresCount,
    });
typedef $$ModelMetadataTableTableUpdateCompanionBuilder =
    ModelMetadataTableCompanion Function({
      Value<int> id,
      Value<String> modelType,
      Value<String> version,
      Value<double> accuracy,
      Value<double> precision,
      Value<double> recall,
      Value<double> f1,
      Value<double> rocAuc,
      Value<DateTime> trainedAt,
      Value<int> featuresCount,
    });

class $$ModelMetadataTableTableFilterComposer
    extends Composer<_$AppDatabase, $ModelMetadataTableTable> {
  $$ModelMetadataTableTableFilterComposer({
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

  ColumnFilters<String> get modelType => $composableBuilder(
    column: $table.modelType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get precision => $composableBuilder(
    column: $table.precision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get recall => $composableBuilder(
    column: $table.recall,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get f1 => $composableBuilder(
    column: $table.f1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rocAuc => $composableBuilder(
    column: $table.rocAuc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get trainedAt => $composableBuilder(
    column: $table.trainedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get featuresCount => $composableBuilder(
    column: $table.featuresCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ModelMetadataTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ModelMetadataTableTable> {
  $$ModelMetadataTableTableOrderingComposer({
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

  ColumnOrderings<String> get modelType => $composableBuilder(
    column: $table.modelType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get precision => $composableBuilder(
    column: $table.precision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get recall => $composableBuilder(
    column: $table.recall,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get f1 => $composableBuilder(
    column: $table.f1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rocAuc => $composableBuilder(
    column: $table.rocAuc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get trainedAt => $composableBuilder(
    column: $table.trainedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get featuresCount => $composableBuilder(
    column: $table.featuresCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ModelMetadataTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ModelMetadataTableTable> {
  $$ModelMetadataTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get modelType =>
      $composableBuilder(column: $table.modelType, builder: (column) => column);

  GeneratedColumn<String> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<double> get accuracy =>
      $composableBuilder(column: $table.accuracy, builder: (column) => column);

  GeneratedColumn<double> get precision =>
      $composableBuilder(column: $table.precision, builder: (column) => column);

  GeneratedColumn<double> get recall =>
      $composableBuilder(column: $table.recall, builder: (column) => column);

  GeneratedColumn<double> get f1 =>
      $composableBuilder(column: $table.f1, builder: (column) => column);

  GeneratedColumn<double> get rocAuc =>
      $composableBuilder(column: $table.rocAuc, builder: (column) => column);

  GeneratedColumn<DateTime> get trainedAt =>
      $composableBuilder(column: $table.trainedAt, builder: (column) => column);

  GeneratedColumn<int> get featuresCount => $composableBuilder(
    column: $table.featuresCount,
    builder: (column) => column,
  );
}

class $$ModelMetadataTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ModelMetadataTableTable,
          ModelMetadataTableData,
          $$ModelMetadataTableTableFilterComposer,
          $$ModelMetadataTableTableOrderingComposer,
          $$ModelMetadataTableTableAnnotationComposer,
          $$ModelMetadataTableTableCreateCompanionBuilder,
          $$ModelMetadataTableTableUpdateCompanionBuilder,
          (
            ModelMetadataTableData,
            BaseReferences<
              _$AppDatabase,
              $ModelMetadataTableTable,
              ModelMetadataTableData
            >,
          ),
          ModelMetadataTableData,
          PrefetchHooks Function()
        > {
  $$ModelMetadataTableTableTableManager(
    _$AppDatabase db,
    $ModelMetadataTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ModelMetadataTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ModelMetadataTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ModelMetadataTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> modelType = const Value.absent(),
                Value<String> version = const Value.absent(),
                Value<double> accuracy = const Value.absent(),
                Value<double> precision = const Value.absent(),
                Value<double> recall = const Value.absent(),
                Value<double> f1 = const Value.absent(),
                Value<double> rocAuc = const Value.absent(),
                Value<DateTime> trainedAt = const Value.absent(),
                Value<int> featuresCount = const Value.absent(),
              }) => ModelMetadataTableCompanion(
                id: id,
                modelType: modelType,
                version: version,
                accuracy: accuracy,
                precision: precision,
                recall: recall,
                f1: f1,
                rocAuc: rocAuc,
                trainedAt: trainedAt,
                featuresCount: featuresCount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String modelType,
                Value<String> version = const Value.absent(),
                Value<double> accuracy = const Value.absent(),
                Value<double> precision = const Value.absent(),
                Value<double> recall = const Value.absent(),
                Value<double> f1 = const Value.absent(),
                Value<double> rocAuc = const Value.absent(),
                required DateTime trainedAt,
                Value<int> featuresCount = const Value.absent(),
              }) => ModelMetadataTableCompanion.insert(
                id: id,
                modelType: modelType,
                version: version,
                accuracy: accuracy,
                precision: precision,
                recall: recall,
                f1: f1,
                rocAuc: rocAuc,
                trainedAt: trainedAt,
                featuresCount: featuresCount,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ModelMetadataTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ModelMetadataTableTable,
      ModelMetadataTableData,
      $$ModelMetadataTableTableFilterComposer,
      $$ModelMetadataTableTableOrderingComposer,
      $$ModelMetadataTableTableAnnotationComposer,
      $$ModelMetadataTableTableCreateCompanionBuilder,
      $$ModelMetadataTableTableUpdateCompanionBuilder,
      (
        ModelMetadataTableData,
        BaseReferences<
          _$AppDatabase,
          $ModelMetadataTableTable,
          ModelMetadataTableData
        >,
      ),
      ModelMetadataTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClientsTableTableTableManager get clientsTable =>
      $$ClientsTableTableTableManager(_db, _db.clientsTable);
  $$FinancialProfilesTableTableTableManager get financialProfilesTable =>
      $$FinancialProfilesTableTableTableManager(
        _db,
        _db.financialProfilesTable,
      );
  $$CreditHistoriesTableTableTableManager get creditHistoriesTable =>
      $$CreditHistoriesTableTableTableManager(_db, _db.creditHistoriesTable);
  $$LoanApplicationsTableTableTableManager get loanApplicationsTable =>
      $$LoanApplicationsTableTableTableManager(_db, _db.loanApplicationsTable);
  $$AssessmentsTableTableTableManager get assessmentsTable =>
      $$AssessmentsTableTableTableManager(_db, _db.assessmentsTable);
  $$AssessmentFactorsTableTableTableManager get assessmentFactorsTable =>
      $$AssessmentFactorsTableTableTableManager(
        _db,
        _db.assessmentFactorsTable,
      );
  $$RecommendationsTableTableTableManager get recommendationsTable =>
      $$RecommendationsTableTableTableManager(_db, _db.recommendationsTable);
  $$ModelMetadataTableTableTableManager get modelMetadataTable =>
      $$ModelMetadataTableTableTableManager(_db, _db.modelMetadataTable);
}
