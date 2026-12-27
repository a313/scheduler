// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ReminderTableTable extends ReminderTable
    with TableInfo<$ReminderTableTable, reminder_drift> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderTableTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 255),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remindDateMeta = const VerificationMeta(
    'remindDate',
  );
  @override
  late final GeneratedColumn<DateTime> remindDate = GeneratedColumn<DateTime>(
    'remind_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createDateMeta = const VerificationMeta(
    'createDate',
  );
  @override
  late final GeneratedColumn<DateTime> createDate = GeneratedColumn<DateTime>(
    'create_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alertMeta = const VerificationMeta('alert');
  @override
  late final GeneratedColumn<String> alert = GeneratedColumn<String>(
    'alert',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timeMeta = const VerificationMeta('time');
  @override
  late final GeneratedColumn<String> time = GeneratedColumn<String>(
    'time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _repeatMeta = const VerificationMeta('repeat');
  @override
  late final GeneratedColumn<String> repeat = GeneratedColumn<String>(
    'repeat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _softIndexMeta = const VerificationMeta(
    'softIndex',
  );
  @override
  late final GeneratedColumn<int> softIndex = GeneratedColumn<int>(
    'soft_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(-1),
  );
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<String> image = GeneratedColumn<String>(
    'image',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    remindDate,
    createDate,
    alert,
    time,
    repeat,
    interval,
    softIndex,
    image,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<reminder_drift> instance, {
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
    if (data.containsKey('remind_date')) {
      context.handle(
        _remindDateMeta,
        remindDate.isAcceptableOrUnknown(data['remind_date']!, _remindDateMeta),
      );
    }
    if (data.containsKey('create_date')) {
      context.handle(
        _createDateMeta,
        createDate.isAcceptableOrUnknown(data['create_date']!, _createDateMeta),
      );
    }
    if (data.containsKey('alert')) {
      context.handle(
        _alertMeta,
        alert.isAcceptableOrUnknown(data['alert']!, _alertMeta),
      );
    }
    if (data.containsKey('time')) {
      context.handle(
        _timeMeta,
        time.isAcceptableOrUnknown(data['time']!, _timeMeta),
      );
    }
    if (data.containsKey('repeat')) {
      context.handle(
        _repeatMeta,
        repeat.isAcceptableOrUnknown(data['repeat']!, _repeatMeta),
      );
    }
    if (data.containsKey('interval')) {
      context.handle(
        _intervalMeta,
        interval.isAcceptableOrUnknown(data['interval']!, _intervalMeta),
      );
    } else if (isInserting) {
      context.missing(_intervalMeta);
    }
    if (data.containsKey('soft_index')) {
      context.handle(
        _softIndexMeta,
        softIndex.isAcceptableOrUnknown(data['soft_index']!, _softIndexMeta),
      );
    }
    if (data.containsKey('image')) {
      context.handle(
        _imageMeta,
        image.isAcceptableOrUnknown(data['image']!, _imageMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  reminder_drift map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return reminder_drift(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      remindDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}remind_date'],
      ),
      createDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}create_date'],
      ),
      alert: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alert'],
      ),
      time: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time'],
      ),
      repeat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}repeat'],
      ),
      interval:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}interval'],
          )!,
      softIndex:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}soft_index'],
          )!,
      image: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image'],
      ),
    );
  }

  @override
  $ReminderTableTable createAlias(String alias) {
    return $ReminderTableTable(attachedDatabase, alias);
  }
}

class reminder_drift extends DataClass implements Insertable<reminder_drift> {
  final int id;
  final String name;
  final DateTime? remindDate;
  final DateTime? createDate;
  final String? alert;
  final String? time;
  final String? repeat;
  final int interval;
  final int softIndex;
  final String? image;
  const reminder_drift({
    required this.id,
    required this.name,
    this.remindDate,
    this.createDate,
    this.alert,
    this.time,
    this.repeat,
    required this.interval,
    required this.softIndex,
    this.image,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || remindDate != null) {
      map['remind_date'] = Variable<DateTime>(remindDate);
    }
    if (!nullToAbsent || createDate != null) {
      map['create_date'] = Variable<DateTime>(createDate);
    }
    if (!nullToAbsent || alert != null) {
      map['alert'] = Variable<String>(alert);
    }
    if (!nullToAbsent || time != null) {
      map['time'] = Variable<String>(time);
    }
    if (!nullToAbsent || repeat != null) {
      map['repeat'] = Variable<String>(repeat);
    }
    map['interval'] = Variable<int>(interval);
    map['soft_index'] = Variable<int>(softIndex);
    if (!nullToAbsent || image != null) {
      map['image'] = Variable<String>(image);
    }
    return map;
  }

  ReminderTableCompanion toCompanion(bool nullToAbsent) {
    return ReminderTableCompanion(
      id: Value(id),
      name: Value(name),
      remindDate:
          remindDate == null && nullToAbsent
              ? const Value.absent()
              : Value(remindDate),
      createDate:
          createDate == null && nullToAbsent
              ? const Value.absent()
              : Value(createDate),
      alert:
          alert == null && nullToAbsent ? const Value.absent() : Value(alert),
      time: time == null && nullToAbsent ? const Value.absent() : Value(time),
      repeat:
          repeat == null && nullToAbsent ? const Value.absent() : Value(repeat),
      interval: Value(interval),
      softIndex: Value(softIndex),
      image:
          image == null && nullToAbsent ? const Value.absent() : Value(image),
    );
  }

  factory reminder_drift.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return reminder_drift(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      remindDate: serializer.fromJson<DateTime?>(json['remindDate']),
      createDate: serializer.fromJson<DateTime?>(json['createDate']),
      alert: serializer.fromJson<String?>(json['alert']),
      time: serializer.fromJson<String?>(json['time']),
      repeat: serializer.fromJson<String?>(json['repeat']),
      interval: serializer.fromJson<int>(json['interval']),
      softIndex: serializer.fromJson<int>(json['softIndex']),
      image: serializer.fromJson<String?>(json['image']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'remindDate': serializer.toJson<DateTime?>(remindDate),
      'createDate': serializer.toJson<DateTime?>(createDate),
      'alert': serializer.toJson<String?>(alert),
      'time': serializer.toJson<String?>(time),
      'repeat': serializer.toJson<String?>(repeat),
      'interval': serializer.toJson<int>(interval),
      'softIndex': serializer.toJson<int>(softIndex),
      'image': serializer.toJson<String?>(image),
    };
  }

  reminder_drift copyWith({
    int? id,
    String? name,
    Value<DateTime?> remindDate = const Value.absent(),
    Value<DateTime?> createDate = const Value.absent(),
    Value<String?> alert = const Value.absent(),
    Value<String?> time = const Value.absent(),
    Value<String?> repeat = const Value.absent(),
    int? interval,
    int? softIndex,
    Value<String?> image = const Value.absent(),
  }) => reminder_drift(
    id: id ?? this.id,
    name: name ?? this.name,
    remindDate: remindDate.present ? remindDate.value : this.remindDate,
    createDate: createDate.present ? createDate.value : this.createDate,
    alert: alert.present ? alert.value : this.alert,
    time: time.present ? time.value : this.time,
    repeat: repeat.present ? repeat.value : this.repeat,
    interval: interval ?? this.interval,
    softIndex: softIndex ?? this.softIndex,
    image: image.present ? image.value : this.image,
  );
  reminder_drift copyWithCompanion(ReminderTableCompanion data) {
    return reminder_drift(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      remindDate:
          data.remindDate.present ? data.remindDate.value : this.remindDate,
      createDate:
          data.createDate.present ? data.createDate.value : this.createDate,
      alert: data.alert.present ? data.alert.value : this.alert,
      time: data.time.present ? data.time.value : this.time,
      repeat: data.repeat.present ? data.repeat.value : this.repeat,
      interval: data.interval.present ? data.interval.value : this.interval,
      softIndex: data.softIndex.present ? data.softIndex.value : this.softIndex,
      image: data.image.present ? data.image.value : this.image,
    );
  }

