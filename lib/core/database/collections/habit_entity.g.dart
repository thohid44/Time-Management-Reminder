// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_entity.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetHabitEntityCollection on Isar {
  IsarCollection<HabitEntity> get habitEntitys => this.collection();
}

const HabitEntitySchema = CollectionSchema(
  name: r'HabitEntity',
  id: 1147391984152539423,
  properties: {
    r'bestStreak': PropertySchema(
      id: 0,
      name: r'bestStreak',
      type: IsarType.long,
    ),
    r'colorValue': PropertySchema(
      id: 1,
      name: r'colorValue',
      type: IsarType.long,
    ),
    r'createdAt': PropertySchema(
      id: 2,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'frequency': PropertySchema(
      id: 3,
      name: r'frequency',
      type: IsarType.string,
    ),
    r'habitId': PropertySchema(id: 4, name: r'habitId', type: IsarType.string),
    r'iconCodePoint': PropertySchema(
      id: 5,
      name: r'iconCodePoint',
      type: IsarType.long,
    ),
    r'lastTrackedDate': PropertySchema(
      id: 6,
      name: r'lastTrackedDate',
      type: IsarType.dateTime,
    ),
    r'monthlyProgress': PropertySchema(
      id: 7,
      name: r'monthlyProgress',
      type: IsarType.double,
    ),
    r'name': PropertySchema(id: 8, name: r'name', type: IsarType.string),
    r'targetPerDay': PropertySchema(
      id: 9,
      name: r'targetPerDay',
      type: IsarType.long,
    ),
    r'todayCount': PropertySchema(
      id: 10,
      name: r'todayCount',
      type: IsarType.long,
    ),
    r'updatedAt': PropertySchema(
      id: 11,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'weeklyCompletion': PropertySchema(
      id: 12,
      name: r'weeklyCompletion',
      type: IsarType.doubleList,
    ),
    r'weeklyStreak': PropertySchema(
      id: 13,
      name: r'weeklyStreak',
      type: IsarType.long,
    ),
  },

  estimateSize: _habitEntityEstimateSize,
  serialize: _habitEntitySerialize,
  deserialize: _habitEntityDeserialize,
  deserializeProp: _habitEntityDeserializeProp,
  idName: r'id',
  indexes: {
    r'habitId': IndexSchema(
      id: 1000409552522198739,
      name: r'habitId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'habitId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'name': IndexSchema(
      id: 879695947855722453,
      name: r'name',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'name',
          type: IndexType.hash,
          caseSensitive: false,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _habitEntityGetId,
  getLinks: _habitEntityGetLinks,
  attach: _habitEntityAttach,
  version: '3.3.2',
);

int _habitEntityEstimateSize(
  HabitEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.frequency.length * 3;
  bytesCount += 3 + object.habitId.length * 3;
  bytesCount += 3 + object.name.length * 3;
  bytesCount += 3 + object.weeklyCompletion.length * 8;
  return bytesCount;
}

void _habitEntitySerialize(
  HabitEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.bestStreak);
  writer.writeLong(offsets[1], object.colorValue);
  writer.writeDateTime(offsets[2], object.createdAt);
  writer.writeString(offsets[3], object.frequency);
  writer.writeString(offsets[4], object.habitId);
  writer.writeLong(offsets[5], object.iconCodePoint);
  writer.writeDateTime(offsets[6], object.lastTrackedDate);
  writer.writeDouble(offsets[7], object.monthlyProgress);
  writer.writeString(offsets[8], object.name);
  writer.writeLong(offsets[9], object.targetPerDay);
  writer.writeLong(offsets[10], object.todayCount);
  writer.writeDateTime(offsets[11], object.updatedAt);
  writer.writeDoubleList(offsets[12], object.weeklyCompletion);
  writer.writeLong(offsets[13], object.weeklyStreak);
}

HabitEntity _habitEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = HabitEntity();
  object.bestStreak = reader.readLong(offsets[0]);
  object.colorValue = reader.readLong(offsets[1]);
  object.createdAt = reader.readDateTime(offsets[2]);
  object.frequency = reader.readString(offsets[3]);
  object.habitId = reader.readString(offsets[4]);
  object.iconCodePoint = reader.readLong(offsets[5]);
  object.id = id;
  object.lastTrackedDate = reader.readDateTimeOrNull(offsets[6]);
  object.monthlyProgress = reader.readDouble(offsets[7]);
  object.name = reader.readString(offsets[8]);
  object.targetPerDay = reader.readLong(offsets[9]);
  object.todayCount = reader.readLong(offsets[10]);
  object.updatedAt = reader.readDateTime(offsets[11]);
  object.weeklyCompletion = reader.readDoubleList(offsets[12]) ?? [];
  object.weeklyStreak = reader.readLong(offsets[13]);
  return object;
}

P _habitEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readDateTime(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 7:
      return (reader.readDouble(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readLong(offset)) as P;
    case 10:
      return (reader.readLong(offset)) as P;
    case 11:
      return (reader.readDateTime(offset)) as P;
    case 12:
      return (reader.readDoubleList(offset) ?? []) as P;
    case 13:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _habitEntityGetId(HabitEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _habitEntityGetLinks(HabitEntity object) {
  return [];
}

void _habitEntityAttach(
  IsarCollection<dynamic> col,
  Id id,
  HabitEntity object,
) {
  object.id = id;
}

extension HabitEntityByIndex on IsarCollection<HabitEntity> {
  Future<HabitEntity?> getByHabitId(String habitId) {
    return getByIndex(r'habitId', [habitId]);
  }

  HabitEntity? getByHabitIdSync(String habitId) {
    return getByIndexSync(r'habitId', [habitId]);
  }

  Future<bool> deleteByHabitId(String habitId) {
    return deleteByIndex(r'habitId', [habitId]);
  }

  bool deleteByHabitIdSync(String habitId) {
    return deleteByIndexSync(r'habitId', [habitId]);
  }

  Future<List<HabitEntity?>> getAllByHabitId(List<String> habitIdValues) {
    final values = habitIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'habitId', values);
  }

  List<HabitEntity?> getAllByHabitIdSync(List<String> habitIdValues) {
    final values = habitIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'habitId', values);
  }

  Future<int> deleteAllByHabitId(List<String> habitIdValues) {
    final values = habitIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'habitId', values);
  }

  int deleteAllByHabitIdSync(List<String> habitIdValues) {
    final values = habitIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'habitId', values);
  }

  Future<Id> putByHabitId(HabitEntity object) {
    return putByIndex(r'habitId', object);
  }

  Id putByHabitIdSync(HabitEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'habitId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByHabitId(List<HabitEntity> objects) {
    return putAllByIndex(r'habitId', objects);
  }

  List<Id> putAllByHabitIdSync(
    List<HabitEntity> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'habitId', objects, saveLinks: saveLinks);
  }
}

extension HabitEntityQueryWhereSort
    on QueryBuilder<HabitEntity, HabitEntity, QWhere> {
  QueryBuilder<HabitEntity, HabitEntity, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension HabitEntityQueryWhere
    on QueryBuilder<HabitEntity, HabitEntity, QWhereClause> {
  QueryBuilder<HabitEntity, HabitEntity, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<HabitEntity, HabitEntity, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterWhereClause> idBetween(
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

  QueryBuilder<HabitEntity, HabitEntity, QAfterWhereClause> habitIdEqualTo(
    String habitId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'habitId', value: [habitId]),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterWhereClause> habitIdNotEqualTo(
    String habitId,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'habitId',
                lower: [],
                upper: [habitId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'habitId',
                lower: [habitId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'habitId',
                lower: [habitId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'habitId',
                lower: [],
                upper: [habitId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterWhereClause> nameEqualTo(
    String name,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'name', value: [name]),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterWhereClause> nameNotEqualTo(
    String name,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'name',
                lower: [],
                upper: [name],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'name',
                lower: [name],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'name',
                lower: [name],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'name',
                lower: [],
                upper: [name],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension HabitEntityQueryFilter
    on QueryBuilder<HabitEntity, HabitEntity, QFilterCondition> {
  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  bestStreakEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'bestStreak', value: value),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  bestStreakGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'bestStreak',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  bestStreakLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'bestStreak',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  bestStreakBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'bestStreak',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  colorValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'colorValue', value: value),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  colorValueGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'colorValue',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  colorValueLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'colorValue',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  colorValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'colorValue',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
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

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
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

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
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

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  frequencyEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'frequency',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  frequencyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'frequency',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  frequencyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'frequency',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  frequencyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'frequency',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  frequencyStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'frequency',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  frequencyEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'frequency',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  frequencyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'frequency',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  frequencyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'frequency',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  frequencyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'frequency', value: ''),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  frequencyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'frequency', value: ''),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> habitIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'habitId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  habitIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'habitId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> habitIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'habitId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> habitIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'habitId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  habitIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'habitId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> habitIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'habitId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> habitIdContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'habitId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> habitIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'habitId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  habitIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'habitId', value: ''),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  habitIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'habitId', value: ''),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  iconCodePointEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'iconCodePoint', value: value),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  iconCodePointGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'iconCodePoint',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  iconCodePointLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'iconCodePoint',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  iconCodePointBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'iconCodePoint',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> idBetween(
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

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  lastTrackedDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'lastTrackedDate'),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  lastTrackedDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'lastTrackedDate'),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  lastTrackedDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lastTrackedDate', value: value),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  lastTrackedDateGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lastTrackedDate',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  lastTrackedDateLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lastTrackedDate',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  lastTrackedDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lastTrackedDate',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  monthlyProgressEqualTo(double value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'monthlyProgress',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  monthlyProgressGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'monthlyProgress',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  monthlyProgressLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'monthlyProgress',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  monthlyProgressBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'monthlyProgress',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'name',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> nameContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> nameMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'name',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition> nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  targetPerDayEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'targetPerDay', value: value),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  targetPerDayGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'targetPerDay',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  targetPerDayLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'targetPerDay',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  targetPerDayBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'targetPerDay',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  todayCountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'todayCount', value: value),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  todayCountGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'todayCount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  todayCountLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'todayCount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  todayCountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'todayCount',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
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

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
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

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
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

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyCompletionElementEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'weeklyCompletion',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyCompletionElementGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'weeklyCompletion',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyCompletionElementLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'weeklyCompletion',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyCompletionElementBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'weeklyCompletion',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyCompletionLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'weeklyCompletion', length, true, length, true);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyCompletionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'weeklyCompletion', 0, true, 0, true);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyCompletionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'weeklyCompletion', 0, false, 999999, true);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyCompletionLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'weeklyCompletion', 0, true, length, include);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyCompletionLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'weeklyCompletion',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyCompletionLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'weeklyCompletion',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyStreakEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'weeklyStreak', value: value),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyStreakGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'weeklyStreak',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyStreakLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'weeklyStreak',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterFilterCondition>
  weeklyStreakBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'weeklyStreak',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension HabitEntityQueryObject
    on QueryBuilder<HabitEntity, HabitEntity, QFilterCondition> {}

