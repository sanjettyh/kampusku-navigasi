import 'package:flutter/material.dart';

import '../models.dart';

class FormTugasPage extends StatefulWidget {
  final MataKuliah matkul;

  const FormTugasPage({super.key, required this.matkul});

  @override
  State<FormTugasPage> createState() => _FormTugasPageState();
}

class _FormTugasPageState extends State<FormTugasPage> {
  final _formKey = GlobalKey<FormState>();
  final _judulCtrl = TextEditingController();
  final _deskripsiCtrl = TextEditingController();

  // True bila pengguna sudah mengetik sesuatu.
  bool get _sudahDiisi =>
      _judulCtrl.text.trim().isNotEmpty ||
      _deskripsiCtrl.text.trim().isNotEmpty;

  @override
  void dispose() {
    _judulCtrl.dispose();
    _deskripsiCtrl.dispose();
    super.dispose();
  }

  Future<bool> _konfirmasiKeluar() async {
    final keluar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.warning_amber_rounded,
            size: 40, color: Colors.orange),
        title: const Text('Buang perubahan?'),
        content: const Text(
          'Data yang sudah diketik akan hilang jika kamu keluar dari halaman ini.',
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Lanjut mengisi'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Buang'),
          ),
        ],
      ),
    );
    return keluar ?? false;
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    final tugas = Tugas(
      judul: _judulCtrl.text.trim(),
      deskripsi: _deskripsiCtrl.text.trim(),
    );
    // Mengembalikan data ke halaman sebelumnya.
    Navigator.pop(context, tugas);
  }

  @override
  Widget build(BuildContext context) {
    final mk = widget.matkul;

    return PopScope(
      // Bila sudah ada isian, pop otomatis diblokir.
      canPop: !_sudahDiisi,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final keluar = await _konfirmasiKeluar();
        if (keluar && context.mounted) {
          Navigator.pop(context); // pop langsung, tidak lewat PopScope
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tugas Baru',
              style: TextStyle(fontWeight: FontWeight.w700)),
          backgroundColor: mk.warna,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Kartu mata kuliah
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [mk.warna, gelapkan(mk.warna, 0.3)],
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      Icon(mk.ikon, color: Colors.white, size: 28),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Mata kuliah',
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 12)),
                            Text(mk.nama,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                )),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Judul tugas',
                    style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _judulCtrl,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    hintText: 'Contoh: Review navigasi Flutter',
                    prefixIcon: Icon(Icons.edit_note_rounded),
                  ),
                  onChanged: (_) => setState(() {}),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Judul tidak boleh kosong'
                      : null,
                ),
                const SizedBox(height: 18),
                const Text('Deskripsi',
                    style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _deskripsiCtrl,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: 'Tulis detail tugas (opsional)',
                    alignLabelWithHint: true,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: mk.warna,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: _simpan,
                    icon: const Icon(Icons.check_rounded),
                    label: const Text('Simpan Tugas',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
