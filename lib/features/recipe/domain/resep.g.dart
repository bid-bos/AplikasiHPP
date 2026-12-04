// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resep.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetResepCollection on Isar {
  IsarCollection<Resep> get reseps => this.collection();
}

const ResepSchema = CollectionSchema(
  name: r'Resep',
  id: 7225671808172906213,
  properties: {
    r'biayaOperasional': PropertySchema(
      id: 0,
      name: r'biayaOperasional',
      type: IsarType.double,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'hargaJual': PropertySchema(
      id: 2,
      name: r'hargaJual',
      type: IsarType.double,
    ),
    r'komposisi': PropertySchema(
      id: 3,
      name: r'komposisi',
      type: IsarType.objectList,
      target: r'Komposisi',
    ),
    r'namaResep': PropertySchema(
      id: 4,
      name: r'namaResep',
      type: IsarType.string,
    ),
    r'porsi': PropertySchema(
      id: 5,
      name: r'porsi',
      type: IsarType.long,
    ),
    r'targetMargin': PropertySchema(
      id: 6,
      name: r'targetMargin',
      type: IsarType.double,
    )
  },
  estimateSize: _resepEstimateSize,
  serialize: _resepSerialize,
  deserialize: _resepDeserialize,
  deserializeProp: _resepDeserializeProp,
  idName: r'id',
  indexes: {
    r'namaResep': IndexSchema(
      id: 2680479301630168668,
      name: r'namaResep',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'namaResep',
          type: IndexType.value,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {r'Komposisi': KomposisiSchema},
  getId: _resepGetId,
  getLinks: _resepGetLinks,
  attach: _resepAttach,
  version: '3.1.0+1',
);

int _resepEstimateSize(
  Resep object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.komposisi.length * 3;
  {
    final offsets = allOffsets[Komposisi]!;
    for (var i = 0; i < object.komposisi.length; i++) {
      final value = object.komposisi[i];
      bytesCount += KomposisiSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.namaResep.length * 3;
  return bytesCount;
}

void _resepSerialize(
  Resep object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.biayaOperasional);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeDouble(offsets[2], object.hargaJual);
  writer.writeObjectList<Komposisi>(
    offsets[3],
    allOffsets,
    KomposisiSchema.serialize,
    object.komposisi,
  );
  writer.writeString(offsets[4], object.namaResep);
  writer.writeLong(offsets[5], object.porsi);
  writer.writeDouble(offsets[6], object.targetMargin);
}

Resep _resepDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Resep();
  object.biayaOperasional = reader.readDouble(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.hargaJual = reader.readDouble(offsets[2]);
  object.id = id;
  object.komposisi = reader.readObjectList<Komposisi>(
        offsets[3],
        KomposisiSchema.deserialize,
        allOffsets,
        Komposisi(),
      ) ??
      [];
  object.namaResep = reader.readString(offsets[4]);
  object.porsi = reader.readLong(offsets[5]);
  object.targetMargin = reader.readDouble(offsets[6]);
  return object;
}

P _resepDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readDouble(offset)) as P;
    case 3:
      return (reader.readObjectList<Komposisi>(
            offset,
            KomposisiSchema.deserialize,
            allOffsets,
            Komposisi(),
          ) ??
          []) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _resepGetId(Resep object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _resepGetLinks(Resep object) {
  return [];
}

void _resepAttach(IsarCollection<dynamic> col, Id id, Resep object) {
  object.id = id;
}

extension ResepQueryWhereSort on QueryBuilder<Resep, Resep, QWhere> {
  QueryBuilder<Resep, Resep, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<Resep, Resep, QAfterWhere> anyNamaResep() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'namaResep'),
      );
    });
  }
}

