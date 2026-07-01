import 'package:flutter/material.dart';
import 'ambil_antrian_screen.dart';
import 'tiket_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final String namaUser = 'Yosua';
  final int totalAntrian = 12;
  final int posisiAntrian = 0; // 0 = belum ambil antrian
  final String statusBarber = 'Buka';
  final String jamOperasional = '09.00 – 21.00';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5FBFF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Halo, $namaUser 👋',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Mau potong rambut hari ini?',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF7A8FA6),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF4FC3F7).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      color: Color(0xFF0288D1),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Status Barber Shop
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4FC3F7), Color(0xFF0288D1)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF4FC3F7).withOpacity(0.4),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF69F0AE),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                statusBarber,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'BarberFlow',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          color: Colors.white70,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          jamOperasional,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _StatItem(
                          label: 'Total Antrian',
                          value: '$totalAntrian orang',
                        ),
                        _StatItem(label: 'Estimasi/orang', value: '±20 menit'),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Status Antrian User
              const Text(
                'Status Antrian Kamu',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              const SizedBox(height: 12),

              posisiAntrian == 0
                  ? _BelumAntrian(
                      onAmbil: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AmbilAntrianScreen(),
                        ),
                      ),
                    )
                  : _SudahAntrian(
                      posisi: posisiAntrian,
                      onLihat: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const TiketScreen()),
                      ),
                    ),

              const SizedBox(height: 24),

              // Info Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE1F5FE),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFF4FC3F7).withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline_rounded,
                      color: Color(0xFF0288D1),
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Harap datang ke barber shop saat notifikasi giliran diterima.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF0288D1),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _BelumAntrian extends StatelessWidget {
  final VoidCallback onAmbil;

  const _BelumAntrian({required this.onAmbil});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(Icons.queue_rounded, size: 48, color: Color(0xFF4FC3F7)),
          const SizedBox(height: 12),
          const Text(
            'Belum ada antrian',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Ambil antrian sekarang dan\npantau giliranmu dari sini',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Color(0xFF7A8FA6)),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: onAmbil,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Ambil Antrian'),
          ),
        ],
      ),
    );
  }
}

class _SudahAntrian extends StatelessWidget {
  final int posisi;
  final VoidCallback onLihat;

  const _SudahAntrian({required this.posisi, required this.onLihat});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF4FC3F7).withOpacity(0.4)),
      ),
      child: Column(
        children: [
          Text(
            '#$posisi',
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0288D1),
            ),
          ),
          const Text(
            'Nomor antrianmu',
            style: TextStyle(fontSize: 13, color: Color(0xFF7A8FA6)),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onLihat, child: const Text('Lihat Tiket')),
        ],
      ),
    );
  }
}