extension HabitEntityQueryLinks
    on QueryBuilder<HabitEntity, HabitEntity, QFilterCondition> {}

extension HabitEntityQuerySortBy
    on QueryBuilder<HabitEntity, HabitEntity, QSortBy> {
  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByBestStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bestStreak', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByBestStreakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bestStreak', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByColorValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'colorValue', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByColorValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'colorValue', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByFrequency() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'frequency', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByFrequencyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'frequency', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByHabitId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'habitId', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByHabitIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'habitId', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByIconCodePoint() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'iconCodePoint', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy>
  sortByIconCodePointDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'iconCodePoint', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByLastTrackedDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastTrackedDate', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy>
  sortByLastTrackedDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastTrackedDate', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByMonthlyProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'monthlyProgress', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy>
  sortByMonthlyProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'monthlyProgress', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByTargetPerDay() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetPerDay', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy>
  sortByTargetPerDayDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetPerDay', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByTodayCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'todayCount', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByTodayCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'todayCount', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> sortByWeeklyStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyStreak', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy>
  sortByWeeklyStreakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyStreak', Sort.desc);
    });
  }
}

extension HabitEntityQuerySortThenBy
    on QueryBuilder<HabitEntity, HabitEntity, QSortThenBy> {
  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByBestStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bestStreak', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByBestStreakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bestStreak', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByColorValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'colorValue', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByColorValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'colorValue', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByFrequency() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'frequency', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByFrequencyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'frequency', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByHabitId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'habitId', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByHabitIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'habitId', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByIconCodePoint() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'iconCodePoint', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy>
  thenByIconCodePointDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'iconCodePoint', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByLastTrackedDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastTrackedDate', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy>
  thenByLastTrackedDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastTrackedDate', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByMonthlyProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'monthlyProgress', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy>
  thenByMonthlyProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'monthlyProgress', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByTargetPerDay() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetPerDay', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy>
  thenByTargetPerDayDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetPerDay', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByTodayCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'todayCount', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByTodayCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'todayCount', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy> thenByWeeklyStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyStreak', Sort.asc);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QAfterSortBy>
  thenByWeeklyStreakDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyStreak', Sort.desc);
    });
  }
}

