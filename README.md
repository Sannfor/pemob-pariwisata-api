# Wisata Nusantara — REST API Online dan Pagination

Aplikasi Flutter untuk tugas **Membuat Tampilan Aplikasi Wisata** pada materi REST API online Pemrograman Mobile.

## Fitur

- Halaman daftar wisata menampilkan foto, nama, lokasi, kategori, rating, dan harga tiket.
- Halaman detail memuat ulang data berdasarkan `id` dan menampilkan foto, nama, lokasi, rating, deskripsi, jam buka, dan harga tiket.
- Data online dengan pagination `page` dan `limit` (5 destinasi per halaman).
- `ScrollController` memanggil `loadMore()` saat pengguna mendekati bagian bawah, ditambah tombol **Muat lagi**.
- Pull-to-refresh, indikator loading, pesan error, tombol coba lagi, dan status semua data sudah dimuat.
- Gambar memiliki fallback aset lokal bila gagal dimuat.

## Konfigurasi endpoint (rahasia)

Alamat API **tidak disimpan di repositori**. Aplikasi membaca `WISATA_API_BASE_URL` saat build. Tanpa konfigurasi, nilai bawaan hanya `https://example.invalid/...` sehingga tidak ada data asli yang terekspos.

```powershell
Copy-Item config\api.example.json config\api.local.json
# edit config\api.local.json dengan alamat API Anda, lalu:
flutter pub get
flutter run --dart-define-from-file=config\api.local.json
```

`config/api.local.json` diabaikan oleh Git. Jangan menaruh endpoint asli pada kode, dokumentasi, tangkapan layar, atau riwayat commit. Untuk CI gunakan `--dart-define=WISATA_API_BASE_URL=...` dari secret.

Format resource: `id`, `nama`, `lokasi`, `kategori`, `rating`, `deskripsi`, `gambar`, `jamBuka`, dan `hargaTiket`.

## Struktur

```text
lib/
├── main.dart
├── models/wisata.dart
├── pages/home_page.dart
├── pages/detail_page.dart
├── services/wisata_api.dart
├── utils/format.dart
└── widgets/
```

## Pemeriksaan

```bash
flutter analyze
flutter test
```
