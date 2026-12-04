import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../../features/catalog/domain/katalog_bahan.dart';
import '../../features/recipe/domain/resep.dart';

class IsarConfig {
  static late Isar _isar;

  static Isar get instance => _isar;

  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [KatalogBahanSchema, ResepSchema],
      directory: dir.path,
    );
  }
}
