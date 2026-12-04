import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/katalog_bahan.dart';
import '../application/katalog_bahan_provider.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/config/app_config.dart';
import '../../../core/widgets/premium_dialog.dart';
import 'package:intl/intl.dart';

class KatalogBahanForm extends ConsumerStatefulWidget {
  final KatalogBahan? initialBahan;

  const KatalogBahanForm({super.key, this.initialBahan});

  @override
  ConsumerState<KatalogBahanForm> createState() => _KatalogBahanFormState();
}

class _KatalogBahanFormState extends ConsumerState<KatalogBahanForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _namaController;
  late TextEditingController _hargaController;
  late TextEditingController _qtyController;
  String _satuan = 'Gram';
  String _kategori = 'Bahan Utama';

  final List<String> _satuanOptions = ['Gram', 'Kg', 'Ml', 'Liter', 'Pcs'];
  final List<String> _kategoriOptions = ['Bahan Utama', 'Bumbu', 'Kemasan', 'Lainnya'];

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.initialBahan?.nama ?? '');
    _hargaController = TextEditingController(
        text: widget.initialBahan != null ? NumberFormat.currency(locale: 'id_ID', symbol: '', decimalDigits: 0).format(widget.initialBahan!.hargaBeli).trim() : '');
    _qtyController = TextEditingController(
        text: widget.initialBahan?.qtyBeli.toString() ?? '');
    if (widget.initialBahan != null) {
      if (_satuanOptions.contains(widget.initialBahan!.satuan)) {
        _satuan = widget.initialBahan!.satuan;
      }
      if (_kategoriOptions.contains(widget.initialBahan!.kategori)) {
        _kategori = widget.initialBahan!.kategori;
      }
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _hargaController.dispose();
    _qtyController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      final bahan = widget.initialBahan ?? KatalogBahan();
      bahan.nama = _namaController.text;
      bahan.hargaBeli = double.parse(_hargaController.text.replaceAll('.', ''));
      bahan.qtyBeli = double.parse(_qtyController.text);
      bahan.satuan = _satuan;
      bahan.kategori = _kategori;
      bahan.isActive = true;
      bahan.tglUpdate = DateTime.now();

      if (widget.initialBahan == null) {
        final existingList = ref.read(katalogBahanNotifierProvider).value ?? [];
        
        // Freemium Quota Check
        if (!AppConfig.isPremium && existingList.length >= AppConfig.maxBahanGratis) {
          PremiumDialog.show(
            context,
            title: 'Uji Coba Terbatas! 🚀',
            message: 'Anda telah mencapai batas maksimal penambahan ${AppConfig.maxBahanGratis} Bahan di versi Gratis. Hapus batasan ini dan selamatkan bisnis Anda dengan beralih ke versi Premium!',
          );
          return;
        }

        final duplicate = existingList.where((e) => e.nama.toLowerCase().trim() == bahan.nama.toLowerCase().trim()).firstOrNull;

        if (duplicate != null) {
          final choice = await showDialog<String>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('⚠️ Bahan Sudah Ada!'),
              content: Text('Bahan dengan nama "${duplicate.nama}" sepertinya sudah ada di gudang.\n\nApakah Anda ingin mengupdate harga/data bahan yang lama tersebut, atau menyimpannya sebagai data baru?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, 'cancel'),
                  child: const Text('Batal', style: TextStyle(color: Colors.grey)),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(ctx, 'update'),
                  child: const Text('Update Lama'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, 'new'),
                  child: const Text('Tetap Buat Baru'),
                ),
              ],
            ),
          );

          if (choice == 'cancel' || choice == null) {
            return;
          } else if (choice == 'update') {
            bahan.id = duplicate.id;
            ref.read(katalogBahanNotifierProvider.notifier).updateBahan(bahan);
            if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('✅ Data bahan berhasil diupdate!'), backgroundColor: Colors.green));
          } else if (choice == 'new') {
            ref.read(katalogBahanNotifierProvider.notifier).add(bahan);
            if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('✅ Bahan baru berhasil ditambahkan!'), backgroundColor: Colors.green));
          }
        } else {
          ref.read(katalogBahanNotifierProvider.notifier).add(bahan);
          if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('✅ Bahan baru berhasil ditambahkan!'), backgroundColor: Colors.green));
        }
      } else {
        ref.read(katalogBahanNotifierProvider.notifier).updateBahan(bahan);
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('✅ Data bahan berhasil diupdate!'), backgroundColor: Colors.green));
      }

      if (mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.initialBahan == null ? 'Tambah Bahan' : 'Edit Bahan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Bahan',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _hargaController,
                decoration: const InputDecoration(
                  labelText: 'Harga Beli (Rp)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [CurrencyInputFormatter()],
                validator: (value) {
                  if (value == null || double.tryParse(value.replaceAll('.', '')) == null) {
                    return 'Harga tidak valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextFormField(
                      controller: _qtyController,
                      decoration: const InputDecoration(
                        labelText: 'Qty Beli',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        final val = double.tryParse(value ?? '');
                        if (val == null || val <= 0) {
                          return 'Harus > 0';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 1,
                    child: DropdownButtonFormField<String>(
                      value: _satuan,
                      decoration: const InputDecoration(
                        labelText: 'Satuan',
                        border: OutlineInputBorder(),
                      ),
                      items: _satuanOptions.map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (newValue) {
                        setState(() {
                          _satuan = newValue!;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _kategori,
                decoration: const InputDecoration(
                  labelText: 'Kategori Bahan',
                  border: OutlineInputBorder(),
                ),
                items: _kategoriOptions.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _kategori = newValue!;
                  });
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
