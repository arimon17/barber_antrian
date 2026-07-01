import 'package:flutter/material.dart';
import 'tiket_screen.dart';

class AmbilAntrianScreen extends StatefulWidget {
  const AmbilAntrianScreen({super.key});

  @override
  State<AmbilAntrianScreen> createState() => _AmbilAntrianScreenState();
}

class _AmbilAntrianScreenState extends State<AmbilAntrianScreen> {
  String? selectedBarber;
  final TextEditingController _preferensiController = TextEditingController();

  final List<Map<String, String>> barberList = [
    {'nama': 'Dani', 'status': 'Tersedia', 'antrian': '3 orang'},
    {'nama': 'Reza', 'status': 'Sibuk', 'antrian': '5 orang'},
    {'nama': 'Fajar', 'status': 'Tersedia', 'antrian': '2 orang'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5FBFF),
      appBar: AppBar(
        title: const Text(
          'Ambil Antrian',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pilih Barber
            const Text(
              'Pilih Barber',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Pilih barber yang ingin melayanimu',
              style: TextStyle(fontSize: 13, color: Color(0xFF7A8FA6)),
            ),
            const SizedBox(height: 16),

            ...barberList.map((barber) {
              final isSelected = selectedBarber == barber['nama'];
              final isSibuk = barber['status'] == 'Sibuk';
              return GestureDetector(
                onTap: () => setState(() => selectedBarber = barber['nama']),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF4FC3F7).withOpacity(0.1)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF4FC3F7)
                          : Colors.transparent,
                      width: 2,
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
                          color: const Color(0xFF4FC3F7).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.content_cut_rounded,
                          color: Color(0xFF0288D1),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              barber['nama']!,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1A1A2E),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSibuk
                                        ? const Color(0xFFFFEBEE)
                                        : const Color(0xFFE8F5E9),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    barber['status']!,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: isSibuk
                                          ? const Color(0xFFE53935)
                                          : const Color(0xFF43A047),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  barber['antrian']!,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF7A8FA6),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check_circle_rounded,
                          color: Color(0xFF4FC3F7),
                        ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 24),

            // Preferensi Rambut
            const Text(
              'Preferensi Rambut',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Ceritakan gaya rambut yang kamu inginkan',
              style: TextStyle(fontSize: 13, color: Color(0xFF7A8FA6)),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _preferensiController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Contoh: Fade samping, atas rapi, belakang kotak...',
                hintStyle: TextStyle(fontSize: 13, color: Color(0xFF7A8FA6)),
              ),
            ),

            const SizedBox(height: 32),

            // Tombol Konfirmasi
            ElevatedButton(
              onPressed: selectedBarber == null
                  ? null
                  : () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          title: const Text(
                            'Konfirmasi Antrian',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _InfoRow(label: 'Barber', value: selectedBarber!),
                              const SizedBox(height: 8),
                              _InfoRow(
                                label: 'Preferensi',
                                value: _preferensiController.text.isEmpty
                                    ? 'Tidak ada'
                                    : _preferensiController.text,
                              ),
                              const SizedBox(height: 8),
                              const _InfoRow(
                                label: 'Estimasi',
                                value: '±20 menit',
                              ),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text(
                                'Batal',
                                style: TextStyle(color: Color(0xFF7A8FA6)),
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () async {
                                Navigator.pop(context);

                                // Loading dialog
                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (_) => const Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        CircularProgressIndicator(
                                          color: Color(0xFF4FC3F7),
                                        ),
                                        SizedBox(height: 16),
                                        Material(
                                          color: Colors.transparent,
                                          child: Text(
                                            'Mengambil antrian...',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );

                                // Simulasi delay proses
                                await Future.delayed(
                                  const Duration(seconds: 2),
                                );

                                if (context.mounted) {
                                  Navigator.pop(context); // tutup loading

                                  // Snackbar sukses
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: const Row(
                                        children: [
                                          Icon(
                                            Icons.check_circle_rounded,
                                            color: Colors.white,
                                          ),
                                          SizedBox(width: 10),
                                          Text(
                                            'Antrian berhasil diambil!',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      backgroundColor: const Color(0xFF43A047),
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );

                                  // Navigasi ke tiket
                                  await Future.delayed(
                                    const Duration(milliseconds: 500),
                                  );

                                  if (context.mounted) {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => TiketScreen(
                                          barber: selectedBarber!,
                                          preferensi:
                                              _preferensiController.text,
                                        ),
                                      ),
                                    );
                                  }
                                }
                              },
                              child: const Text('Ambil Antrian'),
                            ),
                          ],
                        ),
                      );
                    },
              child: const Text('Konfirmasi Antrian'),
            ),

            const SizedBox(height: 12),

            // Tombol Batal
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Batal',
                  style: TextStyle(color: Color(0xFF7A8FA6)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: const TextStyle(fontSize: 13, color: Color(0xFF7A8FA6)),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A2E),
            ),
          ),
        ),
      ],
    );
  }
}