  @override
  String toString() {
    return (StringBuffer('reminder_drift(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('remindDate: $remindDate, ')
          ..write('createDate: $createDate, ')
          ..write('alert: $alert, ')
          ..write('time: $time, ')
          ..write('repeat: $repeat, ')
          ..write('interval: $interval, ')
          ..write('softIndex: $softIndex, ')
          ..write('image: $image')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    remindDate,
    createDate,
    alert,
    time,
    repeat,
    interval,
    softIndex,
    image,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is reminder_drift &&
          other.id == this.id &&
          other.name == this.name &&
          other.remindDate == this.remindDate &&
          other.createDate == this.createDate &&
          other.alert == this.alert &&
          other.time == this.time &&
          other.repeat == this.repeat &&
          other.interval == this.interval &&
          other.softIndex == this.softIndex &&
          other.image == this.image);
}

class ReminderTableCompanion extends UpdateCompanion<reminder_drift> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime?> remindDate;
  final Value<DateTime?> createDate;
  final Value<String?> alert;
  final Value<String?> time;
  final Value<String?> repeat;
  final Value<int> interval;
  final Value<int> softIndex;
  final Value<String?> image;
  const ReminderTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.remindDate = const Value.absent(),
    this.createDate = const Value.absent(),
    this.alert = const Value.absent(),
    this.time = const Value.absent(),
    this.repeat = const Value.absent(),
    this.interval = const Value.absent(),
    this.softIndex = const Value.absent(),
    this.image = const Value.absent(),
  });
  ReminderTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.remindDate = const Value.absent(),
    this.createDate = const Value.absent(),
    this.alert = const Value.absent(),
    this.time = const Value.absent(),
    this.repeat = const Value.absent(),
    required int interval,
    this.softIndex = const Value.absent(),
    this.image = const Value.absent(),
  }) : name = Value(name),
       interval = Value(interval);
  static Insertable<reminder_drift> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? remindDate,
    Expression<DateTime>? createDate,
    Expression<String>? alert,
    Expression<String>? time,
    Expression<String>? repeat,
    Expression<int>? interval,
    Expression<int>? softIndex,
    Expression<String>? image,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (remindDate != null) 'remind_date': remindDate,
      if (createDate != null) 'create_date': createDate,
      if (alert != null) 'alert': alert,
      if (time != null) 'time': time,
      if (repeat != null) 'repeat': repeat,
      if (interval != null) 'interval': interval,
      if (softIndex != null) 'soft_index': softIndex,
      if (image != null) 'image': image,
    });
  }

  ReminderTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime?>? remindDate,
    Value<DateTime?>? createDate,
    Value<String?>? alert,
    Value<String?>? time,
    Value<String?>? repeat,
    Value<int>? interval,
    Value<int>? softIndex,
    Value<String?>? image,
  }) {
    return ReminderTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      remindDate: remindDate ?? this.remindDate,
      createDate: createDate ?? this.createDate,
      alert: alert ?? this.alert,
      time: time ?? this.time,
      repeat: repeat ?? this.repeat,
      interval: interval ?? this.interval,
      softIndex: softIndex ?? this.softIndex,
      image: image ?? this.image,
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
    if (remindDate.present) {
      map['remind_date'] = Variable<DateTime>(remindDate.value);
    }
    if (createDate.present) {
      map['create_date'] = Variable<DateTime>(createDate.value);
    }
    if (alert.present) {
      map['alert'] = Variable<String>(alert.value);
    }
    if (time.present) {
      map['time'] = Variable<String>(time.value);
    }
    if (repeat.present) {
      map['repeat'] = Variable<String>(repeat.value);
    }
    if (interval.present) {
      map['interval'] = Variable<int>(interval.value);
    }
    if (softIndex.present) {
      map['soft_index'] = Variable<int>(softIndex.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('remindDate: $remindDate, ')
          ..write('createDate: $createDate, ')
          ..write('alert: $alert, ')
          ..write('time: $time, ')
          ..write('repeat: $repeat, ')
          ..write('interval: $interval, ')
          ..write('softIndex: $softIndex, ')
          ..write('image: $image')
          ..write(')'))
        .toString();
  }
}

class $ScheduleTableTable extends ScheduleTable
    with TableInfo<$ScheduleTableTable, schedule_drift> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScheduleTableTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 255),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beginMeta = const VerificationMeta('begin');
  @override
  late final GeneratedColumn<String> begin = GeneratedColumn<String>(
    'begin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMeta = const VerificationMeta('end');
  @override
  late final GeneratedColumn<String> end = GeneratedColumn<String>(
    'end',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, begin, end];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schedule_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<schedule_drift> instance, {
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
    if (data.containsKey('begin')) {
      context.handle(
        _beginMeta,
        begin.isAcceptableOrUnknown(data['begin']!, _beginMeta),
      );
    } else if (isInserting) {
      context.missing(_beginMeta);
    }
    if (data.containsKey('end')) {
      context.handle(
        _endMeta,
        end.isAcceptableOrUnknown(data['end']!, _endMeta),
      );
    } else if (isInserting) {
      context.missing(_endMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  schedule_drift map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return schedule_drift(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      begin:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}begin'],
          )!,
      end:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}end'],
          )!,
    );
  }

  @override
  $ScheduleTableTable createAlias(String alias) {
    return $ScheduleTableTable(attachedDatabase, alias);
  }
}

class schedule_drift extends DataClass implements Insertable<schedule_drift> {
  final int id;
  final String name;
  final String begin;
  final String end;
  const schedule_drift({
    required this.id,
    required this.name,
    required this.begin,
    required this.end,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['begin'] = Variable<String>(begin);
    map['end'] = Variable<String>(end);
    return map;
  }

  ScheduleTableCompanion toCompanion(bool nullToAbsent) {
    return ScheduleTableCompanion(
      id: Value(id),
      name: Value(name),
      begin: Value(begin),
      end: Value(end),
    );
  }

  factory schedule_drift.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return schedule_drift(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      begin: serializer.fromJson<String>(json['begin']),
      end: serializer.fromJson<String>(json['end']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'begin': serializer.toJson<String>(begin),
      'end': serializer.toJson<String>(end),
    };
  }

  schedule_drift copyWith({
    int? id,
    String? name,
    String? begin,
    String? end,
  }) => schedule_drift(
    id: id ?? this.id,
    name: name ?? this.name,
    begin: begin ?? this.begin,
    end: end ?? this.end,
  );
  schedule_drift copyWithCompanion(ScheduleTableCompanion data) {
    return schedule_drift(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      begin: data.begin.present ? data.begin.value : this.begin,
      end: data.end.present ? data.end.value : this.end,
    );
  }

  @override
  String toString() {
    return (StringBuffer('schedule_drift(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('begin: $begin, ')
          ..write('end: $end')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, begin, end);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is schedule_drift &&
          other.id == this.id &&
          other.name == this.name &&
          other.begin == this.begin &&
          other.end == this.end);
}

class ScheduleTableCompanion extends UpdateCompanion<schedule_drift> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> begin;
  final Value<String> end;
  const ScheduleTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.begin = const Value.absent(),
    this.end = const Value.absent(),
  });
  ScheduleTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String begin,
    required String end,
  }) : name = Value(name),
       begin = Value(begin),
       end = Value(end);
  static Insertable<schedule_drift> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? begin,
    Expression<String>? end,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (begin != null) 'begin': begin,
      if (end != null) 'end': end,
    });
  }

  ScheduleTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? begin,
    Value<String>? end,
  }) {
    return ScheduleTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      begin: begin ?? this.begin,
      end: end ?? this.end,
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
    if (begin.present) {
      map['begin'] = Variable<String>(begin.value);
    }
    if (end.present) {
      map['end'] = Variable<String>(end.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScheduleTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('begin: $begin, ')
          ..write('end: $end')
          ..write(')'))
        .toString();
  }
}

class $TranscriptTableTable extends TranscriptTable
    with TableInfo<$TranscriptTableTable, transcript_drift> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TranscriptTableTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 255),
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
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _languageAMeta = const VerificationMeta(
    'languageA',
  );
  @override
  late final GeneratedColumn<String> languageA = GeneratedColumn<String>(
    'language_a',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _languageBMeta = const VerificationMeta(
    'languageB',
  );
  @override
  late final GeneratedColumn<String> languageB = GeneratedColumn<String>(
    'language_b',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('two_way'),
  );
  static const VerificationMeta _languagesMeta = const VerificationMeta(
    'languages',
  );
  @override
  late final GeneratedColumn<String> languages = GeneratedColumn<String>(
    'languages',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    createdAt,
    durationMs,
    languageA,
    languageB,
    mode,
    languages,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transcript_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<transcript_drift> instance, {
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
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('language_a')) {
      context.handle(
        _languageAMeta,
        languageA.isAcceptableOrUnknown(data['language_a']!, _languageAMeta),
      );
    } else if (isInserting) {
      context.missing(_languageAMeta);
    }
    if (data.containsKey('language_b')) {
      context.handle(
        _languageBMeta,
        languageB.isAcceptableOrUnknown(data['language_b']!, _languageBMeta),
      );
    } else if (isInserting) {
      context.missing(_languageBMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    }
    if (data.containsKey('languages')) {
      context.handle(
        _languagesMeta,
        languages.isAcceptableOrUnknown(data['languages']!, _languagesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  transcript_drift map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return transcript_drift(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
      durationMs:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}duration_ms'],
          )!,
      languageA:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}language_a'],
          )!,
      languageB:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}language_b'],
          )!,
      mode:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}mode'],
          )!,
      languages:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}languages'],
          )!,
    );
  }

  @override
  $TranscriptTableTable createAlias(String alias) {
    return $TranscriptTableTable(attachedDatabase, alias);
  }
}