extension ResepQueryWhere on QueryBuilder<Resep, Resep, QWhereClause> {
  QueryBuilder<Resep, Resep, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<Resep, Resep, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Resep, Resep, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Resep, Resep, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterWhereClause> namaResepEqualTo(
      String namaResep) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'namaResep',
        value: [namaResep],
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterWhereClause> namaResepNotEqualTo(
      String namaResep) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'namaResep',
              lower: [],
              upper: [namaResep],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'namaResep',
              lower: [namaResep],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'namaResep',
              lower: [namaResep],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'namaResep',
              lower: [],
              upper: [namaResep],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<Resep, Resep, QAfterWhereClause> namaResepGreaterThan(
    String namaResep, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'namaResep',
        lower: [namaResep],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterWhereClause> namaResepLessThan(
    String namaResep, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'namaResep',
        lower: [],
        upper: [namaResep],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterWhereClause> namaResepBetween(
    String lowerNamaResep,
    String upperNamaResep, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'namaResep',
        lower: [lowerNamaResep],
        includeLower: includeLower,
        upper: [upperNamaResep],
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterWhereClause> namaResepStartsWith(
      String NamaResepPrefix) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'namaResep',
        lower: [NamaResepPrefix],
        upper: ['$NamaResepPrefix\u{FFFFF}'],
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterWhereClause> namaResepIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'namaResep',
        value: [''],
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterWhereClause> namaResepIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.lessThan(
              indexName: r'namaResep',
              upper: [''],
            ))
            .addWhereClause(IndexWhereClause.greaterThan(
              indexName: r'namaResep',
              lower: [''],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.greaterThan(
              indexName: r'namaResep',
              lower: [''],
            ))
            .addWhereClause(IndexWhereClause.lessThan(
              indexName: r'namaResep',
              upper: [''],
            ));
      }
    });
  }
}

extension ResepQueryFilter on QueryBuilder<Resep, Resep, QFilterCondition> {
  QueryBuilder<Resep, Resep, QAfterFilterCondition> biayaOperasionalEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'biayaOperasional',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> biayaOperasionalGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'biayaOperasional',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> biayaOperasionalLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'biayaOperasional',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> biayaOperasionalBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'biayaOperasional',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> createdAtEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> hargaJualEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'hargaJual',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> hargaJualGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'hargaJual',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> hargaJualLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'hargaJual',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> hargaJualBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'hargaJual',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> komposisiLengthEqualTo(
      int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'komposisi',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> komposisiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'komposisi',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> komposisiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'komposisi',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> komposisiLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'komposisi',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> komposisiLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'komposisi',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> komposisiLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'komposisi',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> namaResepEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'namaResep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> namaResepGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'namaResep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> namaResepLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'namaResep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> namaResepBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'namaResep',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> namaResepStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'namaResep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> namaResepEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'namaResep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> namaResepContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'namaResep',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> namaResepMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'namaResep',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> namaResepIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'namaResep',
        value: '',
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> namaResepIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'namaResep',
        value: '',
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> porsiEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'porsi',
        value: value,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> porsiGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'porsi',
        value: value,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> porsiLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'porsi',
        value: value,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> porsiBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'porsi',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> targetMarginEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetMargin',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> targetMarginGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'targetMargin',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> targetMarginLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'targetMargin',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Resep, Resep, QAfterFilterCondition> targetMarginBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'targetMargin',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension ResepQueryObject on QueryBuilder<Resep, Resep, QFilterCondition> {
  QueryBuilder<Resep, Resep, QAfterFilterCondition> komposisiElement(
      FilterQuery<Komposisi> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'komposisi');
    });
  }
}

extension ResepQueryLinks on QueryBuilder<Resep, Resep, QFilterCondition> {}

extension ResepQuerySortBy on QueryBuilder<Resep, Resep, QSortBy> {
  QueryBuilder<Resep, Resep, QAfterSortBy> sortByBiayaOperasional() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'biayaOperasional', Sort.asc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> sortByBiayaOperasionalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'biayaOperasional', Sort.desc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> sortByHargaJual() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaJual', Sort.asc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> sortByHargaJualDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaJual', Sort.desc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> sortByNamaResep() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaResep', Sort.asc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> sortByNamaResepDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaResep', Sort.desc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> sortByPorsi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'porsi', Sort.asc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> sortByPorsiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'porsi', Sort.desc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> sortByTargetMargin() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetMargin', Sort.asc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> sortByTargetMarginDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetMargin', Sort.desc);
    });
  }
}

extension ResepQuerySortThenBy on QueryBuilder<Resep, Resep, QSortThenBy> {
  QueryBuilder<Resep, Resep, QAfterSortBy> thenByBiayaOperasional() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'biayaOperasional', Sort.asc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> thenByBiayaOperasionalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'biayaOperasional', Sort.desc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> thenByHargaJual() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaJual', Sort.asc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> thenByHargaJualDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaJual', Sort.desc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> thenByNamaResep() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaResep', Sort.asc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> thenByNamaResepDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'namaResep', Sort.desc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> thenByPorsi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'porsi', Sort.asc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> thenByPorsiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'porsi', Sort.desc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> thenByTargetMargin() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetMargin', Sort.asc);
    });
  }

  QueryBuilder<Resep, Resep, QAfterSortBy> thenByTargetMarginDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetMargin', Sort.desc);
    });
  }
}

