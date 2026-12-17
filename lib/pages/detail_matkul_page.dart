import 'package:flutter/material.dart';

import '../models.dart';
import '../routes.dart';

class DetailMatkulPage extends StatefulWidget {
  final MataKuliah matkul;

  const DetailMatkulPage({super.key, required this.matkul});

  @override
  State<DetailMatkulPage> createState() => _DetailMatkulPageState();
}

class _DetailMatkulPageState extends State<DetailMatkulPage> {
  List<Tugas> get _tugas =>
      tugasStore.putIfAbsent(widget.matkul.kode, () => []);

  Future<void> _tambahTugas() async {
    // Menunggu (await) hasil yang dikirim balik oleh Navigator.pop
    // dari FormTugasPage.
    final hasil = await Navigator.pushNamed<Tugas>(
      context,
      AppRoutes.formTugas,
      arguments: widget.matkul,
    );

    // Cek mounted karena ada jeda async sebelum memakai context lagi.
    if (!mounted) return;

    if (hasil != null) {
      setState(() => _tugas.add(hasil));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: widget.matkul.warna,
          content: Text('Tugas "${hasil.judul}" ditambahkan'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final mk = widget.matkul;

    return Scaffold(
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
                8, MediaQuery.of(context).padding.top + 4, 20, 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [mk.warna, gelapkan(mk.warna, 0.3)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius:
                  const BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_rounded,
                      color: Colors.white),
                  onPressed: () => Navigator.maybePop(context),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Hero(
                        tag: 'ikon-${mk.kode}',
                        child: Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child:
                              Icon(mk.ikon, color: Colors.white, size: 34),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        mk.nama,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _InfoChip(Icons.tag_rounded, mk.kode),
                          _InfoChip(Icons.person_rounded, mk.dosen),
                          _InfoChip(
                              Icons.workspace_premium_rounded, '${mk.sks} SKS'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Daftar tugas
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
            child: Row(
              children: [
                const Text(
                  'Daftar Tugas',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: mk.warna.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${_tugas.length}',
                    style: TextStyle(
                        color: mk.warna, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _tugas.isEmpty
                ? _KosongState(warna: mk.warna)
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
                    itemCount: _tugas.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) => Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 12,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: mk.warna.withValues(alpha: 0.12),
                            child: Text(
                              '${i + 1}',
                              style: TextStyle(
                                color: mk.warna,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _tugas[i].judul,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                if (_tugas[i].deskripsi.isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    _tugas[i].deskripsi,
                                    style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 13),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: mk.warna,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        onPressed: _tambahTugas,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Tambah Tugas'),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData ikon;
  final String teks;

  const _InfoChip(this.ikon, this.teks);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 14, color: Colors.white),
          const SizedBox(width: 6),
          Text(teks,
              style: const TextStyle(color: Colors.white, fontSize: 12.5)),
        ],
      ),
    );
  }
}

class _KosongState extends StatelessWidget {
  final Color warna;

  const _KosongState({required this.warna});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: warna.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.assignment_outlined, size: 44, color: warna),
          ),
          const SizedBox(height: 14),
          const Text('Belum ada tugas',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text('Tekan "Tambah Tugas" untuk membuat yang pertama.',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
        ],
      ),
    );
  }
}
