import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../recipe/application/reverse_hpp_provider.dart';
import '../../catalog/application/katalog_bahan_provider.dart';
import '../../catalog/domain/katalog_bahan.dart';
import '../../catalog/domain/katalog_bahan.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/config/app_config.dart';
import '../../../core/widgets/premium_dialog.dart';
import '../../recipe/application/resep_provider.dart';
import '../../../main.dart';

class KalkulatorPage extends ConsumerStatefulWidget {
  const KalkulatorPage({super.key});

  @override
  ConsumerState<KalkulatorPage> createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends ConsumerState<KalkulatorPage> {
  final _namaMenuController = TextEditingController();
  final _porsiController = TextEditingController(text: '1');
  final _targetPriceController = TextEditingController();
  final _biayaOperasionalController = TextEditingController();

  @override
  void dispose() {
    _namaMenuController.dispose();
    _porsiController.dispose();
    _targetPriceController.dispose();
    _biayaOperasionalController.dispose();
    super.dispose();
  }

  String _formatRupiah(double amount) {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(amount);
  }

  void _simpanResep(SimulatorState simulatorState) {
    final namaMenu = _namaMenuController.text.trim();
    if (namaMenu.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama menu tidak boleh kosong')),
      );
      return;
    }
    if (simulatorState.items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tambahkan setidaknya satu bahan ke resep')),
      );
      return;
    }

    if (simulatorState.editId == null) {
      final resepList = ref.read(resepListNotifierProvider).value ?? [];
      if (!AppConfig.isPremium && resepList.length >= AppConfig.maxResepGratis) {
        PremiumDialog.show(
          context,
          title: 'Uji Coba Terbatas! 🚀',
          message: 'Anda telah mencapai batas maksimal pembuatan ${AppConfig.maxResepGratis} Resep di versi Gratis. Hapus batasan ini dan kelola bisnis Anda tanpa batas dengan beralih ke versi Premium!',
        );
        return;
      }
    }

    ref.read(recipeSimulatorNotifierProvider.notifier).saveRecipe(namaMenu);
    ref.read(recipeSimulatorNotifierProvider.notifier).clear();
    _namaMenuController.clear();
    _targetPriceController.clear();
    
    // Navigate back to Menu List (Index 0)
    ref.read(mainNavIndexProvider.notifier).state = 0;
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Resep berhasil disimpan!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(recipeSimulatorNotifierProvider, (previous, next) {
      if (previous?.editId != next.editId && next.editId != null) {
        _namaMenuController.text = next.namaResep;
        _porsiController.text = next.porsi.toString();
        final formatter = NumberFormat.currency(locale: 'id_ID', symbol: '', decimalDigits: 0);
        _targetPriceController.text = formatter.format(next.targetSellingPrice).trim();
        _biayaOperasionalController.text = formatter.format(next.biayaOperasional).trim();
      }
    });

    final simulatorState = ref.watch(recipeSimulatorNotifierProvider);
    final totalOmzet = simulatorState.targetSellingPrice * simulatorState.porsi;
    final targetHpp = totalOmzet * (1 - simulatorState.targetMargin / 100) - simulatorState.biayaOperasional;
    final currentHpp = simulatorState.currentHPP;
    final totalModal = currentHpp + simulatorState.biayaOperasional;
    
    // Calculate recommendation based on CURRENT HPP + Operational
    final marginDivider = (1 - simulatorState.targetMargin / 100);
    final rekomendasiHarga = marginDivider > 0 ? (totalModal / marginDivider) / simulatorState.porsi : 0.0;
    
    final totalModalAkhir = simulatorState.simulatedHPP + simulatorState.biayaOperasional;
    final keuntungan = totalOmzet - totalModalAkhir;

