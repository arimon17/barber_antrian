import 'package:flutter/material.dart';
import '../login_screen.dart';

class MonitoringScreen extends StatelessWidget {
  const MonitoringScreen({super.key});

  final List<Map<String, dynamic>> _barberStatus = const [
    {
      'nama': 'Dani',
      'status': 'Sibuk',
      'pelangganAktif': 'Yosua',
      'preferensi': 'Taper fade',
      'antrian': 3,
    },
    {
      'nama': 'Reza',
      'status': 'Sibuk',
      'pelangganAktif': 'Hendra',
      'preferensi': 'Undercut',
      'antrian': 5,
    },
    {
      'nama': 'Fajar',
      'status': 'Tersedia',
      'pelangganAktif': '-',
      'preferensi': '-',
      'antrian': 2,
    },
  ];

  final List<Map<String, dynamic>> _laporanHarian = const [
    {'jam': '09.00–10.00', 'jumlah': 4},
    {'jam': '10.00–11.00', 'jumlah': 7},
    {'jam': '11.00–12.00', 'jumlah': 9},
    {'jam': '12.00–13.00', 'jumlah': 5},
    {'jam': '13.00–14.00', 'jumlah': 3},
    {'jam': '14.00–15.00', 'jumlah': 8},
  ];

  @override
  Widget build(BuildContext context) {
    final totalPelanggan = _laporanHarian.fold(
      0,
      (sum, item) => sum + (item['jumlah'] as int),
    );
    final jamSibuk = _laporanHarian.reduce(
      (a, b) => (a['jumlah'] as int) > (b['jumlah'] as int) ? a : b,
    );
    final totalAntrian = _barberStatus.fold(
      0,
      (sum, b) => sum + (b['antrian'] as int),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF5FBFF),
      appBar: AppBar(
        title: const Text(
          'Monitoring',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Text(
              'Halo, Andi 👋',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const Text(
              'Ringkasan operasional hari ini',
              style: TextStyle(fontSize: 13, color: Color(0xFF7A8FA6)),
            ),

            const SizedBox(height: 24),

            // Stat Cards
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.people_rounded,
                    label: 'Total Pelanggan',
                    value: '$totalPelanggan',
                    color: const Color(0xFF4FC3F7),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.queue_rounded,
                    label: 'Antrian Aktif',
                    value: '$totalAntrian',
                    color: const Color(0xFF0288D1),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.trending_up_rounded,
                    label: 'Jam Tersibuk',
                    value: jamSibuk['jam'],
                    color: const Color(0xFF01579B),
                    isSmallText: true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.payments_rounded,
                    label: 'Pendapatan',
                    value: 'Rp 920rb',
                    color: const Color(0xFF43A047),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Status Barber
            const Text(
              'Status Barber',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 12),

            ..._barberStatus.map((barber) {
              final isSibuk = barber['status'] == 'Sibuk';
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSibuk
                        ? const Color(0xFF4FC3F7).withOpacity(0.3)
                        : const Color(0xFF43A047).withOpacity(0.3),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: isSibuk
                            ? const Color(0xFF4FC3F7).withOpacity(0.12)
                            : const Color(0xFF43A047).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.content_cut_rounded,
                        color: isSibuk
                            ? const Color(0xFF0288D1)
                            : const Color(0xFF43A047),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                barber['nama'],
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1A1A2E),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: isSibuk
                                      ? const Color(0xFFE1F5FE)
                                      : const Color(0xFFE8F5E9),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  barber['status'],
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: isSibuk
                                        ? const Color(0xFF0288D1)
                                        : const Color(0xFF43A047),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          if (isSibuk)
                            Text(
                              '${barber['pelangganAktif']} · ${barber['preferensi']}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF7A8FA6),
                              ),
                            ),
                          Text(
                            '${barber['antrian']} antrian menunggu',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF7A8FA6),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 24),

            // Laporan Harian
            const Text(
              'Trafik Pelanggan Hari Ini',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: _laporanHarian.map((item) {
                  final max = _laporanHarian
                      .map((e) => e['jumlah'] as int)
                      .reduce((a, b) => a > b ? a : b);
                  final ratio = (item['jumlah'] as int) / max;
                  final isJamSibuk = item['jam'] == jamSibuk['jam'];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 88,
                          child: Text(
                            item['jam'],
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF7A8FA6),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Stack(
                            children: [
                              Container(
                                height: 24,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE1F5FE),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              FractionallySizedBox(
                                widthFactor: ratio,
                                child: Container(
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: isJamSibuk
                                        ? const Color(0xFF0288D1)
                                        : const Color(0xFF4FC3F7),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 24,
                          child: Text(
                            '${item['jumlah']}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1A2E),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final bool isSmallText;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    this.isSmallText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: isSmallText ? 13 : 22,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Color(0xFF7A8FA6)),
          ),
        ],
      ),
    );
  }
}
