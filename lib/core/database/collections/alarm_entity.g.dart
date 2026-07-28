// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alarm_entity.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAlarmEntityCollection on Isar {
  IsarCollection<AlarmEntity> get alarmEntitys => this.collection();
}

const AlarmEntitySchema = CollectionSchema(
  name: r'AlarmEntity',
  id: -6964666276016564105,
  properties: {
    r'alarmId': PropertySchema(id: 0, name: r'alarmId', type: IsarType.string),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'customRepeat': PropertySchema(
      id: 2,
      name: r'customRepeat',
      type: IsarType.bool,
    ),
    r'hour': PropertySchema(id: 3, name: r'hour', type: IsarType.long),
    r'isEnabled': PropertySchema(
      id: 4,
      name: r'isEnabled',
      type: IsarType.bool,
    ),
    r'label': PropertySchema(id: 5, name: r'label', type: IsarType.string),
    r'linkedNoteId': PropertySchema(
      id: 6,
      name: r'linkedNoteId',
      type: IsarType.string,
    ),
    r'mathChallengeEnabled': PropertySchema(
      id: 7,
      name: r'mathChallengeEnabled',
      type: IsarType.bool,
    ),
    r'minute': PropertySchema(id: 8, name: r'minute', type: IsarType.long),
    r'repeatDays': PropertySchema(
      id: 9,
      name: r'repeatDays',
      type: IsarType.longList,
    ),
    r'snoozeMinutes': PropertySchema(
      id: 10,
      name: r'snoozeMinutes',
      type: IsarType.long,
    ),
    r'snoozeUntil': PropertySchema(
      id: 11,
      name: r'snoozeUntil',
      type: IsarType.dateTime,
    ),
    r'tone': PropertySchema(id: 12, name: r'tone', type: IsarType.string),
    r'updatedAt': PropertySchema(
      id: 13,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'vibrationEnabled': PropertySchema(
      id: 14,
      name: r'vibrationEnabled',
      type: IsarType.bool,
    ),
  },

  estimateSize: _alarmEntityEstimateSize,
  serialize: _alarmEntitySerialize,
  deserialize: _alarmEntityDeserialize,
  deserializeProp: _alarmEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'alarmId': IndexSchema(
      id: 635271235571588173,
      name: r'alarmId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'alarmId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'label': IndexSchema(
      id: 6902807635198700142,
      name: r'label',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'label',
          type: IndexType.hash,
          caseSensitive: false,
        ),
      ],
    ),
    r'updatedAt': IndexSchema(
      id: -6238191080293565125,
      name: r'updatedAt',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'updatedAt',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
    r'isEnabled': IndexSchema(
      id: 1854025363566937220,
      name: r'isEnabled',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'isEnabled',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _alarmEntityGetId,
  getLinks: _alarmEntityGetLinks,
  attach: _alarmEntityAttach,
  version: '3.3.2',
);

int _alarmEntityEstimateSize(
  AlarmEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.alarmId.length * 3;
  bytesCount += 3 + object.label.length * 3;
  {
    final value = object.linkedNoteId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.repeatDays.length * 8;
  bytesCount += 3 + object.tone.length * 3;
  return bytesCount;
}

void _alarmEntitySerialize(
  AlarmEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.alarmId);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeBool(offsets[2], object.customRepeat);
  writer.writeLong(offsets[3], object.hour);
  writer.writeBool(offsets[4], object.isEnabled);
  writer.writeString(offsets[5], object.label);
  writer.writeString(offsets[6], object.linkedNoteId);
  writer.writeBool(offsets[7], object.mathChallengeEnabled);
  writer.writeLong(offsets[8], object.minute);
  writer.writeLongList(offsets[9], object.repeatDays);
  writer.writeLong(offsets[10], object.snoozeMinutes);
  writer.writeDateTime(offsets[11], object.snoozeUntil);
  writer.writeString(offsets[12], object.tone);
  writer.writeDateTime(offsets[13], object.updatedAt);
  writer.writeBool(offsets[14], object.vibrationEnabled);
}

AlarmEntity _alarmEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = AlarmEntity();
  object.alarmId = reader.readString(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.customRepeat = reader.readBool(offsets[2]);
  object.hour = reader.readLong(offsets[3]);
  object.id = id;
  object.isEnabled = reader.readBool(offsets[4]);
  object.label = reader.readString(offsets[5]);
  object.linkedNoteId = reader.readStringOrNull(offsets[6]);
  object.mathChallengeEnabled = reader.readBool(offsets[7]);
  object.minute = reader.readLong(offsets[8]);
  object.repeatDays = reader.readLongList(offsets[9]) ?? [];
  object.snoozeMinutes = reader.readLong(offsets[10]);
  object.snoozeUntil = reader.readDateTimeOrNull(offsets[11]);
  object.tone = reader.readString(offsets[12]);
  object.updatedAt = reader.readDateTime(offsets[13]);
  object.vibrationEnabled = reader.readBool(offsets[14]);
  return object;
}

P _alarmEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readBool(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readBool(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (reader.readLongList(offset) ?? []) as P;
    case 10:
      return (reader.readLong(offset)) as P;
    case 11:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 12:
      return (reader.readString(offset)) as P;
    case 13:
      return (reader.readDateTime(offset)) as P;
    case 14:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _alarmEntityGetId(AlarmEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _alarmEntityGetLinks(AlarmEntity object) {
  return [];
}

void _alarmEntityAttach(
  IsarCollection<dynamic> col,
  Id id,
  AlarmEntity object,
) {
  object.id = id;
}

extension AlarmEntityByIndex on IsarCollection<AlarmEntity> {
  Future<AlarmEntity?> getByAlarmId(String alarmId) {
    return getByIndex(r'alarmId', [alarmId]);
  }

  AlarmEntity? getByAlarmIdSync(String alarmId) {
    return getByIndexSync(r'alarmId', [alarmId]);
  }

  Future<bool> deleteByAlarmId(String alarmId) {
    return deleteByIndex(r'alarmId', [alarmId]);
  }

  bool deleteByAlarmIdSync(String alarmId) {
    return deleteByIndexSync(r'alarmId', [alarmId]);
  }

  Future<List<AlarmEntity?>> getAllByAlarmId(List<String> alarmIdValues) {
    final values = alarmIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'alarmId', values);
  }

  List<AlarmEntity?> getAllByAlarmIdSync(List<String> alarmIdValues) {
    final values = alarmIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'alarmId', values);
  }

  Future<int> deleteAllByAlarmId(List<String> alarmIdValues) {
    final values = alarmIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'alarmId', values);
  }

  int deleteAllByAlarmIdSync(List<String> alarmIdValues) {
    final values = alarmIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'alarmId', values);
  }

  Future<Id> putByAlarmId(AlarmEntity object) {
    return putByIndex(r'alarmId', object);
  }

  Id putByAlarmIdSync(AlarmEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'alarmId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByAlarmId(List<AlarmEntity> objects) {
    return putAllByIndex(r'alarmId', objects);
  }

  List<Id> putAllByAlarmIdSync(
    List<AlarmEntity> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'alarmId', objects, saveLinks: saveLinks);
  }
}

