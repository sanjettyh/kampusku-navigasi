import 'package:flutter/material.dart';

class MataKuliah {
  final String kode;
  final String nama;
  final String dosen;
  final int sks;
  final Color warna;
  final IconData ikon;

  const MataKuliah({
    required this.kode,
    required this.nama,
    required this.dosen,
    required this.sks,
    required this.warna,
    required this.ikon,
  });
}

class Tugas {
  final String judul;
  final String deskripsi;

  const Tugas({required this.judul, required this.deskripsi});
}

const List<MataKuliah> daftarMatkul = [
  MataKuliah(
    kode: 'IF-024',
    nama: 'Pemrograman Mobile II',
    dosen: 'Sutani, M.T.',
    sks: 3,
    warna: Color(0xFF4F46E5),
    ikon: Icons.phone_android_rounded,
  ),
  MataKuliah(
    kode: 'IF-031',
    nama: 'Intelegensi Buatan',
    dosen: 'Muhammad Ikhwan Fathulloh',
    sks: 3,
    warna: Color(0xFF0D9488),
    ikon: Icons.psychology_rounded,
  ),
  MataKuliah(
    kode: 'IF-027',
    nama: 'Sistem Informasi Enterprise',
    dosen: 'Dede Sulaeman',
    sks: 3,
    warna: Color(0xFFEA580C),
    ikon: Icons.business_center_rounded,
  ),
  MataKuliah(
    kode: 'IF-022',
    nama: 'Mikroprosesor',
    dosen: 'Ari',
    sks: 3,
    warna: Color(0xFFDB2777),
    ikon: Icons.memory_rounded,
  ),
];

/// Penyimpanan sementara (in-memory): kode matkul -> daftar tugas.
final Map<String, List<Tugas>> tugasStore = {};

int get totalTugas =>
    tugasStore.values.fold<int>(0, (jumlah, daftar) => jumlah + daftar.length);

/// Warna gelap dari warna dasar, untuk gradasi.
Color gelapkan(Color c, [double jumlah = 0.25]) =>
    Color.lerp(c, Colors.black, jumlah)!;
