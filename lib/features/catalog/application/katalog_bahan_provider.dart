import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:isar/isar.dart';
import '../../../core/database/isar_config.dart';
import '../domain/katalog_bahan.dart';
import '../../recipe/application/resep_provider.dart';

part 'katalog_bahan_provider.g.dart';

@riverpod
class KatalogBahanNotifier extends _$KatalogBahanNotifier {
  Isar get isar => IsarConfig.instance;

  @override
  Future<List<KatalogBahan>> build() async {
    return _fetchActive();
  }

  Future<List<KatalogBahan>> _fetchActive() async {
    return await isar.katalogBahans
        .filter()
        .isActiveEqualTo(true)
        .sortByNama()
        .findAll();
  }

  Future<void> add(KatalogBahan bahan) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      bahan.tglUpdate = DateTime.now();
      await isar.writeTxn(() async {
        await isar.katalogBahans.put(bahan);
      });
      ref.invalidate(resepListNotifierProvider);
      return _fetchActive();
    });
  }

  Future<void> updateBahan(KatalogBahan bahan) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      bahan.tglUpdate = DateTime.now();
      await isar.writeTxn(() async {
        await isar.katalogBahans.put(bahan);
      });
      ref.invalidate(resepListNotifierProvider);
      return _fetchActive();
    });
  }

  Future<void> softDelete(int id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final bahan = await isar.katalogBahans.get(id);
      if (bahan != null) {
        bahan.isActive = false;
        bahan.tglUpdate = DateTime.now();
        await isar.writeTxn(() async {
          await isar.katalogBahans.put(bahan);
        });
        ref.invalidate(resepListNotifierProvider);
      }
      return _fetchActive();
    });
  }

  Future<void> injectDummyData() async {
    final dummies = [
      KatalogBahan()..nama = 'Tepung Terigu Segitiga Biru'..hargaBeli = 12000..qtyBeli = 1000..satuan = 'Gram'..kategori = 'Bahan Utama'..isActive = true..tglUpdate = DateTime.now().subtract(const Duration(days: 16)), // Stale warning trigger!
      KatalogBahan()..nama = 'Telur Ayam'..hargaBeli = 28000..qtyBeli = 1000..satuan = 'Gram'..kategori = 'Bahan Utama'..isActive = true..tglUpdate = DateTime.now(),
      KatalogBahan()..nama = 'Gula Pasir Gulaku'..hargaBeli = 16000..qtyBeli = 1000..satuan = 'Gram'..kategori = 'Bumbu'..isActive = true..tglUpdate = DateTime.now(),
      KatalogBahan()..nama = 'Mentega Blueband'..hargaBeli = 10500..qtyBeli = 200..satuan = 'Gram'..kategori = 'Bahan Utama'..isActive = true..tglUpdate = DateTime.now(),
      KatalogBahan()..nama = 'Minyak Goreng Sania'..hargaBeli = 35000..qtyBeli = 2000..satuan = 'Ml'..kategori = 'Bahan Utama'..isActive = true..tglUpdate = DateTime.now(),
      KatalogBahan()..nama = 'Thinwall Kotak Makan 500ml'..hargaBeli = 15000..qtyBeli = 25..satuan = 'Pcs'..kategori = 'Kemasan'..isActive = true..tglUpdate = DateTime.now(),
      KatalogBahan()..nama = 'Sendok Garpu Plastik'..hargaBeli = 6000..qtyBeli = 50..satuan = 'Pcs'..kategori = 'Kemasan'..isActive = true..tglUpdate = DateTime.now(),
      KatalogBahan()..nama = 'Susu UHT Full Cream'..hargaBeli = 19000..qtyBeli = 1000..satuan = 'Ml'..kategori = 'Bahan Utama'..isActive = true..tglUpdate = DateTime.now().subtract(const Duration(days: 20)),
      KatalogBahan()..nama = 'Kopi Bubuk Arabika'..hargaBeli = 80000..qtyBeli = 1000..satuan = 'Gram'..kategori = 'Bahan Utama'..isActive = true..tglUpdate = DateTime.now(),
      KatalogBahan()..nama = 'Plastik HD Kresek Kecil'..hargaBeli = 5000..qtyBeli = 100..satuan = 'Pcs'..kategori = 'Kemasan'..isActive = true..tglUpdate = DateTime.now(),
    ];
    
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await isar.writeTxn(() async {
        await isar.katalogBahans.putAll(dummies);
      });
      return _fetchActive();
    });
  }
}