extension AlarmEntityQueryWhereSort
    on QueryBuilder<AlarmEntity, AlarmEntity, QWhere> {
  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhere> anyUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'updatedAt'),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhere> anyIsEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'isEnabled'),
      );
    });
  }
}

extension AlarmEntityQueryWhere
    on QueryBuilder<AlarmEntity, AlarmEntity, QWhereClause> {
  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> idNotEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> alarmIdEqualTo(
    String alarmId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'alarmId', value: [alarmId]),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> alarmIdNotEqualTo(
    String alarmId,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'alarmId',
                lower: [],
                upper: [alarmId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'alarmId',
                lower: [alarmId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'alarmId',
                lower: [alarmId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'alarmId',
                lower: [],
                upper: [alarmId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> labelEqualTo(
    String label,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'label', value: [label]),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> labelNotEqualTo(
    String label,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'label',
                lower: [],
                upper: [label],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'label',
                lower: [label],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'label',
                lower: [label],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'label',
                lower: [],
                upper: [label],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> updatedAtEqualTo(
    DateTime updatedAt,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'updatedAt', value: [updatedAt]),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> updatedAtNotEqualTo(
    DateTime updatedAt,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'updatedAt',
                lower: [],
                upper: [updatedAt],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'updatedAt',
                lower: [updatedAt],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'updatedAt',
                lower: [updatedAt],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'updatedAt',
                lower: [],
                upper: [updatedAt],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause>
  updatedAtGreaterThan(DateTime updatedAt, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'updatedAt',
          lower: [updatedAt],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> updatedAtLessThan(
    DateTime updatedAt, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'updatedAt',
          lower: [],
          upper: [updatedAt],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> updatedAtBetween(
    DateTime lowerUpdatedAt,
    DateTime upperUpdatedAt, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'updatedAt',
          lower: [lowerUpdatedAt],
          includeLower: includeLower,
          upper: [upperUpdatedAt],
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> isEnabledEqualTo(
    bool isEnabled,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'isEnabled', value: [isEnabled]),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterWhereClause> isEnabledNotEqualTo(
    bool isEnabled,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isEnabled',
                lower: [],
                upper: [isEnabled],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isEnabled',
                lower: [isEnabled],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isEnabled',
                lower: [isEnabled],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isEnabled',
                lower: [],
                upper: [isEnabled],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension AlarmEntityQueryFilter
    on QueryBuilder<AlarmEntity, AlarmEntity, QFilterCondition> {
  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> alarmIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'alarmId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  alarmIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'alarmId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> alarmIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'alarmId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> alarmIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'alarmId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  alarmIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'alarmId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> alarmIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'alarmId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> alarmIdContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'alarmId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> alarmIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'alarmId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  alarmIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'alarmId', value: ''),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  alarmIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'alarmId', value: ''),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  customRepeatEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'customRepeat', value: value),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> hourEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'hour', value: value),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> hourGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'hour',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> hourLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'hour',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> hourBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'hour',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  isEnabledEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isEnabled', value: value),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> labelEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'label',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  labelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'label',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> labelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'label',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> labelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'label',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> labelStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'label',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> labelEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'label',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> labelContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'label',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> labelMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'label',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> labelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'label', value: ''),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  labelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'label', value: ''),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  linkedNoteIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'linkedNoteId'),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  linkedNoteIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'linkedNoteId'),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  linkedNoteIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'linkedNoteId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  linkedNoteIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'linkedNoteId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  linkedNoteIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'linkedNoteId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  linkedNoteIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'linkedNoteId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  linkedNoteIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'linkedNoteId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  linkedNoteIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'linkedNoteId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  linkedNoteIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'linkedNoteId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  linkedNoteIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'linkedNoteId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  linkedNoteIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'linkedNoteId', value: ''),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  linkedNoteIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'linkedNoteId', value: ''),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  mathChallengeEnabledEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'mathChallengeEnabled',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> minuteEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'minute', value: value),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  minuteGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'minute',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> minuteLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'minute',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> minuteBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'minute',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  repeatDaysElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'repeatDays', value: value),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  repeatDaysElementGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'repeatDays',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  repeatDaysElementLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'repeatDays',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  repeatDaysElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'repeatDays',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  repeatDaysLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'repeatDays', length, true, length, true);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  repeatDaysIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'repeatDays', 0, true, 0, true);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  repeatDaysIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'repeatDays', 0, false, 999999, true);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  repeatDaysLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'repeatDays', 0, true, length, include);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  repeatDaysLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'repeatDays', length, include, 999999, true);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  repeatDaysLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'repeatDays',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  snoozeMinutesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'snoozeMinutes', value: value),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  snoozeMinutesGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'snoozeMinutes',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  snoozeMinutesLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'snoozeMinutes',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  snoozeMinutesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'snoozeMinutes',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  snoozeUntilIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'snoozeUntil'),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  snoozeUntilIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'snoozeUntil'),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  snoozeUntilEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'snoozeUntil', value: value),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  snoozeUntilGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'snoozeUntil',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  snoozeUntilLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'snoozeUntil',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  snoozeUntilBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'snoozeUntil',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> toneEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'tone',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> toneGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'tone',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> toneLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'tone',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> toneBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'tone',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> toneStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'tone',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> toneEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'tone',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> toneContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'tone',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> toneMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'tone',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition> toneIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tone', value: ''),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  toneIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'tone', value: ''),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  updatedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  updatedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterFilterCondition>
  vibrationEnabledEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'vibrationEnabled', value: value),
      );
    });
  }
}

extension AlarmEntityQueryObject
    on QueryBuilder<AlarmEntity, AlarmEntity, QFilterCondition> {}

extension AlarmEntityQueryLinks
    on QueryBuilder<AlarmEntity, AlarmEntity, QFilterCondition> {}

extension AlarmEntityQuerySortBy
    on QueryBuilder<AlarmEntity, AlarmEntity, QSortBy> {
  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByAlarmId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alarmId', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByAlarmIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alarmId', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByCustomRepeat() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customRepeat', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  sortByCustomRepeatDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customRepeat', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByHour() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hour', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByHourDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hour', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByIsEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isEnabled', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByIsEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isEnabled', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'label', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'label', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByLinkedNoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'linkedNoteId', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  sortByLinkedNoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'linkedNoteId', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  sortByMathChallengeEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mathChallengeEnabled', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  sortByMathChallengeEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mathChallengeEnabled', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByMinute() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minute', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByMinuteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minute', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortBySnoozeMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'snoozeMinutes', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  sortBySnoozeMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'snoozeMinutes', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortBySnoozeUntil() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'snoozeUntil', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortBySnoozeUntilDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'snoozeUntil', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByTone() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tone', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByToneDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tone', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  sortByVibrationEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vibrationEnabled', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  sortByVibrationEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vibrationEnabled', Sort.desc);
    });
  }
}