class transcript_drift extends DataClass
    implements Insertable<transcript_drift> {
  final int id;
  final String name;
  final DateTime createdAt;
  final int durationMs;

  /// Legacy (v2): the two-way pair. Still filled with the first 2 languages.
  final String languageA;
  final String languageB;

  /// `TranslateMode.value`. v2 rows were all two-way.
  final String mode;

  /// Comma-separated language codes, see `TranslateConfig.languages`.
  final String languages;
  const transcript_drift({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.durationMs,
    required this.languageA,
    required this.languageB,
    required this.mode,
    required this.languages,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['duration_ms'] = Variable<int>(durationMs);
    map['language_a'] = Variable<String>(languageA);
    map['language_b'] = Variable<String>(languageB);
    map['mode'] = Variable<String>(mode);
    map['languages'] = Variable<String>(languages);
    return map;
  }

  TranscriptTableCompanion toCompanion(bool nullToAbsent) {
    return TranscriptTableCompanion(
      id: Value(id),
      name: Value(name),
      createdAt: Value(createdAt),
      durationMs: Value(durationMs),
      languageA: Value(languageA),
      languageB: Value(languageB),
      mode: Value(mode),
      languages: Value(languages),
    );
  }

  factory transcript_drift.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return transcript_drift(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      languageA: serializer.fromJson<String>(json['languageA']),
      languageB: serializer.fromJson<String>(json['languageB']),
      mode: serializer.fromJson<String>(json['mode']),
      languages: serializer.fromJson<String>(json['languages']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'durationMs': serializer.toJson<int>(durationMs),
      'languageA': serializer.toJson<String>(languageA),
      'languageB': serializer.toJson<String>(languageB),
      'mode': serializer.toJson<String>(mode),
      'languages': serializer.toJson<String>(languages),
    };
  }

  transcript_drift copyWith({
    int? id,
    String? name,
    DateTime? createdAt,
    int? durationMs,
    String? languageA,
    String? languageB,
    String? mode,
    String? languages,
  }) => transcript_drift(
    id: id ?? this.id,
    name: name ?? this.name,
    createdAt: createdAt ?? this.createdAt,
    durationMs: durationMs ?? this.durationMs,
    languageA: languageA ?? this.languageA,
    languageB: languageB ?? this.languageB,
    mode: mode ?? this.mode,
    languages: languages ?? this.languages,
  );
  transcript_drift copyWithCompanion(TranscriptTableCompanion data) {
    return transcript_drift(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      durationMs:
          data.durationMs.present ? data.durationMs.value : this.durationMs,
      languageA: data.languageA.present ? data.languageA.value : this.languageA,
      languageB: data.languageB.present ? data.languageB.value : this.languageB,
      mode: data.mode.present ? data.mode.value : this.mode,
      languages: data.languages.present ? data.languages.value : this.languages,
    );
  }

  @override
  String toString() {
    return (StringBuffer('transcript_drift(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('durationMs: $durationMs, ')
          ..write('languageA: $languageA, ')
          ..write('languageB: $languageB, ')
          ..write('mode: $mode, ')
          ..write('languages: $languages')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    createdAt,
    durationMs,
    languageA,
    languageB,
    mode,
    languages,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is transcript_drift &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAt == this.createdAt &&
          other.durationMs == this.durationMs &&
          other.languageA == this.languageA &&
          other.languageB == this.languageB &&
          other.mode == this.mode &&
          other.languages == this.languages);
}

class TranscriptTableCompanion extends UpdateCompanion<transcript_drift> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> createdAt;
  final Value<int> durationMs;
  final Value<String> languageA;
  final Value<String> languageB;
  final Value<String> mode;
  final Value<String> languages;
  const TranscriptTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.languageA = const Value.absent(),
    this.languageB = const Value.absent(),
    this.mode = const Value.absent(),
    this.languages = const Value.absent(),
  });
  TranscriptTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime createdAt,
    this.durationMs = const Value.absent(),
    required String languageA,
    required String languageB,
    this.mode = const Value.absent(),
    this.languages = const Value.absent(),
  }) : name = Value(name),
       createdAt = Value(createdAt),
       languageA = Value(languageA),
       languageB = Value(languageB);
  static Insertable<transcript_drift> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
    Expression<int>? durationMs,
    Expression<String>? languageA,
    Expression<String>? languageB,
    Expression<String>? mode,
    Expression<String>? languages,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
      if (durationMs != null) 'duration_ms': durationMs,
      if (languageA != null) 'language_a': languageA,
      if (languageB != null) 'language_b': languageB,
      if (mode != null) 'mode': mode,
      if (languages != null) 'languages': languages,
    });
  }

  TranscriptTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? createdAt,
    Value<int>? durationMs,
    Value<String>? languageA,
    Value<String>? languageB,
    Value<String>? mode,
    Value<String>? languages,
  }) {
    return TranscriptTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      durationMs: durationMs ?? this.durationMs,
      languageA: languageA ?? this.languageA,
      languageB: languageB ?? this.languageB,
      mode: mode ?? this.mode,
      languages: languages ?? this.languages,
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
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (languageA.present) {
      map['language_a'] = Variable<String>(languageA.value);
    }
    if (languageB.present) {
      map['language_b'] = Variable<String>(languageB.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (languages.present) {
      map['languages'] = Variable<String>(languages.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TranscriptTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('durationMs: $durationMs, ')
          ..write('languageA: $languageA, ')
          ..write('languageB: $languageB, ')
          ..write('mode: $mode, ')
          ..write('languages: $languages')
          ..write(')'))
        .toString();
  }
}

class $TranscriptLineTableTable extends TranscriptLineTable
    with TableInfo<$TranscriptLineTableTable, transcript_line_drift> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TranscriptLineTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _transcriptIdMeta = const VerificationMeta(
    'transcriptId',
  );
  @override
  late final GeneratedColumn<int> transcriptId = GeneratedColumn<int>(
    'transcript_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES transcript_table (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _speakerMeta = const VerificationMeta(
    'speaker',
  );
  @override
  late final GeneratedColumn<String> speaker = GeneratedColumn<String>(
    'speaker',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _originalMeta = const VerificationMeta(
    'original',
  );
  @override
  late final GeneratedColumn<String> original = GeneratedColumn<String>(
    'original',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _translationMeta = const VerificationMeta(
    'translation',
  );
  @override
  late final GeneratedColumn<String> translation = GeneratedColumn<String>(
    'translation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    transcriptId,
    position,
    speaker,
    language,
    original,
    translation,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transcript_line_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<transcript_line_drift> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('transcript_id')) {
      context.handle(
        _transcriptIdMeta,
        transcriptId.isAcceptableOrUnknown(
          data['transcript_id']!,
          _transcriptIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transcriptIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('speaker')) {
      context.handle(
        _speakerMeta,
        speaker.isAcceptableOrUnknown(data['speaker']!, _speakerMeta),
      );
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    }
    if (data.containsKey('original')) {
      context.handle(
        _originalMeta,
        original.isAcceptableOrUnknown(data['original']!, _originalMeta),
      );
    } else if (isInserting) {
      context.missing(_originalMeta);
    }
    if (data.containsKey('translation')) {
      context.handle(
        _translationMeta,
        translation.isAcceptableOrUnknown(
          data['translation']!,
          _translationMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {transcriptId, position},
  ];
  @override
  transcript_line_drift map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return transcript_line_drift(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      transcriptId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}transcript_id'],
          )!,
      position:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}position'],
          )!,
      speaker: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}speaker'],
      ),
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      ),
      original:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}original'],
          )!,
      translation:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}translation'],
          )!,
    );
  }

  @override
  $TranscriptLineTableTable createAlias(String alias) {
    return $TranscriptLineTableTable(attachedDatabase, alias);
  }
}

