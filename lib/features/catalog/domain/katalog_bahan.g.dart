// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'katalog_bahan.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetKatalogBahanCollection on Isar {
  IsarCollection<KatalogBahan> get katalogBahans => this.collection();
}

const KatalogBahanSchema = CollectionSchema(
  name: r'KatalogBahan',
  id: -3673141852982325813,
  properties: {
    r'hargaBeli': PropertySchema(
      id: 0,
      name: r'hargaBeli',
      type: IsarType.double,
    ),
    r'isActive': PropertySchema(
      id: 1,
      name: r'isActive',
      type: IsarType.bool,
    ),
    r'kategori': PropertySchema(
      id: 2,
      name: r'kategori',
      type: IsarType.string,
    ),
    r'nama': PropertySchema(
      id: 3,
      name: r'nama',
      type: IsarType.string,
    ),
    r'qtyBeli': PropertySchema(
      id: 4,
      name: r'qtyBeli',
      type: IsarType.double,
    ),
    r'satuan': PropertySchema(
      id: 5,
      name: r'satuan',
      type: IsarType.string,
    ),
    r'tglUpdate': PropertySchema(
      id: 6,
      name: r'tglUpdate',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _katalogBahanEstimateSize,
  serialize: _katalogBahanSerialize,
  deserialize: _katalogBahanDeserialize,
  deserializeProp: _katalogBahanDeserializeProp,
  idName: r'id',
  indexes: {
    r'nama': IndexSchema(
      id: 5039542653551550432,
      name: r'nama',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'nama',
          type: IndexType.value,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _katalogBahanGetId,
  getLinks: _katalogBahanGetLinks,
  attach: _katalogBahanAttach,
  version: '3.1.0+1',
);

int _katalogBahanEstimateSize(
  KatalogBahan object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.kategori.length * 3;
  bytesCount += 3 + object.nama.length * 3;
  bytesCount += 3 + object.satuan.length * 3;
  return bytesCount;
}

void _katalogBahanSerialize(
  KatalogBahan object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.hargaBeli);
  writer.writeBool(offsets[1], object.isActive);
  writer.writeString(offsets[2], object.kategori);
  writer.writeString(offsets[3], object.nama);
  writer.writeDouble(offsets[4], object.qtyBeli);
  writer.writeString(offsets[5], object.satuan);
  writer.writeDateTime(offsets[6], object.tglUpdate);
}

KatalogBahan _katalogBahanDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = KatalogBahan();
  object.hargaBeli = reader.readDouble(offsets[0]);
  object.id = id;
  object.isActive = reader.readBool(offsets[1]);
  object.kategori = reader.readString(offsets[2]);
  object.nama = reader.readString(offsets[3]);
  object.qtyBeli = reader.readDouble(offsets[4]);
  object.satuan = reader.readString(offsets[5]);
  object.tglUpdate = reader.readDateTime(offsets[6]);
  return object;
}

P _katalogBahanDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readDouble(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _katalogBahanGetId(KatalogBahan object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _katalogBahanGetLinks(KatalogBahan object) {
  return [];
}

void _katalogBahanAttach(
    IsarCollection<dynamic> col, Id id, KatalogBahan object) {
  object.id = id;
}

extension KatalogBahanQueryWhereSort
    on QueryBuilder<KatalogBahan, KatalogBahan, QWhere> {
  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhere> anyNama() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'nama'),
      );
    });
  }
}

