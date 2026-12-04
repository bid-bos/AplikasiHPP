import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'core/database/isar_config.dart';
import 'features/recipe/presentation/daftar_menu_page.dart';
import 'features/calculator/presentation/kalkulator_page.dart';
import 'features/catalog/presentation/katalog_bahan_page.dart';

final mainNavIndexProvider = StateProvider<int>((ref) => 0);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Isar DB
  await IsarConfig.init();

  runApp(
    const ProviderScope(
      child: KalkulatorHppApp(),
    ),
  );
}

class KalkulatorHppApp extends ConsumerWidget {
  const KalkulatorHppApp({super.key});

  final List<Widget> _pages = const [
    DaftarMenuPage(),
    KalkulatorPage(),
    KatalogBahanPage(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(mainNavIndexProvider);

    return MaterialApp(
      title: 'Kalkulator HPP',
      theme: AppTheme.lightTheme,
      home: Scaffold(
        body: IndexedStack(
          index: currentIndex,
          children: _pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) {
            ref.read(mainNavIndexProvider.notifier).state = index;
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book_outlined),
              activeIcon: Icon(Icons.menu_book_rounded),
              label: 'Menu',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calculate_outlined),
              activeIcon: Icon(Icons.calculate_rounded),
              label: 'Kalkulator',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.inventory_2_outlined),
              activeIcon: Icon(Icons.inventory_2_rounded),
              label: 'Katalog',
            ),
          ],
        ),
      ),
    );
  }
}
