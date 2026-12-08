import 'package:flutter/material.dart';

// Data diri
const String nama = 'ST ARPA';
const String nim = 'D0426001';
const String prodi = 'SISTEM INFORMASI';

// Warna aplikasi
const Color warnaUtama = Color(0xFFFF9F0A);
const Color warnaLatar = Color(0xFF171923);
const Color warnaTeks = Color(0xFFF5F5F7);
const Color warnaTeksRedup = Color(0xFF9295A3);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator Sederhana',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: warnaUtama),
        scaffoldBackgroundColor: warnaLatar,
        useMaterial3: true,
      ),
      home: const HalamanAwal(),
    );
  }
}

// ---------------- Halaman awal ----------------
class HalamanAwal extends StatelessWidget {
  const HalamanAwal({super.key});

  Widget _barisData(IconData ikon, String label, String isi) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF292D3C),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(ikon, color: warnaUtama, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 12, color: warnaTeksRedup),
                ),
                const SizedBox(height: 2),
                Text(
                  isi,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: warnaTeks,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF292D48),
                    Color(0xFF45416B),
                    Color(0xFF292D3C),
                  ],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    const SizedBox(height: 32),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(25),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.calculate_rounded,
                        size: 56,
                        color: warnaUtama,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Selamat Datang di',
                      style: TextStyle(fontSize: 16, color: Colors.white70),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'my calculator',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF222633),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(30),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _barisData(Icons.badge_rounded, 'NIM', nim),
                        const Divider(height: 1, color: Colors.white12),
                        _barisData(Icons.person_rounded, 'Nama', nama),
                        const Divider(height: 1, color: Colors.white12),
                        _barisData(
                          Icons.school_rounded,
                          'Program Studi',
                          prodi,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: warnaUtama,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Kalkulator(),
                          ),
                        );
                      },
                      child: const Text(
                        'Mulai Menghitung',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Selamat berhitung!',
                    style: TextStyle(fontSize: 15, color: warnaTeksRedup),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- Halaman kalkulator ----------------
class Kalkulator extends StatefulWidget {
  const Kalkulator({super.key});

  @override
  State<Kalkulator> createState() => _KalkulatorState();
}

class _KalkulatorState extends State<Kalkulator> {
  String _tampilan = '0';
  String _riwayat = '';
  double? _angka1;
  String? _operator;
  bool _mulaiBaru = false;

  static const int _maksDigit = 12;

  final List<List<String>> _tombol = [
    ['C', '⌫', '%', '÷'],
    ['7', '8', '9', '×'],
    ['4', '5', '6', '-'],
    ['1', '2', '3', '+'],
    ['0', '.', '='],
  ];

  String _format(double nilai) {
    if (nilai.abs() >= 1e15) return nilai.toStringAsExponential(6);
    final bulat = double.parse(nilai.toStringAsFixed(10));
    if (bulat == 0) return '0';
    if (bulat == bulat.truncateToDouble()) {
      return bulat.toInt().toString();
    }
    return bulat.toStringAsFixed(10).replaceAll(RegExp(r'0+$'), '');
  }

  double? _hitung(double a, double b, String op) {
    double hasil;
    if (op == '+') {
      hasil = a + b;
    } else if (op == '-') {
      hasil = a - b;
    } else if (op == '×') {
      hasil = a * b;
    } else {
      if (b == 0) return null;
      hasil = a / b;
    }
    if (hasil.isNaN || hasil.isInfinite) return null;
    return hasil;
  }

  int _jumlahDigit() {
    return _tampilan.replaceAll(RegExp(r'[^0-9]'), '').length;
  }

  void _hapusSemua() {
    _tampilan = '0';
    _riwayat = '';
    _angka1 = null;
    _operator = null;
    _mulaiBaru = false;
  }

  void _tampilkanError() {
    _hapusSemua();
    _tampilan = 'Error';
    _mulaiBaru = true;
  }

  void _inputAngka(String angka) {
    if (_mulaiBaru) {
      if (_operator == null) _riwayat = '';
      _tampilan = angka;
      _mulaiBaru = false;
      return;
    }
    if (_jumlahDigit() >= _maksDigit) return;
    if (_tampilan == '0') {
      _tampilan = angka;
    } else {
      _tampilan += angka;
    }
  }

  void _inputTitik() {
    if (_mulaiBaru) {
      if (_operator == null) _riwayat = '';
      _tampilan = '0.';
      _mulaiBaru = false;
      return;
    }
    if (_tampilan.contains('.')) return;
    if (_jumlahDigit() >= _maksDigit) return;
    _tampilan += '.';
  }

  void _hapusSatu() {
    if (_mulaiBaru) return;
    String teks = _tampilan.substring(0, _tampilan.length - 1);
    if (teks.isEmpty || teks == '-') teks = '0';
    _tampilan = teks;
  }

  void _persen() {
    final nilai = double.tryParse(_tampilan) ?? 0;
    _tampilan = _format(nilai / 100);
    _mulaiBaru = true;
  }

  void _pilihOperator(String op) {
    if (_operator != null && _mulaiBaru && _angka1 != null) {
      _operator = op;
      _riwayat = '${_format(_angka1!)} $op';
      return;
    }

    double sekarang = double.tryParse(_tampilan) ?? 0;

    if (_operator != null && _angka1 != null) {
      final hasil = _hitung(_angka1!, sekarang, _operator!);
      if (hasil == null) {
        _tampilkanError();
        return;
      }
      sekarang = hasil;
      _tampilan = _format(hasil);
    }

    _angka1 = sekarang;
    _operator = op;
    _mulaiBaru = true;
    _riwayat = '${_format(sekarang)} $op';
  }

  void _samaDengan() {
    if (_operator == null || _angka1 == null) return;
    final angka2 = double.tryParse(_tampilan) ?? 0;
    final hasil = _hitung(_angka1!, angka2, _operator!);
    if (hasil == null) {
      _tampilkanError();
      return;
    }
    _riwayat = '${_format(_angka1!)} $_operator ${_format(angka2)} =';
    _tampilan = _format(hasil);
    _angka1 = null;
    _operator = null;
    _mulaiBaru = true;
  }

  void _tekan(String t) {
    setState(() {
      final isAngka = RegExp(r'^[0-9]$').hasMatch(t);

      if (_tampilan == 'Error') {
        if (t == 'C' || isAngka) {
          _hapusSemua();
        } else {
          return;
        }
      }

      if (isAngka) {
        _inputAngka(t);
      } else if (t == '.') {
        _inputTitik();
      } else if (t == 'C') {
        _hapusSemua();
      } else if (t == '⌫') {
        _hapusSatu();
      } else if (t == '%') {
        _persen();
      } else if (t == '=') {
        _samaDengan();
      } else {
        _pilihOperator(t);
      }
    });
  }

  // ---------- Tampilan tombol ----------
  Widget _buatTombol(String t) {
    final isOperator = '÷×-+'.contains(t);
    final isFungsi = t == 'C' || t == '⌫' || t == '%';

    Color latar = const Color(0xFF343640);
    Color teks = Colors.white;

    if (t == '=') {
      latar = warnaUtama;
      teks = Colors.black;
    } else if (isOperator) {
      latar = const Color(0xFFFF9F0A);
      teks = Colors.black;
    } else if (isFungsi) {
      latar = const Color(0xFF9B9CA5);
      teks = const Color(0xFF20212A);
    }

    return Expanded(
      flex: t == '0' ? 2 : 1,
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Container(
          decoration: BoxDecoration(
            shape: t == '0' ? BoxShape.rectangle : BoxShape.circle,
            borderRadius: t == '0' ? BorderRadius.circular(40) : null,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(20),
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: latar,
              foregroundColor: teks,
              elevation: 0,
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40),
              ),
            ),
            onPressed: () => _tekan(t),
            child: Text(
              t,
              style: TextStyle(
                fontSize: t == '=' ? 30 : 25,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: warnaLatar,
      appBar: AppBar(
        title: const Text(
          'Kalkulator',
          style: TextStyle(fontWeight: FontWeight.w600, color: warnaTeks),
        ),
        centerTitle: true,
        backgroundColor: warnaLatar,
        foregroundColor: warnaTeks,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Layar kalkulator
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                padding: const EdgeInsets.all(24),
                alignment: Alignment.bottomRight,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF292D3C), Color(0xFF20232E)],
                  ),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: Colors.white10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(35),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'HASIL PERHITUNGAN',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 2,
                          color: warnaTeksRedup,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      _riwayat,
                      style: const TextStyle(
                        fontSize: 18,
                        color: warnaTeksRedup,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: Text(
                          _tampilan,
                          style: const TextStyle(
                            fontSize: 58,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Tombol-tombol
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(11, 6, 11, 12),
                child: Column(
                  children: _tombol.map((baris) {
                    return Expanded(
                      child: Row(
                        children: baris.map((t) => _buatTombol(t)).toList(),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