extension KatalogBahanQueryWhere
    on QueryBuilder<KatalogBahan, KatalogBahan, QWhereClause> {
  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhereClause> idNotEqualTo(
      Id id) {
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

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhereClause> idBetween(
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

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhereClause> namaEqualTo(
      String nama) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'nama',
        value: [nama],
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhereClause> namaNotEqualTo(
      String nama) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'nama',
              lower: [],
              upper: [nama],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'nama',
              lower: [nama],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'nama',
              lower: [nama],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'nama',
              lower: [],
              upper: [nama],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhereClause> namaGreaterThan(
    String nama, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'nama',
        lower: [nama],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhereClause> namaLessThan(
    String nama, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'nama',
        lower: [],
        upper: [nama],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhereClause> namaBetween(
    String lowerNama,
    String upperNama, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'nama',
        lower: [lowerNama],
        includeLower: includeLower,
        upper: [upperNama],
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhereClause> namaStartsWith(
      String NamaPrefix) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'nama',
        lower: [NamaPrefix],
        upper: ['$NamaPrefix\u{FFFFF}'],
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhereClause> namaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'nama',
        value: [''],
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterWhereClause> namaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.lessThan(
              indexName: r'nama',
              upper: [''],
            ))
            .addWhereClause(IndexWhereClause.greaterThan(
              indexName: r'nama',
              lower: [''],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.greaterThan(
              indexName: r'nama',
              lower: [''],
            ))
            .addWhereClause(IndexWhereClause.lessThan(
              indexName: r'nama',
              upper: [''],
            ));
      }
    });
  }
}

extension KatalogBahanQueryFilter
    on QueryBuilder<KatalogBahan, KatalogBahan, QFilterCondition> {
  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      hargaBeliEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'hargaBeli',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      hargaBeliGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'hargaBeli',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      hargaBeliLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'hargaBeli',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      hargaBeliBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'hargaBeli',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition> idBetween(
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

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      isActiveEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isActive',
        value: value,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      kategoriEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kategori',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      kategoriGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'kategori',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      kategoriLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'kategori',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      kategoriBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'kategori',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      kategoriStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'kategori',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      kategoriEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'kategori',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      kategoriContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'kategori',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      kategoriMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'kategori',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      kategoriIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kategori',
        value: '',
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      kategoriIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'kategori',
        value: '',
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition> namaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nama',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      namaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nama',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition> namaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nama',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition> namaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nama',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      namaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'nama',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition> namaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'nama',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition> namaContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'nama',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition> namaMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'nama',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      namaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nama',
        value: '',
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      namaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'nama',
        value: '',
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      qtyBeliEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'qtyBeli',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      qtyBeliGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'qtyBeli',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      qtyBeliLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'qtyBeli',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      qtyBeliBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'qtyBeli',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition> satuanEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'satuan',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      satuanGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'satuan',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      satuanLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'satuan',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition> satuanBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'satuan',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      satuanStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'satuan',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      satuanEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'satuan',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      satuanContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'satuan',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition> satuanMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'satuan',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      satuanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'satuan',
        value: '',
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      satuanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'satuan',
        value: '',
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      tglUpdateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tglUpdate',
        value: value,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      tglUpdateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tglUpdate',
        value: value,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      tglUpdateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tglUpdate',
        value: value,
      ));
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterFilterCondition>
      tglUpdateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tglUpdate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension KatalogBahanQueryObject
    on QueryBuilder<KatalogBahan, KatalogBahan, QFilterCondition> {}

extension KatalogBahanQueryLinks
    on QueryBuilder<KatalogBahan, KatalogBahan, QFilterCondition> {}

extension KatalogBahanQuerySortBy
    on QueryBuilder<KatalogBahan, KatalogBahan, QSortBy> {
  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortByHargaBeli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaBeli', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortByHargaBeliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaBeli', Sort.desc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortByKategori() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kategori', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortByKategoriDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kategori', Sort.desc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortByNama() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nama', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortByNamaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nama', Sort.desc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortByQtyBeli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyBeli', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortByQtyBeliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyBeli', Sort.desc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortBySatuan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'satuan', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortBySatuanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'satuan', Sort.desc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortByTglUpdate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tglUpdate', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> sortByTglUpdateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tglUpdate', Sort.desc);
    });
  }
}

extension KatalogBahanQuerySortThenBy
    on QueryBuilder<KatalogBahan, KatalogBahan, QSortThenBy> {
  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenByHargaBeli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaBeli', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenByHargaBeliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hargaBeli', Sort.desc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenByKategori() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kategori', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenByKategoriDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kategori', Sort.desc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenByNama() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nama', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenByNamaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nama', Sort.desc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenByQtyBeli() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyBeli', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenByQtyBeliDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyBeli', Sort.desc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenBySatuan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'satuan', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenBySatuanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'satuan', Sort.desc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenByTglUpdate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tglUpdate', Sort.asc);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QAfterSortBy> thenByTglUpdateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tglUpdate', Sort.desc);
    });
  }
}

extension KatalogBahanQueryWhereDistinct
    on QueryBuilder<KatalogBahan, KatalogBahan, QDistinct> {
  QueryBuilder<KatalogBahan, KatalogBahan, QDistinct> distinctByHargaBeli() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hargaBeli');
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QDistinct> distinctByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isActive');
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QDistinct> distinctByKategori(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kategori', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QDistinct> distinctByNama(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nama', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QDistinct> distinctByQtyBeli() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'qtyBeli');
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QDistinct> distinctBySatuan(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'satuan', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<KatalogBahan, KatalogBahan, QDistinct> distinctByTglUpdate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tglUpdate');
    });
  }
}

extension KatalogBahanQueryProperty
    on QueryBuilder<KatalogBahan, KatalogBahan, QQueryProperty> {
  QueryBuilder<KatalogBahan, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<KatalogBahan, double, QQueryOperations> hargaBeliProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hargaBeli');
    });
  }

  QueryBuilder<KatalogBahan, bool, QQueryOperations> isActiveProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isActive');
    });
  }

  QueryBuilder<KatalogBahan, String, QQueryOperations> kategoriProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kategori');
    });
  }

  QueryBuilder<KatalogBahan, String, QQueryOperations> namaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nama');
    });
  }

  QueryBuilder<KatalogBahan, double, QQueryOperations> qtyBeliProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'qtyBeli');
    });
  }

  QueryBuilder<KatalogBahan, String, QQueryOperations> satuanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'satuan');
    });
  }

  QueryBuilder<KatalogBahan, DateTime, QQueryOperations> tglUpdateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tglUpdate');
    });
  }
}
