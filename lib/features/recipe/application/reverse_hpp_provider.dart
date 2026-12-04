import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:isar/isar.dart';
import '../../../core/database/isar_config.dart';
import '../../catalog/domain/katalog_bahan.dart';
import '../domain/resep.dart';

part 'reverse_hpp_provider.g.dart';

class SimulatorState {
  final int? editId;
  final String namaResep;
  final List<SimulatedKomposisi> items;
  final double targetMargin;
  final double targetSellingPrice; // Harga per Porsi
  final double biayaOperasional;
  final int porsi;

  SimulatorState({
    this.editId,
    this.namaResep = '',
    required this.items,
    required this.targetMargin,
    required this.targetSellingPrice,
    this.biayaOperasional = 0,
    this.porsi = 1,
  });

  SimulatorState copyWith({
    int? editId,
    String? namaResep,
    List<SimulatedKomposisi>? items,
    double? targetMargin,
    double? targetSellingPrice,
    double? biayaOperasional,
    int? porsi,
  }) {
    return SimulatorState(
      editId: editId ?? this.editId,
      namaResep: namaResep ?? this.namaResep,
      items: items ?? this.items,
      targetMargin: targetMargin ?? this.targetMargin,
      targetSellingPrice: targetSellingPrice ?? this.targetSellingPrice,
      biayaOperasional: biayaOperasional ?? this.biayaOperasional,
      porsi: porsi ?? this.porsi,
    );
  }

  double get currentHPP => items.fold(0, (sum, item) => sum + item.originalSubTotal);
  double get simulatedHPP => items.fold(0, (sum, item) => sum + item.simulatedSubTotal);
}

class SimulatedKomposisi {
  final KatalogBahan bahan;
  final double originalQty;
  final String satuanUsed;
  final bool isLocked;
  final double simulatedQty;
  final double simulatedSubTotal;

  SimulatedKomposisi({
    required this.bahan,
    required this.originalQty,
    required this.satuanUsed,
    required this.isLocked,
    required this.simulatedQty,
    required this.simulatedSubTotal,
  });

  double get originalSubTotal {
    final qtyInBase = _convertToBase(originalQty, satuanUsed, bahan.satuan);
    return (bahan.hargaBeli / bahan.qtyBeli) * qtyInBase;
  }

  SimulatedKomposisi copyWith({
    KatalogBahan? bahan,
    double? originalQty,
    String? satuanUsed,
    bool? isLocked,
    double? simulatedQty,
    double? simulatedSubTotal,
  }) {
    return SimulatedKomposisi(
      bahan: bahan ?? this.bahan,
      originalQty: originalQty ?? this.originalQty,
      satuanUsed: satuanUsed ?? this.satuanUsed,
      isLocked: isLocked ?? this.isLocked,
      simulatedQty: simulatedQty ?? this.simulatedQty,
      simulatedSubTotal: simulatedSubTotal ?? this.simulatedSubTotal,
    );
  }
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

@Riverpod(keepAlive: true)
class RecipeSimulatorNotifier extends _$RecipeSimulatorNotifier {
  @override
  SimulatorState build() {
    return SimulatorState(items: [], targetMargin: 0, targetSellingPrice: 0, biayaOperasional: 0, porsi: 1);
  }

  Future<void> loadRecipe(Resep resep) async {
    final isar = IsarConfig.instance;
    final bahanIds = resep.komposisi.map((k) => k.idBahan).toList();
    final bahans = await isar.katalogBahans.getAll(bahanIds);

    List<SimulatedKomposisi> loadedItems = [];
    for (int i = 0; i < resep.komposisi.length; i++) {
      final komp = resep.komposisi[i];
      final bahan = bahans[i];
      if (bahan != null) {
        loadedItems.add(SimulatedKomposisi(
          bahan: bahan,
          originalQty: komp.qtyPakai, // We load the saved qty as the "original" for this session
          satuanUsed: komp.satuanUsed,
          isLocked: komp.isLocked,
          simulatedQty: komp.qtyPakai,
          simulatedSubTotal: 0,
        ));
      }
    }

    state = SimulatorState(
      editId: resep.id,
      namaResep: resep.namaResep,
      items: loadedItems,
      targetMargin: resep.targetMargin,
      targetSellingPrice: resep.hargaJual,
      biayaOperasional: resep.biayaOperasional,
      porsi: resep.porsi <= 0 ? 1 : resep.porsi,
    );
    _recalculate(state);
  }

