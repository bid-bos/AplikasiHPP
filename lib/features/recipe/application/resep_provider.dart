import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:isar/isar.dart';
import '../../../core/database/isar_config.dart';
import '../domain/resep.dart';
import '../../catalog/domain/katalog_bahan.dart';

part 'resep_provider.g.dart';

class ResepView {
  final Resep resep;
  final double currentHPP;
  final bool isWarning;

  ResepView(this.resep, this.currentHPP, this.isWarning);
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

@riverpod
class ResepListNotifier extends _$ResepListNotifier {
  Isar get isar => IsarConfig.instance;

  @override
  Future<List<ResepView>> build() async {
    return _fetchReseps();
  }

  Future<List<ResepView>> _fetchReseps() async {
    final reseps = await isar.reseps.where().sortByCreatedAtDesc().findAll();
    List<ResepView> views = [];

    for (var resep in reseps) {
      double currentHpp = 0;
      for (var komp in resep.komposisi) {
        final bahan = await isar.katalogBahans.get(komp.idBahan);
        if (bahan != null) {
          final qtyInBase = _convertToBase(komp.qtyPakai, komp.satuanUsed, bahan.satuan);
          final cost = (bahan.hargaBeli / bahan.qtyBeli) * qtyInBase;
          currentHpp += cost;
        }
      }
      final actualPorsi = resep.porsi <= 0 ? 1 : resep.porsi;
      final totalOmzet = resep.hargaJual * actualPorsi;
      final targetHpp = totalOmzet * (1 - resep.targetMargin / 100) - resep.biayaOperasional;
      final isWarning = currentHpp > targetHpp && targetHpp > 0;
      views.add(ResepView(resep, currentHpp, isWarning));
    }
    return views;
  }

  Future<void> deleteResep(int id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await isar.writeTxn(() async {
        await isar.reseps.delete(id);
      });
      return _fetchReseps();
    });
  }
}