extension HabitEntityQueryWhereDistinct
    on QueryBuilder<HabitEntity, HabitEntity, QDistinct> {
  QueryBuilder<HabitEntity, HabitEntity, QDistinct> distinctByBestStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bestStreak');
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QDistinct> distinctByColorValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'colorValue');
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QDistinct> distinctByFrequency({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'frequency', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QDistinct> distinctByHabitId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'habitId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QDistinct> distinctByIconCodePoint() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'iconCodePoint');
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QDistinct>
  distinctByLastTrackedDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastTrackedDate');
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QDistinct>
  distinctByMonthlyProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'monthlyProgress');
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QDistinct> distinctByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QDistinct> distinctByTargetPerDay() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetPerDay');
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QDistinct> distinctByTodayCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'todayCount');
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QDistinct>
  distinctByWeeklyCompletion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'weeklyCompletion');
    });
  }

  QueryBuilder<HabitEntity, HabitEntity, QDistinct> distinctByWeeklyStreak() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'weeklyStreak');
    });
  }
}

extension HabitEntityQueryProperty
    on QueryBuilder<HabitEntity, HabitEntity, QQueryProperty> {
  QueryBuilder<HabitEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<HabitEntity, int, QQueryOperations> bestStreakProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bestStreak');
    });
  }

  QueryBuilder<HabitEntity, int, QQueryOperations> colorValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'colorValue');
    });
  }

  QueryBuilder<HabitEntity, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<HabitEntity, String, QQueryOperations> frequencyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'frequency');
    });
  }

  QueryBuilder<HabitEntity, String, QQueryOperations> habitIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'habitId');
    });
  }

  QueryBuilder<HabitEntity, int, QQueryOperations> iconCodePointProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'iconCodePoint');
    });
  }

  QueryBuilder<HabitEntity, DateTime?, QQueryOperations>
  lastTrackedDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastTrackedDate');
    });
  }

  QueryBuilder<HabitEntity, double, QQueryOperations>
  monthlyProgressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'monthlyProgress');
    });
  }

  QueryBuilder<HabitEntity, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<HabitEntity, int, QQueryOperations> targetPerDayProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetPerDay');
    });
  }

  QueryBuilder<HabitEntity, int, QQueryOperations> todayCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'todayCount');
    });
  }

  QueryBuilder<HabitEntity, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<HabitEntity, List<double>, QQueryOperations>
  weeklyCompletionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'weeklyCompletion');
    });
  }

  QueryBuilder<HabitEntity, int, QQueryOperations> weeklyStreakProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'weeklyStreak');
    });
  }
}
