import '../../catalog/domain/katalog_bahan.dart';

class BahanResep {
  final KatalogBahan bahan;
  final double quantityUsed;
  final String satuanUsed;
  final double subTotal;

  BahanResep({
    required this.bahan,
    required this.quantityUsed,
    required this.satuanUsed,
    required this.subTotal,
  });

  BahanResep copyWith({
    KatalogBahan? bahan,
    double? quantityUsed,
    String? satuanUsed,
    double? subTotal,
  }) {
    return BahanResep(
      bahan: bahan ?? this.bahan,
      quantityUsed: quantityUsed ?? this.quantityUsed,
      satuanUsed: satuanUsed ?? this.satuanUsed,
      subTotal: subTotal ?? this.subTotal,
    );
  }
}