class transcript_line_drift extends DataClass
    implements Insertable<transcript_line_drift> {
  final int id;
  final int transcriptId;
  final int position;
  final String? speaker;
  final String? language;
  final String original;
  final String translation;
  const transcript_line_drift({
    required this.id,
    required this.transcriptId,
    required this.position,
    this.speaker,
    this.language,
    required this.original,
    required this.translation,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['transcript_id'] = Variable<int>(transcriptId);
    map['position'] = Variable<int>(position);
    if (!nullToAbsent || speaker != null) {
      map['speaker'] = Variable<String>(speaker);
    }
    if (!nullToAbsent || language != null) {
      map['language'] = Variable<String>(language);
    }
    map['original'] = Variable<String>(original);
    map['translation'] = Variable<String>(translation);
    return map;
  }

  TranscriptLineTableCompanion toCompanion(bool nullToAbsent) {
    return TranscriptLineTableCompanion(
      id: Value(id),
      transcriptId: Value(transcriptId),
      position: Value(position),
      speaker:
          speaker == null && nullToAbsent
              ? const Value.absent()
              : Value(speaker),
      language:
          language == null && nullToAbsent
              ? const Value.absent()
              : Value(language),
      original: Value(original),
      translation: Value(translation),
    );
  }

  factory transcript_line_drift.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return transcript_line_drift(
      id: serializer.fromJson<int>(json['id']),
      transcriptId: serializer.fromJson<int>(json['transcriptId']),
      position: serializer.fromJson<int>(json['position']),
      speaker: serializer.fromJson<String?>(json['speaker']),
      language: serializer.fromJson<String?>(json['language']),
      original: serializer.fromJson<String>(json['original']),
      translation: serializer.fromJson<String>(json['translation']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'transcriptId': serializer.toJson<int>(transcriptId),
      'position': serializer.toJson<int>(position),
      'speaker': serializer.toJson<String?>(speaker),
      'language': serializer.toJson<String?>(language),
      'original': serializer.toJson<String>(original),
      'translation': serializer.toJson<String>(translation),
    };
  }

  transcript_line_drift copyWith({
    int? id,
    int? transcriptId,
    int? position,
    Value<String?> speaker = const Value.absent(),
    Value<String?> language = const Value.absent(),
    String? original,
    String? translation,
  }) => transcript_line_drift(
    id: id ?? this.id,
    transcriptId: transcriptId ?? this.transcriptId,
    position: position ?? this.position,
    speaker: speaker.present ? speaker.value : this.speaker,
    language: language.present ? language.value : this.language,
    original: original ?? this.original,
    translation: translation ?? this.translation,
  );
  transcript_line_drift copyWithCompanion(TranscriptLineTableCompanion data) {
    return transcript_line_drift(
      id: data.id.present ? data.id.value : this.id,
      transcriptId:
          data.transcriptId.present
              ? data.transcriptId.value
              : this.transcriptId,
      position: data.position.present ? data.position.value : this.position,
      speaker: data.speaker.present ? data.speaker.value : this.speaker,
      language: data.language.present ? data.language.value : this.language,
      original: data.original.present ? data.original.value : this.original,
      translation:
          data.translation.present ? data.translation.value : this.translation,
    );
  }

  @override
  String toString() {
    return (StringBuffer('transcript_line_drift(')
          ..write('id: $id, ')
          ..write('transcriptId: $transcriptId, ')
          ..write('position: $position, ')
          ..write('speaker: $speaker, ')
          ..write('language: $language, ')
          ..write('original: $original, ')
          ..write('translation: $translation')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    transcriptId,
    position,
    speaker,
    language,
    original,
    translation,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is transcript_line_drift &&
          other.id == this.id &&
          other.transcriptId == this.transcriptId &&
          other.position == this.position &&
          other.speaker == this.speaker &&
          other.language == this.language &&
          other.original == this.original &&
          other.translation == this.translation);
}

class TranscriptLineTableCompanion
    extends UpdateCompanion<transcript_line_drift> {
  final Value<int> id;
  final Value<int> transcriptId;
  final Value<int> position;
  final Value<String?> speaker;
  final Value<String?> language;
  final Value<String> original;
  final Value<String> translation;
  const TranscriptLineTableCompanion({
    this.id = const Value.absent(),
    this.transcriptId = const Value.absent(),
    this.position = const Value.absent(),
    this.speaker = const Value.absent(),
    this.language = const Value.absent(),
    this.original = const Value.absent(),
    this.translation = const Value.absent(),
  });
  TranscriptLineTableCompanion.insert({
    this.id = const Value.absent(),
    required int transcriptId,
    required int position,
    this.speaker = const Value.absent(),
    this.language = const Value.absent(),
    required String original,
    this.translation = const Value.absent(),
  }) : transcriptId = Value(transcriptId),
       position = Value(position),
       original = Value(original);
  static Insertable<transcript_line_drift> custom({
    Expression<int>? id,
    Expression<int>? transcriptId,
    Expression<int>? position,
    Expression<String>? speaker,
    Expression<String>? language,
    Expression<String>? original,
    Expression<String>? translation,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (transcriptId != null) 'transcript_id': transcriptId,
      if (position != null) 'position': position,
      if (speaker != null) 'speaker': speaker,
      if (language != null) 'language': language,
      if (original != null) 'original': original,
      if (translation != null) 'translation': translation,
    });
  }

  TranscriptLineTableCompanion copyWith({
    Value<int>? id,
    Value<int>? transcriptId,
    Value<int>? position,
    Value<String?>? speaker,
    Value<String?>? language,
    Value<String>? original,
    Value<String>? translation,
  }) {
    return TranscriptLineTableCompanion(
      id: id ?? this.id,
      transcriptId: transcriptId ?? this.transcriptId,
      position: position ?? this.position,
      speaker: speaker ?? this.speaker,
      language: language ?? this.language,
      original: original ?? this.original,
      translation: translation ?? this.translation,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (transcriptId.present) {
      map['transcript_id'] = Variable<int>(transcriptId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (speaker.present) {
      map['speaker'] = Variable<String>(speaker.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (original.present) {
      map['original'] = Variable<String>(original.value);
    }
    if (translation.present) {
      map['translation'] = Variable<String>(translation.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TranscriptLineTableCompanion(')
          ..write('id: $id, ')
          ..write('transcriptId: $transcriptId, ')
          ..write('position: $position, ')
          ..write('speaker: $speaker, ')
          ..write('language: $language, ')
          ..write('original: $original, ')
          ..write('translation: $translation')
          ..write(')'))
        .toString();
  }
}

class $FlashcardCategoryTableTable extends FlashcardCategoryTable
    with TableInfo<$FlashcardCategoryTableTable, flashcard_category_drift> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlashcardCategoryTableTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 255),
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
  @override
  List<GeneratedColumn> get $columns => [id, name, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flashcard_category_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<flashcard_category_drift> instance, {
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
  flashcard_category_drift map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return flashcard_category_drift(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
    );
  }

  @override
  $FlashcardCategoryTableTable createAlias(String alias) {
    return $FlashcardCategoryTableTable(attachedDatabase, alias);
  }
}

class flashcard_category_drift extends DataClass
    implements Insertable<flashcard_category_drift> {
  final int id;
  final String name;
  final DateTime createdAt;
  const flashcard_category_drift({
    required this.id,
    required this.name,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FlashcardCategoryTableCompanion toCompanion(bool nullToAbsent) {
    return FlashcardCategoryTableCompanion(
      id: Value(id),
      name: Value(name),
      createdAt: Value(createdAt),
    );
  }

  factory flashcard_category_drift.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return flashcard_category_drift(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  flashcard_category_drift copyWith({
    int? id,
    String? name,
    DateTime? createdAt,
  }) => flashcard_category_drift(
    id: id ?? this.id,
    name: name ?? this.name,
    createdAt: createdAt ?? this.createdAt,
  );
  flashcard_category_drift copyWithCompanion(
    FlashcardCategoryTableCompanion data,
  ) {
    return flashcard_category_drift(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('flashcard_category_drift(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is flashcard_category_drift &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAt == this.createdAt);
}

class FlashcardCategoryTableCompanion
    extends UpdateCompanion<flashcard_category_drift> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> createdAt;
  const FlashcardCategoryTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FlashcardCategoryTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime createdAt,
  }) : name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<flashcard_category_drift> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FlashcardCategoryTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? createdAt,
  }) {
    return FlashcardCategoryTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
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
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FlashcardCategoryTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FlashcardTableTable extends FlashcardTable
    with TableInfo<$FlashcardTableTable, flashcard_drift> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlashcardTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES flashcard_category_table (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<int> number = GeneratedColumn<int>(
    'number',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  static const VerificationMeta _explainMeta = const VerificationMeta(
    'explain',
  );
  @override
  late final GeneratedColumn<String> explain = GeneratedColumn<String>(
    'explain',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _rememberedAtMeta = const VerificationMeta(
    'rememberedAt',
  );
  @override
  late final GeneratedColumn<DateTime> rememberedAt = GeneratedColumn<DateTime>(
    'remembered_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    number,
    title,
    explain,
    rememberedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flashcard_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<flashcard_drift> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('explain')) {
      context.handle(
        _explainMeta,
        explain.isAcceptableOrUnknown(data['explain']!, _explainMeta),
      );
    }
    if (data.containsKey('remembered_at')) {
      context.handle(
        _rememberedAtMeta,
        rememberedAt.isAcceptableOrUnknown(
          data['remembered_at']!,
          _rememberedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  flashcard_drift map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return flashcard_drift(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      categoryId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}category_id'],
          )!,
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number'],
      ),
      title:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}title'],
          )!,
      explain:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}explain'],
          )!,
      rememberedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}remembered_at'],
      ),
    );
  }

  @override
  $FlashcardTableTable createAlias(String alias) {
    return $FlashcardTableTable(attachedDatabase, alias);
  }
}

class flashcard_drift extends DataClass implements Insertable<flashcard_drift> {
  final int id;
  final int categoryId;

  /// The card's number in its file in `assets/docs`. It identifies the card,
  /// so its text can change without losing [rememberedAt].
  final int? number;
  final String title;
  final String explain;

  /// Null until the user marks the card as remembered.
  final DateTime? rememberedAt;
  const flashcard_drift({
    required this.id,
    required this.categoryId,
    this.number,
    required this.title,
    required this.explain,
    this.rememberedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['category_id'] = Variable<int>(categoryId);
    if (!nullToAbsent || number != null) {
      map['number'] = Variable<int>(number);
    }
    map['title'] = Variable<String>(title);
    map['explain'] = Variable<String>(explain);
    if (!nullToAbsent || rememberedAt != null) {
      map['remembered_at'] = Variable<DateTime>(rememberedAt);
    }
    return map;
  }

  FlashcardTableCompanion toCompanion(bool nullToAbsent) {
    return FlashcardTableCompanion(
      id: Value(id),
      categoryId: Value(categoryId),
      number:
          number == null && nullToAbsent ? const Value.absent() : Value(number),
      title: Value(title),
      explain: Value(explain),
      rememberedAt:
          rememberedAt == null && nullToAbsent
              ? const Value.absent()
              : Value(rememberedAt),
    );
  }

  factory flashcard_drift.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return flashcard_drift(
      id: serializer.fromJson<int>(json['id']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      number: serializer.fromJson<int?>(json['number']),
      title: serializer.fromJson<String>(json['title']),
      explain: serializer.fromJson<String>(json['explain']),
      rememberedAt: serializer.fromJson<DateTime?>(json['rememberedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'categoryId': serializer.toJson<int>(categoryId),
      'number': serializer.toJson<int?>(number),
      'title': serializer.toJson<String>(title),
      'explain': serializer.toJson<String>(explain),
      'rememberedAt': serializer.toJson<DateTime?>(rememberedAt),
    };
  }

  flashcard_drift copyWith({
    int? id,
    int? categoryId,
    Value<int?> number = const Value.absent(),
    String? title,
    String? explain,
    Value<DateTime?> rememberedAt = const Value.absent(),
  }) => flashcard_drift(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    number: number.present ? number.value : this.number,
    title: title ?? this.title,
    explain: explain ?? this.explain,
    rememberedAt: rememberedAt.present ? rememberedAt.value : this.rememberedAt,
  );
  flashcard_drift copyWithCompanion(FlashcardTableCompanion data) {
    return flashcard_drift(
      id: data.id.present ? data.id.value : this.id,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      number: data.number.present ? data.number.value : this.number,
      title: data.title.present ? data.title.value : this.title,
      explain: data.explain.present ? data.explain.value : this.explain,
      rememberedAt:
          data.rememberedAt.present
              ? data.rememberedAt.value
              : this.rememberedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('flashcard_drift(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('number: $number, ')
          ..write('title: $title, ')
          ..write('explain: $explain, ')
          ..write('rememberedAt: $rememberedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, categoryId, number, title, explain, rememberedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is flashcard_drift &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.number == this.number &&
          other.title == this.title &&
          other.explain == this.explain &&
          other.rememberedAt == this.rememberedAt);
}

class FlashcardTableCompanion extends UpdateCompanion<flashcard_drift> {
  final Value<int> id;
  final Value<int> categoryId;
  final Value<int?> number;
  final Value<String> title;
  final Value<String> explain;
  final Value<DateTime?> rememberedAt;
  const FlashcardTableCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.number = const Value.absent(),
    this.title = const Value.absent(),
    this.explain = const Value.absent(),
    this.rememberedAt = const Value.absent(),
  });
  FlashcardTableCompanion.insert({
    this.id = const Value.absent(),
    required int categoryId,
    this.number = const Value.absent(),
    required String title,
    this.explain = const Value.absent(),
    this.rememberedAt = const Value.absent(),
  }) : categoryId = Value(categoryId),
       title = Value(title);
  static Insertable<flashcard_drift> custom({
    Expression<int>? id,
    Expression<int>? categoryId,
    Expression<int>? number,
    Expression<String>? title,
    Expression<String>? explain,
    Expression<DateTime>? rememberedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (number != null) 'number': number,
      if (title != null) 'title': title,
      if (explain != null) 'explain': explain,
      if (rememberedAt != null) 'remembered_at': rememberedAt,
    });
  }

  FlashcardTableCompanion copyWith({
    Value<int>? id,
    Value<int>? categoryId,
    Value<int?>? number,
    Value<String>? title,
    Value<String>? explain,
    Value<DateTime?>? rememberedAt,
  }) {
    return FlashcardTableCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      number: number ?? this.number,
      title: title ?? this.title,
      explain: explain ?? this.explain,
      rememberedAt: rememberedAt ?? this.rememberedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (number.present) {
      map['number'] = Variable<int>(number.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (explain.present) {
      map['explain'] = Variable<String>(explain.value);
    }
    if (rememberedAt.present) {
      map['remembered_at'] = Variable<DateTime>(rememberedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FlashcardTableCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('number: $number, ')
          ..write('title: $title, ')
          ..write('explain: $explain, ')
          ..write('rememberedAt: $rememberedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ReminderTableTable reminderTable = $ReminderTableTable(this);
  late final $ScheduleTableTable scheduleTable = $ScheduleTableTable(this);
  late final $TranscriptTableTable transcriptTable = $TranscriptTableTable(
    this,
  );
  late final $TranscriptLineTableTable transcriptLineTable =
      $TranscriptLineTableTable(this);
  late final $FlashcardCategoryTableTable flashcardCategoryTable =
      $FlashcardCategoryTableTable(this);
  late final $FlashcardTableTable flashcardTable = $FlashcardTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    reminderTable,
    scheduleTable,
    transcriptTable,
    transcriptLineTable,
    flashcardCategoryTable,
    flashcardTable,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'transcript_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transcript_line_table', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'flashcard_category_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('flashcard_table', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ReminderTableTableCreateCompanionBuilder =
    ReminderTableCompanion Function({
      Value<int> id,
      required String name,
      Value<DateTime?> remindDate,
      Value<DateTime?> createDate,
      Value<String?> alert,
      Value<String?> time,
      Value<String?> repeat,
      required int interval,
      Value<int> softIndex,
      Value<String?> image,
    });
typedef $$ReminderTableTableUpdateCompanionBuilder =
    ReminderTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime?> remindDate,
      Value<DateTime?> createDate,
      Value<String?> alert,
      Value<String?> time,
      Value<String?> repeat,
      Value<int> interval,
      Value<int> softIndex,
      Value<String?> image,
    });

class $$ReminderTableTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderTableTable> {
  $$ReminderTableTableFilterComposer({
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

  ColumnFilters<DateTime> get remindDate => $composableBuilder(
    column: $table.remindDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createDate => $composableBuilder(
    column: $table.createDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alert => $composableBuilder(
    column: $table.alert,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get repeat => $composableBuilder(
    column: $table.repeat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get interval => $composableBuilder(
    column: $table.interval,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get softIndex => $composableBuilder(
    column: $table.softIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReminderTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderTableTable> {
  $$ReminderTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get remindDate => $composableBuilder(
    column: $table.remindDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createDate => $composableBuilder(
    column: $table.createDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alert => $composableBuilder(
    column: $table.alert,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repeat => $composableBuilder(
    column: $table.repeat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get interval => $composableBuilder(
    column: $table.interval,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get softIndex => $composableBuilder(
    column: $table.softIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReminderTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderTableTable> {
  $$ReminderTableTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get remindDate => $composableBuilder(
    column: $table.remindDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createDate => $composableBuilder(
    column: $table.createDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alert =>
      $composableBuilder(column: $table.alert, builder: (column) => column);

  GeneratedColumn<String> get time =>
      $composableBuilder(column: $table.time, builder: (column) => column);

  GeneratedColumn<String> get repeat =>
      $composableBuilder(column: $table.repeat, builder: (column) => column);

  GeneratedColumn<int> get interval =>
      $composableBuilder(column: $table.interval, builder: (column) => column);

  GeneratedColumn<int> get softIndex =>
      $composableBuilder(column: $table.softIndex, builder: (column) => column);

  GeneratedColumn<String> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);
}

class $$ReminderTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderTableTable,
          reminder_drift,
          $$ReminderTableTableFilterComposer,
          $$ReminderTableTableOrderingComposer,
          $$ReminderTableTableAnnotationComposer,
          $$ReminderTableTableCreateCompanionBuilder,
          $$ReminderTableTableUpdateCompanionBuilder,
          (
            reminder_drift,
            BaseReferences<_$AppDatabase, $ReminderTableTable, reminder_drift>,
          ),
          reminder_drift,
          PrefetchHooks Function()
        > {
  $$ReminderTableTableTableManager(_$AppDatabase db, $ReminderTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ReminderTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$ReminderTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ReminderTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime?> remindDate = const Value.absent(),
                Value<DateTime?> createDate = const Value.absent(),
                Value<String?> alert = const Value.absent(),
                Value<String?> time = const Value.absent(),
                Value<String?> repeat = const Value.absent(),
                Value<int> interval = const Value.absent(),
                Value<int> softIndex = const Value.absent(),
                Value<String?> image = const Value.absent(),
              }) => ReminderTableCompanion(
                id: id,
                name: name,
                remindDate: remindDate,
                createDate: createDate,
                alert: alert,
                time: time,
                repeat: repeat,
                interval: interval,
                softIndex: softIndex,
                image: image,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<DateTime?> remindDate = const Value.absent(),
                Value<DateTime?> createDate = const Value.absent(),
                Value<String?> alert = const Value.absent(),
                Value<String?> time = const Value.absent(),
                Value<String?> repeat = const Value.absent(),
                required int interval,
                Value<int> softIndex = const Value.absent(),
                Value<String?> image = const Value.absent(),
              }) => ReminderTableCompanion.insert(
                id: id,
                name: name,
                remindDate: remindDate,
                createDate: createDate,
                alert: alert,
                time: time,
                repeat: repeat,
                interval: interval,
                softIndex: softIndex,
                image: image,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReminderTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderTableTable,
      reminder_drift,
      $$ReminderTableTableFilterComposer,
      $$ReminderTableTableOrderingComposer,
      $$ReminderTableTableAnnotationComposer,
      $$ReminderTableTableCreateCompanionBuilder,
      $$ReminderTableTableUpdateCompanionBuilder,
      (
        reminder_drift,
        BaseReferences<_$AppDatabase, $ReminderTableTable, reminder_drift>,
      ),
      reminder_drift,
      PrefetchHooks Function()
    >;
typedef $$ScheduleTableTableCreateCompanionBuilder =
    ScheduleTableCompanion Function({
      Value<int> id,
      required String name,
      required String begin,
      required String end,
    });
typedef $$ScheduleTableTableUpdateCompanionBuilder =
    ScheduleTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> begin,
      Value<String> end,
    });

class $$ScheduleTableTableFilterComposer
    extends Composer<_$AppDatabase, $ScheduleTableTable> {
  $$ScheduleTableTableFilterComposer({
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

  ColumnFilters<String> get begin => $composableBuilder(
    column: $table.begin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get end => $composableBuilder(
    column: $table.end,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ScheduleTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ScheduleTableTable> {
  $$ScheduleTableTableOrderingComposer({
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

  ColumnOrderings<String> get begin => $composableBuilder(
    column: $table.begin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get end => $composableBuilder(
    column: $table.end,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ScheduleTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScheduleTableTable> {
  $$ScheduleTableTableAnnotationComposer({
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

  GeneratedColumn<String> get begin =>
      $composableBuilder(column: $table.begin, builder: (column) => column);

  GeneratedColumn<String> get end =>
      $composableBuilder(column: $table.end, builder: (column) => column);
}

class $$ScheduleTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScheduleTableTable,
          schedule_drift,
          $$ScheduleTableTableFilterComposer,
          $$ScheduleTableTableOrderingComposer,
          $$ScheduleTableTableAnnotationComposer,
          $$ScheduleTableTableCreateCompanionBuilder,
          $$ScheduleTableTableUpdateCompanionBuilder,
          (
            schedule_drift,
            BaseReferences<_$AppDatabase, $ScheduleTableTable, schedule_drift>,
          ),
          schedule_drift,
          PrefetchHooks Function()
        > {
  $$ScheduleTableTableTableManager(_$AppDatabase db, $ScheduleTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ScheduleTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$ScheduleTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ScheduleTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> begin = const Value.absent(),
                Value<String> end = const Value.absent(),
              }) => ScheduleTableCompanion(
                id: id,
                name: name,
                begin: begin,
                end: end,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String begin,
                required String end,
              }) => ScheduleTableCompanion.insert(
                id: id,
                name: name,
                begin: begin,
                end: end,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ScheduleTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScheduleTableTable,
      schedule_drift,
      $$ScheduleTableTableFilterComposer,
      $$ScheduleTableTableOrderingComposer,
      $$ScheduleTableTableAnnotationComposer,
      $$ScheduleTableTableCreateCompanionBuilder,
      $$ScheduleTableTableUpdateCompanionBuilder,
      (
        schedule_drift,
        BaseReferences<_$AppDatabase, $ScheduleTableTable, schedule_drift>,
      ),
      schedule_drift,
      PrefetchHooks Function()
    >;
typedef $$TranscriptTableTableCreateCompanionBuilder =
    TranscriptTableCompanion Function({
      Value<int> id,
      required String name,
      required DateTime createdAt,
      Value<int> durationMs,
      required String languageA,
      required String languageB,
      Value<String> mode,
      Value<String> languages,
    });
typedef $$TranscriptTableTableUpdateCompanionBuilder =
    TranscriptTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> createdAt,
      Value<int> durationMs,
      Value<String> languageA,
      Value<String> languageB,
      Value<String> mode,
      Value<String> languages,
    });

final class $$TranscriptTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $TranscriptTableTable, transcript_drift> {
  $$TranscriptTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $TranscriptLineTableTable,
    List<transcript_line_drift>
  >
  _transcriptLineTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transcriptLineTable,
        aliasName: 'transcript_table__id__transcript_line_table__transcript_id',
      );

  $$TranscriptLineTableTableProcessedTableManager get transcriptLineTableRefs {
    final manager = $$TranscriptLineTableTableTableManager(
      $_db,
      $_db.transcriptLineTable,
    ).filter((f) => f.transcriptId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transcriptLineTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TranscriptTableTableFilterComposer
    extends Composer<_$AppDatabase, $TranscriptTableTable> {
  $$TranscriptTableTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageA => $composableBuilder(
    column: $table.languageA,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageB => $composableBuilder(
    column: $table.languageB,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languages => $composableBuilder(
    column: $table.languages,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transcriptLineTableRefs(
    Expression<bool> Function($$TranscriptLineTableTableFilterComposer f) f,
  ) {
    final $$TranscriptLineTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transcriptLineTable,
      getReferencedColumn: (t) => t.transcriptId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TranscriptLineTableTableFilterComposer(
            $db: $db,
            $table: $db.transcriptLineTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TranscriptTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TranscriptTableTable> {
  $$TranscriptTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageA => $composableBuilder(
    column: $table.languageA,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageB => $composableBuilder(
    column: $table.languageB,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languages => $composableBuilder(
    column: $table.languages,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TranscriptTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TranscriptTableTable> {
  $$TranscriptTableTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get languageA =>
      $composableBuilder(column: $table.languageA, builder: (column) => column);

  GeneratedColumn<String> get languageB =>
      $composableBuilder(column: $table.languageB, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get languages =>
      $composableBuilder(column: $table.languages, builder: (column) => column);

  Expression<T> transcriptLineTableRefs<T extends Object>(
    Expression<T> Function($$TranscriptLineTableTableAnnotationComposer a) f,
  ) {
    final $$TranscriptLineTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transcriptLineTable,
          getReferencedColumn: (t) => t.transcriptId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TranscriptLineTableTableAnnotationComposer(
                $db: $db,
                $table: $db.transcriptLineTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TranscriptTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TranscriptTableTable,
          transcript_drift,
          $$TranscriptTableTableFilterComposer,
          $$TranscriptTableTableOrderingComposer,
          $$TranscriptTableTableAnnotationComposer,
          $$TranscriptTableTableCreateCompanionBuilder,
          $$TranscriptTableTableUpdateCompanionBuilder,
          (transcript_drift, $$TranscriptTableTableReferences),
          transcript_drift,
          PrefetchHooks Function({bool transcriptLineTableRefs})
        > {
  $$TranscriptTableTableTableManager(
    _$AppDatabase db,
    $TranscriptTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$TranscriptTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$TranscriptTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$TranscriptTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                Value<String> languageA = const Value.absent(),
                Value<String> languageB = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String> languages = const Value.absent(),
              }) => TranscriptTableCompanion(
                id: id,
                name: name,
                createdAt: createdAt,
                durationMs: durationMs,
                languageA: languageA,
                languageB: languageB,
                mode: mode,
                languages: languages,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime createdAt,
                Value<int> durationMs = const Value.absent(),
                required String languageA,
                required String languageB,
                Value<String> mode = const Value.absent(),
                Value<String> languages = const Value.absent(),
              }) => TranscriptTableCompanion.insert(
                id: id,
                name: name,
                createdAt: createdAt,
                durationMs: durationMs,
                languageA: languageA,
                languageB: languageB,
                mode: mode,
                languages: languages,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$TranscriptTableTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({transcriptLineTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (transcriptLineTableRefs) db.transcriptLineTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (transcriptLineTableRefs)
                    await $_getPrefetchedData<
                      transcript_drift,
                      $TranscriptTableTable,
                      transcript_line_drift
                    >(
                      currentTable: table,
                      referencedTable: $$TranscriptTableTableReferences
                          ._transcriptLineTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$TranscriptTableTableReferences(
                                db,
                                table,
                                p0,
                              ).transcriptLineTableRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.transcriptId == item.id,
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

typedef $$TranscriptTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TranscriptTableTable,
      transcript_drift,
      $$TranscriptTableTableFilterComposer,
      $$TranscriptTableTableOrderingComposer,
      $$TranscriptTableTableAnnotationComposer,
      $$TranscriptTableTableCreateCompanionBuilder,
      $$TranscriptTableTableUpdateCompanionBuilder,
      (transcript_drift, $$TranscriptTableTableReferences),
      transcript_drift,
      PrefetchHooks Function({bool transcriptLineTableRefs})
    >;
typedef $$TranscriptLineTableTableCreateCompanionBuilder =
    TranscriptLineTableCompanion Function({
      Value<int> id,
      required int transcriptId,
      required int position,
      Value<String?> speaker,
      Value<String?> language,
      required String original,
      Value<String> translation,
    });
typedef $$TranscriptLineTableTableUpdateCompanionBuilder =
    TranscriptLineTableCompanion Function({
      Value<int> id,
      Value<int> transcriptId,
      Value<int> position,
      Value<String?> speaker,
      Value<String?> language,
      Value<String> original,
      Value<String> translation,
    });

final class $$TranscriptLineTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TranscriptLineTableTable,
          transcript_line_drift
        > {
  $$TranscriptLineTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TranscriptTableTable _transcriptIdTable(_$AppDatabase db) =>
      db.transcriptTable.createAlias(
        'transcript_line_table__transcript_id__transcript_table__id',
      );

  $$TranscriptTableTableProcessedTableManager get transcriptId {
    final $_column = $_itemColumn<int>('transcript_id')!;

    final manager = $$TranscriptTableTableTableManager(
      $_db,
      $_db.transcriptTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_transcriptIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TranscriptLineTableTableFilterComposer
    extends Composer<_$AppDatabase, $TranscriptLineTableTable> {
  $$TranscriptLineTableTableFilterComposer({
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

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speaker => $composableBuilder(
    column: $table.speaker,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get original => $composableBuilder(
    column: $table.original,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnFilters(column),
  );

  $$TranscriptTableTableFilterComposer get transcriptId {
    final $$TranscriptTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transcriptId,
      referencedTable: $db.transcriptTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TranscriptTableTableFilterComposer(
            $db: $db,
            $table: $db.transcriptTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TranscriptLineTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TranscriptLineTableTable> {
  $$TranscriptLineTableTableOrderingComposer({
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

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speaker => $composableBuilder(
    column: $table.speaker,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get original => $composableBuilder(
    column: $table.original,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnOrderings(column),
  );

  $$TranscriptTableTableOrderingComposer get transcriptId {
    final $$TranscriptTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transcriptId,
      referencedTable: $db.transcriptTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TranscriptTableTableOrderingComposer(
            $db: $db,
            $table: $db.transcriptTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TranscriptLineTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TranscriptLineTableTable> {
  $$TranscriptLineTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get speaker =>
      $composableBuilder(column: $table.speaker, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get original =>
      $composableBuilder(column: $table.original, builder: (column) => column);

  GeneratedColumn<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => column,
  );

  $$TranscriptTableTableAnnotationComposer get transcriptId {
    final $$TranscriptTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transcriptId,
      referencedTable: $db.transcriptTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TranscriptTableTableAnnotationComposer(
            $db: $db,
            $table: $db.transcriptTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TranscriptLineTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TranscriptLineTableTable,
          transcript_line_drift,
          $$TranscriptLineTableTableFilterComposer,
          $$TranscriptLineTableTableOrderingComposer,
          $$TranscriptLineTableTableAnnotationComposer,
          $$TranscriptLineTableTableCreateCompanionBuilder,
          $$TranscriptLineTableTableUpdateCompanionBuilder,
          (transcript_line_drift, $$TranscriptLineTableTableReferences),
          transcript_line_drift,
          PrefetchHooks Function({bool transcriptId})
        > {
  $$TranscriptLineTableTableTableManager(
    _$AppDatabase db,
    $TranscriptLineTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$TranscriptLineTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$TranscriptLineTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$TranscriptLineTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> transcriptId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String?> speaker = const Value.absent(),
                Value<String?> language = const Value.absent(),
                Value<String> original = const Value.absent(),
                Value<String> translation = const Value.absent(),
              }) => TranscriptLineTableCompanion(
                id: id,
                transcriptId: transcriptId,
                position: position,
                speaker: speaker,
                language: language,
                original: original,
                translation: translation,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int transcriptId,
                required int position,
                Value<String?> speaker = const Value.absent(),
                Value<String?> language = const Value.absent(),
                required String original,
                Value<String> translation = const Value.absent(),
              }) => TranscriptLineTableCompanion.insert(
                id: id,
                transcriptId: transcriptId,
                position: position,
                speaker: speaker,
                language: language,
                original: original,
                translation: translation,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$TranscriptLineTableTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({transcriptId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                if (transcriptId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.transcriptId,
                            referencedTable:
                                $$TranscriptLineTableTableReferences
                                    ._transcriptIdTable(db),
                            referencedColumn:
                                $$TranscriptLineTableTableReferences
                                    ._transcriptIdTable(db)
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

typedef $$TranscriptLineTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TranscriptLineTableTable,
      transcript_line_drift,
      $$TranscriptLineTableTableFilterComposer,
      $$TranscriptLineTableTableOrderingComposer,
      $$TranscriptLineTableTableAnnotationComposer,
      $$TranscriptLineTableTableCreateCompanionBuilder,
      $$TranscriptLineTableTableUpdateCompanionBuilder,
      (transcript_line_drift, $$TranscriptLineTableTableReferences),
      transcript_line_drift,
      PrefetchHooks Function({bool transcriptId})
    >;
typedef $$FlashcardCategoryTableTableCreateCompanionBuilder =
    FlashcardCategoryTableCompanion Function({
      Value<int> id,
      required String name,
      required DateTime createdAt,
    });
typedef $$FlashcardCategoryTableTableUpdateCompanionBuilder =
    FlashcardCategoryTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> createdAt,
    });

final class $$FlashcardCategoryTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $FlashcardCategoryTableTable,
          flashcard_category_drift
        > {
  $$FlashcardCategoryTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$FlashcardTableTable, List<flashcard_drift>>
  _flashcardTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.flashcardTable,
    aliasName: 'flashcard_category_table__id__flashcard_table__category_id',
  );

  $$FlashcardTableTableProcessedTableManager get flashcardTableRefs {
    final manager = $$FlashcardTableTableTableManager(
      $_db,
      $_db.flashcardTable,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_flashcardTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FlashcardCategoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $FlashcardCategoryTableTable> {
  $$FlashcardCategoryTableTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> flashcardTableRefs(
    Expression<bool> Function($$FlashcardTableTableFilterComposer f) f,
  ) {
    final $$FlashcardTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flashcardTable,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashcardTableTableFilterComposer(
            $db: $db,
            $table: $db.flashcardTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FlashcardCategoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FlashcardCategoryTableTable> {
  $$FlashcardCategoryTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FlashcardCategoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FlashcardCategoryTableTable> {
  $$FlashcardCategoryTableTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> flashcardTableRefs<T extends Object>(
    Expression<T> Function($$FlashcardTableTableAnnotationComposer a) f,
  ) {
    final $$FlashcardTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flashcardTable,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashcardTableTableAnnotationComposer(
            $db: $db,
            $table: $db.flashcardTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FlashcardCategoryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FlashcardCategoryTableTable,
          flashcard_category_drift,
          $$FlashcardCategoryTableTableFilterComposer,
          $$FlashcardCategoryTableTableOrderingComposer,
          $$FlashcardCategoryTableTableAnnotationComposer,
          $$FlashcardCategoryTableTableCreateCompanionBuilder,
          $$FlashcardCategoryTableTableUpdateCompanionBuilder,
          (flashcard_category_drift, $$FlashcardCategoryTableTableReferences),
          flashcard_category_drift,
          PrefetchHooks Function({bool flashcardTableRefs})
        > {
  $$FlashcardCategoryTableTableTableManager(
    _$AppDatabase db,
    $FlashcardCategoryTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$FlashcardCategoryTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$FlashcardCategoryTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$FlashcardCategoryTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FlashcardCategoryTableCompanion(
                id: id,
                name: name,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime createdAt,
              }) => FlashcardCategoryTableCompanion.insert(
                id: id,
                name: name,
                createdAt: createdAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$FlashcardCategoryTableTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({flashcardTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (flashcardTableRefs) db.flashcardTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (flashcardTableRefs)
                    await $_getPrefetchedData<
                      flashcard_category_drift,
                      $FlashcardCategoryTableTable,
                      flashcard_drift
                    >(
                      currentTable: table,
                      referencedTable: $$FlashcardCategoryTableTableReferences
                          ._flashcardTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$FlashcardCategoryTableTableReferences(
                                db,
                                table,
                                p0,
                              ).flashcardTableRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.categoryId == item.id,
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

typedef $$FlashcardCategoryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FlashcardCategoryTableTable,
      flashcard_category_drift,
      $$FlashcardCategoryTableTableFilterComposer,
      $$FlashcardCategoryTableTableOrderingComposer,
      $$FlashcardCategoryTableTableAnnotationComposer,
      $$FlashcardCategoryTableTableCreateCompanionBuilder,
      $$FlashcardCategoryTableTableUpdateCompanionBuilder,
      (flashcard_category_drift, $$FlashcardCategoryTableTableReferences),
      flashcard_category_drift,
      PrefetchHooks Function({bool flashcardTableRefs})
    >;
typedef $$FlashcardTableTableCreateCompanionBuilder =
    FlashcardTableCompanion Function({
      Value<int> id,
      required int categoryId,
      Value<int?> number,
      required String title,
      Value<String> explain,
      Value<DateTime?> rememberedAt,
    });
typedef $$FlashcardTableTableUpdateCompanionBuilder =
    FlashcardTableCompanion Function({
      Value<int> id,
      Value<int> categoryId,
      Value<int?> number,
      Value<String> title,
      Value<String> explain,
      Value<DateTime?> rememberedAt,
    });

final class $$FlashcardTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $FlashcardTableTable, flashcard_drift> {
  $$FlashcardTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FlashcardCategoryTableTable _categoryIdTable(_$AppDatabase db) =>
      db.flashcardCategoryTable.createAlias(
        'flashcard_table__category_id__flashcard_category_table__id',
      );

  $$FlashcardCategoryTableTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$FlashcardCategoryTableTableTableManager(
      $_db,
      $_db.flashcardCategoryTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FlashcardTableTableFilterComposer
    extends Composer<_$AppDatabase, $FlashcardTableTable> {
  $$FlashcardTableTableFilterComposer({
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

  ColumnFilters<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explain => $composableBuilder(
    column: $table.explain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get rememberedAt => $composableBuilder(
    column: $table.rememberedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$FlashcardCategoryTableTableFilterComposer get categoryId {
    final $$FlashcardCategoryTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.flashcardCategoryTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FlashcardCategoryTableTableFilterComposer(
                $db: $db,
                $table: $db.flashcardCategoryTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$FlashcardTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FlashcardTableTable> {
  $$FlashcardTableTableOrderingComposer({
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

  ColumnOrderings<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explain => $composableBuilder(
    column: $table.explain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get rememberedAt => $composableBuilder(
    column: $table.rememberedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$FlashcardCategoryTableTableOrderingComposer get categoryId {
    final $$FlashcardCategoryTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.flashcardCategoryTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FlashcardCategoryTableTableOrderingComposer(
                $db: $db,
                $table: $db.flashcardCategoryTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$FlashcardTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FlashcardTableTable> {
  $$FlashcardTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get explain =>
      $composableBuilder(column: $table.explain, builder: (column) => column);

  GeneratedColumn<DateTime> get rememberedAt => $composableBuilder(
    column: $table.rememberedAt,
    builder: (column) => column,
  );

  $$FlashcardCategoryTableTableAnnotationComposer get categoryId {
    final $$FlashcardCategoryTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.flashcardCategoryTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FlashcardCategoryTableTableAnnotationComposer(
                $db: $db,
                $table: $db.flashcardCategoryTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$FlashcardTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FlashcardTableTable,
          flashcard_drift,
          $$FlashcardTableTableFilterComposer,
          $$FlashcardTableTableOrderingComposer,
          $$FlashcardTableTableAnnotationComposer,
          $$FlashcardTableTableCreateCompanionBuilder,
          $$FlashcardTableTableUpdateCompanionBuilder,
          (flashcard_drift, $$FlashcardTableTableReferences),
          flashcard_drift,
          PrefetchHooks Function({bool categoryId})
        > {
  $$FlashcardTableTableTableManager(
    _$AppDatabase db,
    $FlashcardTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$FlashcardTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$FlashcardTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$FlashcardTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<int?> number = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> explain = const Value.absent(),
                Value<DateTime?> rememberedAt = const Value.absent(),
              }) => FlashcardTableCompanion(
                id: id,
                categoryId: categoryId,
                number: number,
                title: title,
                explain: explain,
                rememberedAt: rememberedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int categoryId,
                Value<int?> number = const Value.absent(),
                required String title,
                Value<String> explain = const Value.absent(),
                Value<DateTime?> rememberedAt = const Value.absent(),
              }) => FlashcardTableCompanion.insert(
                id: id,
                categoryId: categoryId,
                number: number,
                title: title,
                explain: explain,
                rememberedAt: rememberedAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$FlashcardTableTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({categoryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                if (categoryId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoryId,
                            referencedTable: $$FlashcardTableTableReferences
                                ._categoryIdTable(db),
                            referencedColumn:
                                $$FlashcardTableTableReferences
                                    ._categoryIdTable(db)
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

typedef $$FlashcardTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FlashcardTableTable,
      flashcard_drift,
      $$FlashcardTableTableFilterComposer,
      $$FlashcardTableTableOrderingComposer,
      $$FlashcardTableTableAnnotationComposer,
      $$FlashcardTableTableCreateCompanionBuilder,
      $$FlashcardTableTableUpdateCompanionBuilder,
      (flashcard_drift, $$FlashcardTableTableReferences),
      flashcard_drift,
      PrefetchHooks Function({bool categoryId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ReminderTableTableTableManager get reminderTable =>
      $$ReminderTableTableTableManager(_db, _db.reminderTable);
  $$ScheduleTableTableTableManager get scheduleTable =>
      $$ScheduleTableTableTableManager(_db, _db.scheduleTable);
  $$TranscriptTableTableTableManager get transcriptTable =>
      $$TranscriptTableTableTableManager(_db, _db.transcriptTable);
  $$TranscriptLineTableTableTableManager get transcriptLineTable =>
      $$TranscriptLineTableTableTableManager(_db, _db.transcriptLineTable);
  $$FlashcardCategoryTableTableTableManager get flashcardCategoryTable =>
      $$FlashcardCategoryTableTableTableManager(
        _db,
        _db.flashcardCategoryTable,
      );
  $$FlashcardTableTableTableManager get flashcardTable =>
      $$FlashcardTableTableTableManager(_db, _db.flashcardTable);
}