    final isOverbudget = currentHpp > targetHpp && simulatorState.targetSellingPrice > 0;
    final impossibleToReach = isOverbudget && (targetHpp < simulatorState.items.where((i) => i.isLocked).fold(0.0, (sum, i) => sum + i.originalSubTotal));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reverse-HPP Simulator'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(recipeSimulatorNotifierProvider.notifier).clear();
              _namaMenuController.clear();
              _targetPriceController.clear();
            },
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextField(
                          controller: _namaMenuController,
                          decoration: const InputDecoration(
                            labelText: 'Nama Resep / Menu',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.restaurant_menu),
                          ),
                          onChanged: (val) => ref.read(recipeSimulatorNotifierProvider.notifier).updateNamaResep(val),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 1,
                        child: TextField(
                          controller: _porsiController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Hasil Porsi',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.pie_chart),
                          ),
                          onChanged: (val) {
                            final p = int.tryParse(val) ?? 1;
                            ref.read(recipeSimulatorNotifierProvider.notifier).updatePorsi(p > 0 ? p : 1);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextField(
                          controller: _targetPriceController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: simulatorState.porsi > 1 ? 'Target Harga Jual (Per Porsi)' : 'Target Harga Jual (Rp)',
                            helperText: simulatorState.porsi > 1 ? 'Harga untuk 1 porsi/slice' : 'Harga jual untuk resep ini',
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.attach_money),
                          ),
                          inputFormatters: [CurrencyInputFormatter()],
                          onChanged: (val) {
                            final price = double.tryParse(val.replaceAll('.', '')) ?? 0;
                            ref.read(recipeSimulatorNotifierProvider.notifier).updateSellingPrice(price);
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 1,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade400),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text('Target Margin', style: TextStyle(fontSize: 12, color: Colors.grey)),
                              Text(
                                '${simulatorState.targetMargin.toStringAsFixed(0)}%',
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (rekomendasiHarga > 0)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Row(
                        children: [
                          Icon(Icons.lightbulb, color: Colors.amber.shade700, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            'Rekomendasi Harga: ${_formatRupiah(rekomendasiHarga)}',
                            style: TextStyle(color: Colors.amber.shade800, fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                          const SizedBox(width: 8),
                          InkWell(
                            onTap: () {
                              final priceStr = rekomendasiHarga.toInt().toString();
                              _targetPriceController.text = NumberFormat.currency(locale: 'id_ID', symbol: '', decimalDigits: 0).format(rekomendasiHarga).trim();
                              ref.read(recipeSimulatorNotifierProvider.notifier).updateSellingPrice(rekomendasiHarga);
                            },
                            child: const Text('Gunakan', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 12, decoration: TextDecoration.underline)),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 8),
                  Slider(
                    value: simulatorState.targetMargin,
                    min: 0,
                    max: 100,
                    divisions: 100,
                    activeColor: Theme.of(context).primaryColor,
                    label: '${simulatorState.targetMargin.toStringAsFixed(0)}%',
                    onChanged: (val) {
                      ref.read(recipeSimulatorNotifierProvider.notifier).updateMargin(val);
                    },
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _biayaOperasionalController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Biaya Operasional (Rp)',
                      helperText: 'Biaya di luar bahan (kemasan, gas, dll) per resep',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.shopping_bag),
                    ),
                    inputFormatters: [CurrencyInputFormatter()],
                    onChanged: (val) {
                      final cost = double.tryParse(val.replaceAll('.', '')) ?? 0;
                      ref.read(recipeSimulatorNotifierProvider.notifier).updateBiayaOperasional(cost);
                    },
                  ),
                  const SizedBox(height: 16),
                  
                  // Dashboard Card
                  Card(
                    color: isOverbudget ? const Color(0xFFEA580C) : Theme.of(context).primaryColor,
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Text('Target HPP (Maks)', style: TextStyle(color: Colors.white70, fontSize: 13)),
                                    const SizedBox(width: 4),
                                    InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (ctx) => AlertDialog(
                                            title: const Text('Cara Perhitungan'),
                                            content: const Text(
                                              'Target HPP (Harga Pokok Penjualan) dihitung dengan rumus:\n\n'
                                              'Target HPP = Target Omzet - (Target Omzet × Margin %) - Biaya Operasional\n\n'
                                              'Simulator akan mencoba memotong kuantitas bahan yang "Tidak Terkunci" agar total biaya (Biaya Simulasi) bisa mencapai angka Target HPP ini.',
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(ctx),
                                                child: const Text('Mengerti'),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                      child: const Icon(Icons.info_outline, color: Colors.white70, size: 16),
                                    ),
                                  ],
                                ),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(_formatRupiah(targetHpp), style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    const Text('Total HPP Akhir', style: TextStyle(color: Colors.white70, fontSize: 13)),
                                    if (simulatorState.simulatedHPP < simulatorState.currentHPP) ...[
                                      const SizedBox(width: 4),
                                      const Icon(Icons.auto_awesome, color: Colors.amber, size: 16),
                                    ]
                                  ],
                                ),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerRight,
                                  child: Text(_formatRupiah(simulatorState.simulatedHPP), style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (impossibleToReach)
                    const Padding(
                      padding: EdgeInsets.only(top: 8.0),
                      child: Text(
                        'Target HPP mustahil dicapai. Harga bahan terkunci (Locked) melebihi batas target!',
                        style: TextStyle(color: Color(0xFFEA580C), fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ),
                  const SizedBox(height: 16),
                  
                  // Financial Details
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Total Modal Bahan', style: TextStyle(color: Colors.black54)),
                            Text(_formatRupiah(simulatorState.simulatedHPP)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Biaya Operasional', style: TextStyle(color: Colors.black54)),
                            Text('+ ${_formatRupiah(simulatorState.biayaOperasional)}'),
                          ],
                        ),
                        const Divider(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Total Modal Keseluruhan', style: TextStyle(fontWeight: FontWeight.bold)),
                            Text(_formatRupiah(totalModalAkhir), style: const TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Proyeksi Keuntungan Keseluruhan', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                            Text(_formatRupiah(keuntungan), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                          ],
                        ),
                        if (simulatorState.porsi > 1) ...[
                          const Divider(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Modal Per Porsi (${simulatorState.porsi}x)', style: const TextStyle(color: Colors.black87)),
                              Text(_formatRupiah(totalModalAkhir / simulatorState.porsi), style: const TextStyle(color: Colors.black87)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Keuntungan Per Porsi', style: const TextStyle(color: Colors.green)),
                              Text(_formatRupiah(simulatorState.targetSellingPrice - (totalModalAkhir / simulatorState.porsi)), style: const TextStyle(color: Colors.green)),
                            ],
                          ),
                        ]
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Divider(),
            ),
          ),

          // Ingredient List
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                if (simulatorState.items.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Center(child: Text('Belum ada bahan dalam resep.')),
                  );
                }
                final item = simulatorState.items[index];
                final isReduced = item.simulatedQty < item.originalQty;

                return Dismissible(
                  key: ValueKey('${item.bahan.id}_$index'),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(12)),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (direction) {
                    ref.read(recipeSimulatorNotifierProvider.notifier).removeBahan(index);
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                        child: Icon(Icons.restaurant_menu, color: Theme.of(context).primaryColor),
                      ),
                      title: Text(item.bahan.nama, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(item.bahan.kategori, style: const TextStyle(fontSize: 10, color: Colors.black54)),
                          ),
                          if (isReduced) ...[
                            Text(
                              'Awal: ${item.originalQty.toStringAsFixed(2)} ${item.satuanUsed}',
                              style: const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey, fontSize: 12),
                            ),
                            Text(
                              'Saran Qty: ${item.simulatedQty.toStringAsFixed(2)} ${item.satuanUsed}',
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFEA580C)),
                            ),
                          ] else ...[
                            Text('${item.simulatedQty.toStringAsFixed(2)} ${item.satuanUsed}'),
                          ],
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _formatRupiah(item.simulatedSubTotal),
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          IconButton(
                            icon: Icon(
                              item.isLocked ? Icons.lock : Icons.lock_open,
                              color: item.isLocked ? Theme.of(context).primaryColor : Colors.grey,
                            ),
                            onPressed: () {
                              ref.read(recipeSimulatorNotifierProvider.notifier).toggleLock(index);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
              childCount: simulatorState.items.isEmpty ? 1 : simulatorState.items.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5)),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _showAddBahanSheet(context, ref),
                  icon: const Icon(Icons.add),
                  label: const Text('Bahan'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Theme.of(context).primaryColor,
                    side: BorderSide(color: Theme.of(context).primaryColor),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _simpanResep(simulatorState),
                  icon: const Icon(Icons.save),
                  label: Text(simulatorState.editId != null ? 'Update' : 'Simpan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddBahanSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: const AddBahanToResepSheet(),
        );
      },
    );
  }
}

