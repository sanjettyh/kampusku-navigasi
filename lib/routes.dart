import 'package:flutter/material.dart';

import 'models.dart';
import 'pages/beranda_page.dart';
import 'pages/detail_matkul_page.dart';
import 'pages/form_tugas_page.dart';
import 'pages/not_found_page.dart';

class AppRoutes {
  static const String beranda = '/';
  static const String detail = '/detail';
  static const String formTugas = '/form-tugas';

  /// Dipanggil oleh MaterialApp.onGenerateRoute setiap kali
  /// Navigator.pushNamed dijalankan.
  static Route<dynamic> generate(RouteSettings settings) {
    switch (settings.name) {
      case beranda:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const BerandaPage(),
        );

      case detail:
        final args = settings.arguments;
        if (args is MataKuliah) {
          return MaterialPageRoute(
            settings: settings,
            builder: (_) => DetailMatkulPage(matkul: args),
          );
        }
        return _notFound(settings);

      case formTugas:
        final args = settings.arguments;
        if (args is MataKuliah) {
          return MaterialPageRoute<Tugas>(
            settings: settings,
            builder: (_) => FormTugasPage(matkul: args),
          );
        }
        return _notFound(settings);

      default:
        return _notFound(settings);
    }
  }

  static Route<dynamic> _notFound(RouteSettings settings) {
    return MaterialPageRoute(
      settings: settings,
      builder: (_) => NotFoundPage(namaRute: settings.name ?? '(tanpa nama)'),
    );
  }
}