extension AlarmEntityQuerySortThenBy
    on QueryBuilder<AlarmEntity, AlarmEntity, QSortThenBy> {
  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByAlarmId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alarmId', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByAlarmIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alarmId', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByCustomRepeat() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customRepeat', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  thenByCustomRepeatDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customRepeat', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByHour() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hour', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByHourDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hour', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByIsEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isEnabled', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByIsEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isEnabled', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'label', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'label', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByLinkedNoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'linkedNoteId', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  thenByLinkedNoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'linkedNoteId', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  thenByMathChallengeEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mathChallengeEnabled', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  thenByMathChallengeEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mathChallengeEnabled', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByMinute() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minute', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByMinuteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minute', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenBySnoozeMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'snoozeMinutes', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  thenBySnoozeMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'snoozeMinutes', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenBySnoozeUntil() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'snoozeUntil', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenBySnoozeUntilDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'snoozeUntil', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByTone() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tone', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByToneDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tone', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy> thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  thenByVibrationEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vibrationEnabled', Sort.asc);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QAfterSortBy>
  thenByVibrationEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vibrationEnabled', Sort.desc);
    });
  }
}

extension AlarmEntityQueryWhereDistinct
    on QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> {
  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> distinctByAlarmId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'alarmId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> distinctByCustomRepeat() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'customRepeat');
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> distinctByHour() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hour');
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> distinctByIsEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isEnabled');
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> distinctByLabel({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'label', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> distinctByLinkedNoteId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'linkedNoteId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct>
  distinctByMathChallengeEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mathChallengeEnabled');
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> distinctByMinute() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'minute');
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> distinctByRepeatDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'repeatDays');
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> distinctBySnoozeMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'snoozeMinutes');
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> distinctBySnoozeUntil() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'snoozeUntil');
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> distinctByTone({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tone', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<AlarmEntity, AlarmEntity, QDistinct>
  distinctByVibrationEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'vibrationEnabled');
    });
  }
}

