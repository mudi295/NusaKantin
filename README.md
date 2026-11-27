# NusaKantin — Aplikasi Kantin Kampus Responsif

Aplikasi Flutter sederhana untuk menjelajahi menu kantin, melihat detail, menambahkan item ke pesanan, mengatur jumlah, dan menghitung total harga.

## Fitur
- Dua halaman: **Menu** dan **Pesanan**.
- Navigasi adaptif: `NavigationBar` untuk layar compact dan `NavigationRail` untuk medium/expanded.
- Breakpoint: compact `< 600`, medium `600–839`, expanded `>= 840` logical pixels.
- HP: daftar menu memakai `ListView.builder`.
- Tablet lebar: grid menggunakan `SliverGridDelegateWithMaxCrossAxisExtent` dan panel detail di samping.
- Panel detail menggunakan `LayoutBuilder`; kategori memakai `Wrap`; konten dilindungi `SafeArea`.
- Keranjang/pesanan interaktif dengan kalkulasi total.
- Widget test untuk ukuran HP, tablet, dan landscape.

## Struktur
```text
lib/
├── main.dart
├── domain/models/menu_item.dart
├── data/repositories/menu_repository.dart
└── ui/
    ├── core/window_size.dart
    ├── menu/
    │   ├── menu_view_model.dart
    │   ├── menu_screen.dart
    │   └── widgets/
    │       ├── menu_list.dart
    │       ├── menu_grid.dart
    │       └── menu_detail.dart
    └── pesanan/pesanan_screen.dart
test/widget/responsive_layout_test.dart
```

## Menjalankan project
Pastikan Flutter SDK sudah terpasang, lalu jalankan dari folder project:

```bash
flutter pub get
flutter run
```

## Menjalankan pengujian
```bash
flutter test
flutter analyze
```

## Pengujian responsif manual
1. Jalankan pada HP portrait (contoh 390 × 844).
2. Putar HP ke landscape (contoh 844 × 390).
3. Jalankan pada tablet (contoh 1024 × 768).
4. Uji pembesaran teks sistem hingga 200%.
5. Pastikan tidak ada overflow dan navigasi berubah sesuai breakpoint.

## Screenshot untuk laporan
Simpan screenshot hasil running aplikasi (bukan mockup) ke folder `screenshots/`, lalu tambahkan gambar ke bagian ini. Contoh nama file:
- `screenshots/menu-hp.png`
- `screenshots/pesanan-hp.png`
- `screenshots/menu-tablet.png`
- `screenshots/pesanan-tablet.png`

Screenshot harus diambil dari emulator/HP setelah project dijalankan. Project ini tidak menyertakan screenshot emulator palsu.

## Catatan pengumpulan
Repository GitHub perlu dibuat dan di-push dari akun mahasiswa. Setelah dibuat, cantumkan URL repository pada halaman pengumpulan tugas. File ZIP ini berisi source project, bukan repository GitHub yang sudah dipublikasikan.
