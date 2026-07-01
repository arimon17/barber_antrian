import 'dart:async';
import 'package:flutter/material.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';
import '../login_screen.dart';

class TiketScreen extends StatefulWidget {
  final String barber;
  final String preferensi;

  const TiketScreen({super.key, this.barber = 'Dani', this.preferensi = '-'});

  @override
  State<TiketScreen> createState() => _TiketScreenState();
}

class _TiketScreenState extends State<TiketScreen> {
  late int _posisi;
  late int _estimasiMenit;
  late int _nomorAntrian;
  Timer? _timer;
  bool _dipanggil = false;

  @override
  void initState() {
    super.initState();
    _nomorAntrian = 13;
    _posisi = 4;
    _estimasiMenit = _posisi * 20;
    _mulaiTimer();
  }

  void _mulaiTimer() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_posisi > 0) {
        setState(() {
          _posisi--;
          _estimasiMenit = _posisi * 20;
          if (_posisi == 0) {
            _dipanggil = true;
            _timer?.cancel();
          }
        });

        if (_posisi == 1) {
          _showNotifikasi(
            'Hampir giliran kamu! Segera menuju barber shop.',
            isGiliran: false,
          );
        }
        if (_posisi == 0) {
          _showNotifikasi(
            'Giliran kamu sekarang! Silakan masuk.',
            isGiliran: true,
          );
        }
      }
    });
  }

  void _showNotifikasi(String pesan, {required bool isGiliran}) {
    if (!mounted) return;
    showTopSnackBar(
      Overlay.of(context),
      isGiliran
          ? CustomSnackBar.success(
              message: pesan,
              backgroundColor: const Color(0xFF43A047),
              textStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            )
          : CustomSnackBar.info(
              message: pesan,
              backgroundColor: const Color(0xFF0288D1),
              textStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
      displayDuration: const Duration(seconds: 3),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5FBFF),
      appBar: AppBar(
        title: const Text(
          'Tiket Antrian',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 8),

            // Tiket Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF4FC3F7).withOpacity(0.15),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Status badge
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _dipanggil
                          ? const Color(0xFF43A047).withOpacity(0.15)
                          : const Color(0xFFE1F5FE),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _dipanggil
                                ? const Color(0xFF43A047)
                                : const Color(0xFF4FC3F7),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _dipanggil ? 'Giliran Kamu!' : 'Antrian Aktif',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: _dipanggil
                                ? const Color(0xFF43A047)
                                : const Color(0xFF0288D1),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Nomor antrian
                  Text(
                    '#$_nomorAntrian',
                    style: const TextStyle(
                      fontSize: 72,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF0288D1),
                      height: 1,
                    ),
                  ),
                  const Text(
                    'Nomor Antrianmu',
                    style: TextStyle(fontSize: 14, color: Color(0xFF7A8FA6)),
                  ),

                  const SizedBox(height: 24),
                  const Divider(color: Color(0xFFE1F5FE)),
                  const SizedBox(height: 20),

                  // Info rows
                  _TiketRow(
                    icon: Icons.people_rounded,
                    label: 'Posisi Antrian',
                    value: _dipanggil
                        ? 'Giliran kamu sekarang!'
                        : '$_posisi orang di depanmu',
                    valueColor: _dipanggil
                        ? const Color(0xFF43A047)
                        : const Color(0xFF1A1A2E),
                  ),
                  const SizedBox(height: 14),
                  _TiketRow(
                    icon: Icons.access_time_rounded,
                    label: 'Estimasi Tunggu',
                    value: _dipanggil
                        ? 'Segera masuk!'
                        : '±$_estimasiMenit menit',
                    valueColor: _dipanggil
                        ? const Color(0xFF43A047)
                        : const Color(0xFF1A1A2E),
                  ),
                  const SizedBox(height: 14),
                  _TiketRow(
                    icon: Icons.content_cut_rounded,
                    label: 'Barber',
                    value: widget.barber,
                  ),
                  const SizedBox(height: 14),
                  _TiketRow(
                    icon: Icons.style_rounded,
                    label: 'Preferensi',
                    value: widget.preferensi.isEmpty ? '-' : widget.preferensi,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Info banner
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _dipanggil
                    ? const Color(0xFF43A047).withOpacity(0.1)
                    : const Color(0xFFE1F5FE),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(
                    _dipanggil
                        ? Icons.check_circle_rounded
                        : Icons.notifications_active_rounded,
                    color: _dipanggil
                        ? const Color(0xFF43A047)
                        : const Color(0xFF0288D1),
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _dipanggil
                          ? 'Silakan masuk ke barber shop sekarang!'
                          : 'Kamu akan mendapat notifikasi saat giliran hampir tiba.',
                      style: TextStyle(
                        fontSize: 13,
                        color: _dipanggil
                            ? const Color(0xFF43A047)
                            : const Color(0xFF0288D1),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Tombol
            if (!_dipanggil)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      title: const Text('Batalkan Antrian?'),
                      content: const Text(
                        'Nomor antrianmu akan hilang dan kamu harus mengambil antrian baru.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Tidak'),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE53935),
                          ),
                          onPressed: () {
                            _timer?.cancel();
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const LoginScreen(),
                              ),
                              (route) => false,
                            );
                          },
                          child: const Text('Ya, Batalkan'),
                        ),
                      ],
                    ),
                  ),
                  icon: const Icon(
                    Icons.cancel_outlined,
                    color: Color(0xFFE53935),
                  ),
                  label: const Text(
                    'Batalkan Antrian',
                    style: TextStyle(color: Color(0xFFE53935)),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFE53935)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

            if (_dipanggil)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF43A047),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: const Icon(Icons.check_rounded),
                  label: const Text(
                    'Selesai',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TiketRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _TiketRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF4FC3F7), size: 20),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(fontSize: 13, color: Color(0xFF7A8FA6)),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: valueColor ?? const Color(0xFF1A1A2E),
          ),
        ),
      ],
    );
  }
}
