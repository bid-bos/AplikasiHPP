import 'package:isar/isar.dart';

part 'katalog_bahan.g.dart';

@collection
class KatalogBahan {
  Id id = Isar.autoIncrement;

  @Index(type: IndexType.value)
  late String nama;

  late double hargaBeli;

  late double qtyBeli;

  /// Satuan enum values: Gram, Kg, Ml, Liter, Pcs
  late String satuan;
  String kategori = 'Bahan Utama'; // Bahan Utama, Bumbu, Kemasan, Operasional, Lainnya

  bool isActive = true;

  late DateTime tglUpdate;
}