class AddBahanToResepSheet extends ConsumerStatefulWidget {
  const AddBahanToResepSheet({super.key});

  @override
  ConsumerState<AddBahanToResepSheet> createState() => _AddBahanToResepSheetState();
}

class _AddBahanToResepSheetState extends ConsumerState<AddBahanToResepSheet> {
  KatalogBahan? _selectedBahan;
  final _qtyController = TextEditingController();
  final _searchController = TextEditingController();
  String? _selectedSatuan;

  @override
  void dispose() {
    _qtyController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<String> _getCompatibleUnits(String? baseUnit) {
    if (baseUnit == null) return [];
    final lower = baseUnit.toLowerCase();
    if (lower == 'kg' || lower == 'gram') return ['Gram', 'Kg'];
    if (lower == 'liter' || lower == 'ml') return ['Ml', 'Liter'];
    return [baseUnit];
  }

  @override
  Widget build(BuildContext context) {
    final katalogBahanAsync = ref.watch(katalogBahanNotifierProvider);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Tambah Bahan ke Resep', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          katalogBahanAsync.when(
            data: (bahanList) {
              return Autocomplete<KatalogBahan>(
                displayStringForOption: (option) => option.nama,
                optionsBuilder: (textEditingValue) {
                  if (textEditingValue.text.isEmpty) {
                    return const Iterable<KatalogBahan>.empty();
                  }
                  return bahanList.where((b) => b.nama.toLowerCase().contains(textEditingValue.text.toLowerCase()));
                },
                onSelected: (selection) {
                  setState(() {
                    _selectedBahan = selection;
                    final compatible = _getCompatibleUnits(selection.satuan);
                    if (compatible.contains(selection.satuan)) {
                      _selectedSatuan = selection.satuan;
                    } else if (compatible.isNotEmpty) {
                      _selectedSatuan = compatible.first;
                    } else {
                      _selectedSatuan = null;
                    }
                  });
                },
                fieldViewBuilder: (context, controller, focusNode, onEditingComplete) {
                  // Bind to external controller to check value later
                  _searchController.text = controller.text;
                  controller.addListener(() {
                    _searchController.text = controller.text;
                  });
                  return TextField(
                    controller: controller,
                    focusNode: focusNode,
                    onEditingComplete: onEditingComplete,
                    decoration: const InputDecoration(
                      labelText: 'Cari Bahan...',
                      border: OutlineInputBorder(),
                    ),
                  );
                },
              );
            },
            loading: () => const CircularProgressIndicator(),
            error: (e, s) => Text('Error: $e'),
          ),
          
          if (_selectedBahan == null && _searchController.text.isNotEmpty)
             Padding(
               padding: const EdgeInsets.only(top: 8.0),
               child: OutlinedButton.icon(
                 onPressed: () {
                   // This simulates the "Smart Catalog" feature.
                   // The user would be redirected to the Catalog form here.
                   Navigator.pop(context);
                   ref.read(mainNavIndexProvider.notifier).state = 2; // Jump to catalog
                   ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(content: Text('Silakan tambahkan "${_searchController.text}" di Gudang terlebih dahulu.')),
                   );
                 },
                 icon: const Icon(Icons.add_circle_outline),
                 label: Text('Tambahkan "${_searchController.text}" ke Katalog?'),
               ),
             ),
             
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextField(
                  controller: _qtyController,
                  decoration: const InputDecoration(
                    labelText: 'Jumlah Digunakan',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 1,
                child: DropdownButtonFormField<String>(
                  value: _selectedSatuan,
                  decoration: const InputDecoration(
                    labelText: 'Satuan',
                    border: OutlineInputBorder(),
                  ),
                  items: _getCompatibleUnits(_selectedBahan?.satuan)
                      .map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: _selectedBahan == null
                      ? null
                      : (newValue) {
                          setState(() {
                            _selectedSatuan = newValue;
                          });
                        },
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              if (_selectedBahan != null && _qtyController.text.isNotEmpty && _selectedSatuan != null) {
                final qty = double.tryParse(_qtyController.text) ?? 0;
                ref.read(recipeSimulatorNotifierProvider.notifier).addBahan(_selectedBahan!, qty, _selectedSatuan!);
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
            ),
            child: const Text('Tambahkan'),
          ),
        ],
      ),
    );
  }
}