extension AlarmEntityQueryProperty
    on QueryBuilder<AlarmEntity, AlarmEntity, QQueryProperty> {
  QueryBuilder<AlarmEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<AlarmEntity, String, QQueryOperations> alarmIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'alarmId');
    });
  }

  QueryBuilder<AlarmEntity, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<AlarmEntity, bool, QQueryOperations> customRepeatProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'customRepeat');
    });
  }

  QueryBuilder<AlarmEntity, int, QQueryOperations> hourProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hour');
    });
  }

  QueryBuilder<AlarmEntity, bool, QQueryOperations> isEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isEnabled');
    });
  }

  QueryBuilder<AlarmEntity, String, QQueryOperations> labelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'label');
    });
  }

  QueryBuilder<AlarmEntity, String?, QQueryOperations> linkedNoteIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'linkedNoteId');
    });
  }

  QueryBuilder<AlarmEntity, bool, QQueryOperations>
  mathChallengeEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mathChallengeEnabled');
    });
  }

  QueryBuilder<AlarmEntity, int, QQueryOperations> minuteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'minute');
    });
  }

  QueryBuilder<AlarmEntity, List<int>, QQueryOperations> repeatDaysProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'repeatDays');
    });
  }

  QueryBuilder<AlarmEntity, int, QQueryOperations> snoozeMinutesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'snoozeMinutes');
    });
  }

  QueryBuilder<AlarmEntity, DateTime?, QQueryOperations> snoozeUntilProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'snoozeUntil');
    });
  }

  QueryBuilder<AlarmEntity, String, QQueryOperations> toneProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tone');
    });
  }

  QueryBuilder<AlarmEntity, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<AlarmEntity, bool, QQueryOperations> vibrationEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vibrationEnabled');
    });
  }
}