extension ResepQueryWhereDistinct on QueryBuilder<Resep, Resep, QDistinct> {
  QueryBuilder<Resep, Resep, QDistinct> distinctByBiayaOperasional() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'biayaOperasional');
    });
  }

  QueryBuilder<Resep, Resep, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<Resep, Resep, QDistinct> distinctByHargaJual() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hargaJual');
    });
  }

  QueryBuilder<Resep, Resep, QDistinct> distinctByNamaResep(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'namaResep', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Resep, Resep, QDistinct> distinctByPorsi() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'porsi');
    });
  }

  QueryBuilder<Resep, Resep, QDistinct> distinctByTargetMargin() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetMargin');
    });
  }
}

extension ResepQueryProperty on QueryBuilder<Resep, Resep, QQueryProperty> {
  QueryBuilder<Resep, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Resep, double, QQueryOperations> biayaOperasionalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'biayaOperasional');
    });
  }

  QueryBuilder<Resep, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<Resep, double, QQueryOperations> hargaJualProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hargaJual');
    });
  }

  QueryBuilder<Resep, List<Komposisi>, QQueryOperations> komposisiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'komposisi');
    });
  }

  QueryBuilder<Resep, String, QQueryOperations> namaResepProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'namaResep');
    });
  }

  QueryBuilder<Resep, int, QQueryOperations> porsiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'porsi');
    });
  }

  QueryBuilder<Resep, double, QQueryOperations> targetMarginProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetMargin');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const KomposisiSchema = Schema(
  name: r'Komposisi',
  id: 3647848462036446097,
  properties: {
    r'idBahan': PropertySchema(
      id: 0,
      name: r'idBahan',
      type: IsarType.long,
    ),
    r'isLocked': PropertySchema(
      id: 1,
      name: r'isLocked',
      type: IsarType.bool,
    ),
    r'qtyPakai': PropertySchema(
      id: 2,
      name: r'qtyPakai',
      type: IsarType.double,
    ),
    r'satuanUsed': PropertySchema(
      id: 3,
      name: r'satuanUsed',
      type: IsarType.string,
    )
  },
  estimateSize: _komposisiEstimateSize,
  serialize: _komposisiSerialize,
  deserialize: _komposisiDeserialize,
  deserializeProp: _komposisiDeserializeProp,
);

int _komposisiEstimateSize(
  Komposisi object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.satuanUsed.length * 3;
  return bytesCount;
}

void _komposisiSerialize(
  Komposisi object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.idBahan);
  writer.writeBool(offsets[1], object.isLocked);
  writer.writeDouble(offsets[2], object.qtyPakai);
  writer.writeString(offsets[3], object.satuanUsed);
}

Komposisi _komposisiDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Komposisi();
  object.idBahan = reader.readLong(offsets[0]);
  object.isLocked = reader.readBool(offsets[1]);
  object.qtyPakai = reader.readDouble(offsets[2]);
  object.satuanUsed = reader.readString(offsets[3]);
  return object;
}

P _komposisiDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readDouble(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension KomposisiQueryFilter
    on QueryBuilder<Komposisi, Komposisi, QFilterCondition> {
  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> idBahanEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'idBahan',
        value: value,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> idBahanGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'idBahan',
        value: value,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> idBahanLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'idBahan',
        value: value,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> idBahanBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'idBahan',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> isLockedEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isLocked',
        value: value,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> qtyPakaiEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'qtyPakai',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> qtyPakaiGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'qtyPakai',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> qtyPakaiLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'qtyPakai',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> qtyPakaiBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'qtyPakai',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> satuanUsedEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'satuanUsed',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition>
      satuanUsedGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'satuanUsed',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> satuanUsedLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'satuanUsed',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> satuanUsedBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'satuanUsed',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition>
      satuanUsedStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'satuanUsed',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> satuanUsedEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'satuanUsed',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> satuanUsedContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'satuanUsed',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition> satuanUsedMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'satuanUsed',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition>
      satuanUsedIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'satuanUsed',
        value: '',
      ));
    });
  }

  QueryBuilder<Komposisi, Komposisi, QAfterFilterCondition>
      satuanUsedIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'satuanUsed',
        value: '',
      ));
    });
  }
}

extension KomposisiQueryObject
    on QueryBuilder<Komposisi, Komposisi, QFilterCondition> {}
