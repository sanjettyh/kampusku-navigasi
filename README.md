# KampusKu - Navigasi dan Routing Flutter

Tugas II Pemrograman Mobile II (IF-024)
Universitas Teknologi Bandung, Program Studi Teknik Informatika

**Nama:** Muhammad Ihsanuddin
**NIM:** 24552011330
**Kelas:** TIF RP 24A CID
**Dosen:** Sutani, M.T.

## Deskripsi

Aplikasi KampusKu adalah praktikum navigasi dan routing di Flutter (Kegiatan Praktik 9.3). Pengguna memilih mata kuliah dari Beranda, melihat Detail Mata Kuliah, lalu menambah tugas lewat Form Tugas.

## Fitur Navigasi

- Named routes dengan `onGenerateRoute` (`AppRoutes.generate`)
- Mengirim data lewat `arguments` dan mengembalikannya dengan `Navigator.pop` serta `await`
- Penanganan rute tidak dikenal (halaman 404)
- `PopScope` untuk konfirmasi sebelum keluar dari form yang sudah diisi
- `pushNamedAndRemoveUntil` untuk kembali ke Beranda dari halaman error

## Struktur Kode

```
lib/
  main.dart
  models.dart
  routes.dart
  pages/
    beranda_page.dart
    detail_matkul_page.dart
    form_tugas_page.dart
    not_found_page.dart
```

## Cara Menjalankan

```
flutter pub get
flutter run
```
