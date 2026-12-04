import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/bahan_resep.dart';
import '../../catalog/domain/katalog_bahan.dart';

part 'kalkulator_provider.g.dart';

@riverpod
class KalkulatorNotifier extends _$KalkulatorNotifier {
  @override
  List<BahanResep> build() {
    return [];
  }

  double _convertToBase(double qty, String fromUnit, String toUnit) {
    if (fromUnit == toUnit) return qty;
    final f = fromUnit.toLowerCase();
    final t = toUnit.toLowerCase();
    if (f == 'gram' && t == 'kg') return qty / 1000;
    if (f == 'kg' && t == 'gram') return qty * 1000;
    if (f == 'ml' && t == 'liter') return qty / 1000;
    if (f == 'liter' && t == 'ml') return qty * 1000;
    return qty;
  }

  void addBahan(KatalogBahan bahan, double quantityUsed, String satuanUsed) {
    final qtyInBaseUnit = _convertToBase(quantityUsed, satuanUsed, bahan.satuan);
    final subTotal = (bahan.hargaBeli / bahan.qtyBeli) * qtyInBaseUnit;
    final item = BahanResep(
      bahan: bahan,
      quantityUsed: quantityUsed,
      satuanUsed: satuanUsed,
      subTotal: subTotal,
    );
    state = [...state, item];
  }

  void removeBahan(int index) {
    final list = [...state];
    list.removeAt(index);
    state = list;
  }

  void clear() {
    state = [];
  }

  double get grandTotal {
    return state.fold(0, (total, item) => total + item.subTotal);
  }
}
