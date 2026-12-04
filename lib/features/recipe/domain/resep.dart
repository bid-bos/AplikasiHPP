import 'package:isar/isar.dart';

part 'resep.g.dart';

@collection
class Resep {
  Id id = Isar.autoIncrement;

  @Index(type: IndexType.value)
  late String namaResep;

  late double targetMargin;

  late double hargaJual;

  double biayaOperasional = 0;
  int porsi = 1;

  late DateTime createdAt;

  late List<Komposisi> komposisi = [];
}

@embedded
class Komposisi {
  /// Refers to KatalogBahan.id
  late int idBahan;

  late double qtyPakai;

  late String satuanUsed;

  /// Used for Reverse-HPP simulation.
  /// If true, this ingredient's cost/qty is NOT reduced when adjusting margin.
  bool isLocked = false;
}