  void updateNamaResep(String nama) {
    state = state.copyWith(namaResep: nama);
  }

  void addBahan(KatalogBahan bahan, double qty, String satuan) {
    final item = SimulatedKomposisi(
      bahan: bahan,
      originalQty: qty,
      satuanUsed: satuan,
      isLocked: false,
      simulatedQty: qty,
      simulatedSubTotal: 0,
    );
    final items = [...state.items, item];
    _recalculate(state.copyWith(items: items));
  }

  void removeBahan(int index) {
    final items = [...state.items];
    items.removeAt(index);
    _recalculate(state.copyWith(items: items));
  }

  void toggleLock(int index) {
    final items = [...state.items];
    items[index] = items[index].copyWith(isLocked: !items[index].isLocked);
    _recalculate(state.copyWith(items: items));
  }

  void updateMargin(double margin) {
    _recalculate(state.copyWith(targetMargin: margin));
  }

  void updateSellingPrice(double price) {
    _recalculate(state.copyWith(targetSellingPrice: price));
  }

  void updateBiayaOperasional(double cost) {
    _recalculate(state.copyWith(biayaOperasional: cost));
  }

  void updatePorsi(int porsi) {
    _recalculate(state.copyWith(porsi: porsi));
  }

  void clear() {
    state = SimulatorState(items: [], targetMargin: 0, targetSellingPrice: 0, biayaOperasional: 0, porsi: 1, namaResep: '', editId: null);
  }

  void _recalculate(SimulatorState newState) {
    if (newState.items.isEmpty) {
      state = newState;
      return;
    }

    final totalOmzet = newState.targetSellingPrice * newState.porsi;
    final targetHpp = totalOmzet * (1 - newState.targetMargin / 100) - newState.biayaOperasional;
    double currentHpp = 0;
    double lockedCost = 0;
    double unlockedCost = 0;

    for (var item in newState.items) {
      currentHpp += item.originalSubTotal;
      if (item.isLocked) {
        lockedCost += item.originalSubTotal;
      } else {
        unlockedCost += item.originalSubTotal;
      }
    }

    final deficit = currentHpp - targetHpp;

    List<SimulatedKomposisi> processedItems = [];
    
    // If we don't have a deficit (or it's negative), or all items are locked, or impossible to reach
    if (deficit <= 0 || unlockedCost == 0 || (targetHpp < lockedCost)) {
      for (var item in newState.items) {
        processedItems.add(item.copyWith(
          simulatedQty: item.originalQty,
          simulatedSubTotal: item.originalSubTotal,
        ));
      }
    } else {
      for (var item in newState.items) {
        if (item.isLocked) {
          processedItems.add(item.copyWith(
            simulatedQty: item.originalQty,
            simulatedSubTotal: item.originalSubTotal,
          ));
        } else {
          // Distribute deficit
          final reductionCost = deficit * (item.originalSubTotal / unlockedCost);
          final newCost = item.originalSubTotal - reductionCost;
          final pricePerUnit = item.originalQty > 0 ? (item.originalSubTotal / item.originalQty) : 0.0;
          final newQty = pricePerUnit > 0 ? (newCost / pricePerUnit) : 0.0;
          
          processedItems.add(item.copyWith(
            simulatedQty: newQty,
            simulatedSubTotal: newCost,
          ));
        }
      }
    }

    state = newState.copyWith(items: processedItems);
  }

  Future<void> saveRecipe(String namaResep) async {
    final isar = IsarConfig.instance;
    final resep = Resep()
      ..namaResep = namaResep
      ..targetMargin = state.targetMargin
      ..hargaJual = state.targetSellingPrice
      ..biayaOperasional = state.biayaOperasional
      ..porsi = state.porsi
      ..createdAt = DateTime.now()
      ..komposisi = state.items.map((e) => Komposisi()
        ..idBahan = e.bahan.id
        ..qtyPakai = e.simulatedQty // Save the REDUCED qty to hit the target!
        ..satuanUsed = e.satuanUsed
        ..isLocked = e.isLocked).toList();

    if (state.editId != null) {
      resep.id = state.editId!;
    }

    await isar.writeTxn(() async {
      await isar.reseps.put(resep);
    });
  }
}
