import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../application/resep_provider.dart';
import '../application/reverse_hpp_provider.dart';
import '../../../main.dart';

class DaftarMenuPage extends ConsumerWidget {
  const DaftarMenuPage({super.key});

  String _formatRupiah(double amount) {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(amount);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menuAsync = ref.watch(resepListNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Menu'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Menu',
            onPressed: () {
              ref.invalidate(resepListNotifierProvider);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Menu diperbarui!'), duration: Duration(seconds: 1)));
            },
          ),
        ],
      ),
      body: menuAsync.when(
        data: (views) {
          if (views.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withOpacity(0.05),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.receipt_long_rounded, size: 80, color: Theme.of(context).primaryColor.withOpacity(0.5)),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Belum ada resep menu',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black54),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Yuk racik resep pertamamu di tab Kalkulator sekarang!',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () => ref.read(mainNavIndexProvider.notifier).state = 1,
                      icon: const Icon(Icons.add),
                      label: const Text('Buat Resep Baru'),
                    ),
                  ],
                ),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 16),
            itemCount: views.length,
            itemBuilder: (context, index) {
              final view = views[index];
              final menu = view.resep;
              return Dismissible(
                key: ValueKey('${menu.id}_$index'),
                direction: DismissDirection.endToStart,
                background: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (direction) {
                  ref.read(resepListNotifierProvider.notifier).deleteResep(menu.id);
                },
                child: Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                      child: Icon(
                        Icons.menu_book_rounded,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            menu.namaResep,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        if (view.isWarning)
                          const Tooltip(
                            message: 'Margin Terancam! Harga bahan telah naik.',
                            child: Icon(Icons.warning_amber_rounded, color: Colors.red, size: 20),
                          ),
                      ],
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (menu.porsi > 1)
                          Container(
                            margin: const EdgeInsets.only(bottom: 4),
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.blue.shade200)),
                            child: Text('Resep untuk ${menu.porsi} Porsi', style: TextStyle(fontSize: 10, color: Colors.blue.shade700, fontWeight: FontWeight.bold)),
                          ),
                        Text(
                          menu.porsi > 1 ? 'Harga Jual (Per Porsi): ${_formatRupiah(menu.hargaJual)} (Margin ${menu.targetMargin.toStringAsFixed(1)}%)' : 'Harga Jual: ${_formatRupiah(menu.hargaJual)} (Margin ${menu.targetMargin.toStringAsFixed(1)}%)',
                          style: const TextStyle(fontSize: 13),
                        ),
                        if (menu.biayaOperasional > 0)
                          Text(
                            'Biaya Operasional: ${_formatRupiah(menu.biayaOperasional)}',
                            style: const TextStyle(fontSize: 12, color: Colors.black54),
                          ),
                        if (view.isWarning)
                          Text(
                            menu.porsi > 1 ? 'HPP Bahan Keseluruhan: ${_formatRupiah(view.currentHPP)} (OVERBUDGET!)' : 'HPP Aktual: ${_formatRupiah(view.currentHPP)} (OVERBUDGET!)',
                            style: const TextStyle(fontSize: 12, color: Colors.red, fontWeight: FontWeight.bold),
                          ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.edit, color: Theme.of(context).primaryColor),
                      onPressed: () {
                        // Load the recipe and jump to Kalkulator (Index 1)
                        ref.read(recipeSimulatorNotifierProvider.notifier).loadRecipe(menu);
                        ref.read(mainNavIndexProvider.notifier).state = 1;
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
