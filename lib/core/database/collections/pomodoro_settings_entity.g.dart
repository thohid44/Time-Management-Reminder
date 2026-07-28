// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pomodoro_settings_entity.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetPomodoroSettingsEntityCollection on Isar {
  IsarCollection<PomodoroSettingsEntity> get pomodoroSettingsEntitys =>
      this.collection();
}

const PomodoroSettingsEntitySchema = CollectionSchema(
  name: r'PomodoroSettingsEntity',
  id: -7015973956434554841,
  properties: {
    r'completedFocusCount': PropertySchema(
      id: 0,
      name: r'completedFocusCount',
      type: IsarType.long,
    ),
    r'focusMinutes': PropertySchema(
      id: 1,
      name: r'focusMinutes',
      type: IsarType.long,
    ),
    r'shortBreakMinutes': PropertySchema(
      id: 2,
      name: r'shortBreakMinutes',
      type: IsarType.long,
    ),
  },

  estimateSize: _pomodoroSettingsEntityEstimateSize,
  serialize: _pomodoroSettingsEntitySerialize,
  deserialize: _pomodoroSettingsEntityDeserialize,
  deserializeProp: _pomodoroSettingsEntityDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _pomodoroSettingsEntityGetId,
  getLinks: _pomodoroSettingsEntityGetLinks,
  attach: _pomodoroSettingsEntityAttach,
  version: '3.3.2',
);

int _pomodoroSettingsEntityEstimateSize(
  PomodoroSettingsEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _pomodoroSettingsEntitySerialize(
  PomodoroSettingsEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.completedFocusCount);
  writer.writeLong(offsets[1], object.focusMinutes);
  writer.writeLong(offsets[2], object.shortBreakMinutes);
}

PomodoroSettingsEntity _pomodoroSettingsEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PomodoroSettingsEntity();
  object.completedFocusCount = reader.readLong(offsets[0]);
  object.focusMinutes = reader.readLong(offsets[1]);
  object.id = id;
  object.shortBreakMinutes = reader.readLong(offsets[2]);
  return object;
}

P _pomodoroSettingsEntityDeserializeProp<P>(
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
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _pomodoroSettingsEntityGetId(PomodoroSettingsEntity object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _pomodoroSettingsEntityGetLinks(
  PomodoroSettingsEntity object,
) {
  return [];
}

void _pomodoroSettingsEntityAttach(
  IsarCollection<dynamic> col,
  Id id,
  PomodoroSettingsEntity object,
) {
  object.id = id;
}

extension PomodoroSettingsEntityQueryWhereSort
    on QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QWhere> {
  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterWhere>
  anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PomodoroSettingsEntityQueryWhere
    on
        QueryBuilder<
          PomodoroSettingsEntity,
          PomodoroSettingsEntity,
          QWhereClause
        > {
  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterWhereClause
  >
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterWhereClause
  >
  idNotEqualTo(Id id) {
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

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterWhereClause
  >
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterWhereClause
  >
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterWhereClause
  >
  idBetween(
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
}

extension PomodoroSettingsEntityQueryFilter
    on
        QueryBuilder<
          PomodoroSettingsEntity,
          PomodoroSettingsEntity,
          QFilterCondition
        > {
  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  completedFocusCountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'completedFocusCount', value: value),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  completedFocusCountGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'completedFocusCount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  completedFocusCountLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'completedFocusCount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  completedFocusCountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'completedFocusCount',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  focusMinutesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'focusMinutes', value: value),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  focusMinutesGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'focusMinutes',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  focusMinutesLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'focusMinutes',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  focusMinutesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'focusMinutes',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  idGreaterThan(Id value, {bool include = false}) {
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

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  idLessThan(Id value, {bool include = false}) {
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

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  idBetween(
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

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  shortBreakMinutesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'shortBreakMinutes', value: value),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  shortBreakMinutesGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'shortBreakMinutes',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  shortBreakMinutesLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'shortBreakMinutes',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    PomodoroSettingsEntity,
    PomodoroSettingsEntity,
    QAfterFilterCondition
  >
  shortBreakMinutesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'shortBreakMinutes',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension PomodoroSettingsEntityQueryObject
    on
        QueryBuilder<
          PomodoroSettingsEntity,
          PomodoroSettingsEntity,
          QFilterCondition
        > {}

extension PomodoroSettingsEntityQueryLinks
    on
        QueryBuilder<
          PomodoroSettingsEntity,
          PomodoroSettingsEntity,
          QFilterCondition
        > {}

extension PomodoroSettingsEntityQuerySortBy
    on QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QSortBy> {
  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  sortByCompletedFocusCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedFocusCount', Sort.asc);
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  sortByCompletedFocusCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedFocusCount', Sort.desc);
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  sortByFocusMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'focusMinutes', Sort.asc);
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  sortByFocusMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'focusMinutes', Sort.desc);
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  sortByShortBreakMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shortBreakMinutes', Sort.asc);
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  sortByShortBreakMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shortBreakMinutes', Sort.desc);
    });
  }
}

extension PomodoroSettingsEntityQuerySortThenBy
    on
        QueryBuilder<
          PomodoroSettingsEntity,
          PomodoroSettingsEntity,
          QSortThenBy
        > {
  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  thenByCompletedFocusCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedFocusCount', Sort.asc);
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  thenByCompletedFocusCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedFocusCount', Sort.desc);
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  thenByFocusMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'focusMinutes', Sort.asc);
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  thenByFocusMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'focusMinutes', Sort.desc);
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  thenByShortBreakMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shortBreakMinutes', Sort.asc);
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QAfterSortBy>
  thenByShortBreakMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shortBreakMinutes', Sort.desc);
    });
  }
}

extension PomodoroSettingsEntityQueryWhereDistinct
    on QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QDistinct> {
  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QDistinct>
  distinctByCompletedFocusCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'completedFocusCount');
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QDistinct>
  distinctByFocusMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'focusMinutes');
    });
  }

  QueryBuilder<PomodoroSettingsEntity, PomodoroSettingsEntity, QDistinct>
  distinctByShortBreakMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'shortBreakMinutes');
    });
  }
}

extension PomodoroSettingsEntityQueryProperty
    on
        QueryBuilder<
          PomodoroSettingsEntity,
          PomodoroSettingsEntity,
          QQueryProperty
        > {
  QueryBuilder<PomodoroSettingsEntity, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PomodoroSettingsEntity, int, QQueryOperations>
  completedFocusCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'completedFocusCount');
    });
  }

  QueryBuilder<PomodoroSettingsEntity, int, QQueryOperations>
  focusMinutesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'focusMinutes');
    });
  }

  QueryBuilder<PomodoroSettingsEntity, int, QQueryOperations>
  shortBreakMinutesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'shortBreakMinutes');
    });
  }
}
