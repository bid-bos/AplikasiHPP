# Kalkulator HPP

Aplikasi mobile **offline-first** berbasis Flutter untuk membantu pelaku usaha **F&B (Food & Beverage)** menghitung Harga Pokok Penjualan (HPP), mengelola katalog bahan baku, dan mensimulasikan harga jual serta target margin keuntungan.

## Fitur Utama

- **Daftar Menu (`Menu`)**
  - Menampilkan daftar resep menu yang sudah disimpan lengkap dengan ringkasan biaya dan harga jual.
  - Mendukung muat ulang resep ke kalkulator untuk diedit atau disimulasikan ulang, serta hapus menu dengan geser (*swipe*).
- **Kalkulator HPP & Simulasi Reverse-HPP (`Kalkulator`)**
  - Menghitung total HPP dari komposisi bahan, biaya operasional, dan jumlah porsi.
  - Konversi satuan otomatis saat meracik resep (`Gram` ↔ `Kg`, `Ml` ↔ `Liter`, serta `Pcs`).
  - **Simulasi Reverse-HPP**: tentukan **Target Harga Jual/Porsi** dan **Target Margin (%)**, lalu aplikasi akan menghitung penyesuaian takaran pada bahan yang tidak dikunci (*unlocked*) agar target margin tercapai.
- **Katalog Bahan (`Katalog`)**
  - Kelola daftar bahan baku (nama, harga beli, kuantitas beli, satuan, dan kategori seperti *Bahan Utama*, *Bumbu*, *Kemasan*, dan *Lainnya*).
  - Dilengkapi pencarian bahan, filter kategori, dan tombol data dummy untuk pengujian cepat.
- **Offline-First**
  - Seluruh data katalog bahan dan resep tersimpan secara lokal di perangkat menggunakan **Isar Database**, sehingga tetap bisa digunakan tanpa koneksi internet.

## Teknologi yang Digunakan

- **Framework**: Flutter (Dart SDK `>=3.3.0 <4.0.0`)
- **State Management**: `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator`
- **Local Database**: `isar`, `isar_flutter_libs`, `isar_generator`, `path_provider`
- **Formatting**: `intl`
- **Icons & Splash Screen**: `flutter_launcher_icons`, `flutter_native_splash`

## Struktur Proyek

```text
lib/
├── main.dart
├── core/
│   ├── config/          # Konfigurasi batas gratis/premium (AppConfig)
│   ├── database/        # Inisialisasi Isar Database (IsarConfig)
│   ├── theme/           # Tema aplikasi (AppTheme)
│   ├── utils/           # Formatter mata uang (Rupiah)
│   └── widgets/         # Komponen UI bersama (mis. PremiumDialog)
└── features/
    ├── calculator/      # Halaman & state kalkulator komposisi bahan
    ├── catalog/         # Halaman, form, domain, & provider katalog bahan
    └── recipe/          # Daftar menu, model Resep, & simulasi Reverse-HPP
```

## Cara Menjalankan Proyek

1. **Clone repositori ini**
   ```bash
   git clone https://github.com/bid-bos/AplikasiHPP.git
   cd AplikasiHPP
   ```

2. **Install dependensi**
   ```bash
   flutter pub get
   ```

3. **Generate file kode (Riverpod & Isar)**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Jalankan aplikasi**
   ```bash
   flutter run
   ```

## Konfigurasi Batas Gratis / Premium

Pengaturan batas jumlah bahan dan resep untuk mode gratis dapat dilihat dan disesuaikan pada [`lib/core/config/app_config.dart`](lib/core/config/app_config.dart):
- `isPremium`: `false` secara default
- `maxBahanGratis`: `10`
- `maxResepGratis`: `3`
