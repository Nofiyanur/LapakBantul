import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  final List<Map<String, dynamic>> _infoList = const [
    {
      'kategori': 'PBB',
      'judul': 'Apa itu PBB?',
      'isi': 'Pajak Bumi dan Bangunan (PBB) adalah pajak yang dikenakan atas kepemilikan atau pemanfaatan bumi dan/atau bangunan. PBB diatur dalam UU No. 28 Tahun 2009.',
      'icon': Icons.home_work_outlined,
    },
    {
      'kategori': 'PBB',
      'judul': 'Cara Menghitung PBB',
      'isi': 'PBB = Tarif (0,1% atau 0,2%) x NJKP. NJKP = 20% atau 40% x (NJOP - NJOPTKP). NJOPTKP di Kab. Bantul sebesar Rp 10.000.000.',
      'icon': Icons.calculate_outlined,
    },
    {
      'kategori': 'BPHTB',
      'judul': 'Apa itu BPHTB?',
      'isi': 'Bea Perolehan Hak atas Tanah dan Bangunan (BPHTB) adalah pajak yang dikenakan atas perolehan hak atas tanah dan/atau bangunan.',
      'icon': Icons.real_estate_agent_outlined,
    },
    {
      'kategori': 'BPHTB',
      'judul': 'Cara Menghitung BPHTB',
      'isi': 'BPHTB = 5% x (NPOP - NPOPTKP). NPOPTKP di Kab. Bantul sebesar Rp 60.000.000 untuk umum dan Rp 300.000.000 untuk waris/hibah.',
      'icon': Icons.calculate_outlined,
    },
    {
      'kategori': 'Layanan',
      'judul': 'Jam Pelayanan',
      'isi': 'Senin – Kamis: 08.00 – 15.00 WIB\nJumat: 08.00 – 11.30 WIB\nSabtu – Minggu: Tutup\n\nAlamat: Jl. Robert Wolter Monginsidi No.1, Bantul.',
      'icon': Icons.access_time_outlined,
    },
    {
      'kategori': 'Layanan',
      'judul': 'Kontak BAPENDA Bantul',
      'isi': 'Telepon: (0274) 367509\nEmail: bapenda@bantulkab.go.id\nWebsite: bapenda.bantulkab.go.id',
      'icon': Icons.contact_phone_outlined,
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Kelompokkan per kategori
    final Map<String, List<Map<String, dynamic>>> grouped = {};
    for (final item in _infoList) {
      grouped.putIfAbsent(item['kategori'], () => []).add(item);
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Informasi Pajak'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: grouped.entries.map((entry) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Kategori header
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(entry.key,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
              ),
              // Cards
              ...entry.value.map((item) => _InfoCard(item: item)),
              const SizedBox(height: 16),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _InfoCard extends StatefulWidget {
  final Map<String, dynamic> item;
  const _InfoCard({required this.item});

  @override
  State<_InfoCard> createState() => _InfoCardState();
}

class _InfoCardState extends State<_InfoCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
              color: _expanded ? AppColors.primary : AppColors.divider,
              width: _expanded ? 1.5 : 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(widget.item['icon'] as IconData,
                  size: 18, color: AppColors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(widget.item['judul'],
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                        fontSize: 13)),
              ),
              Icon(_expanded ? Icons.expand_less : Icons.expand_more,
                  color: AppColors.textSecondary, size: 18),
            ]),
            if (_expanded) ...[
              const SizedBox(height: 10),
              const Divider(height: 0, color: AppColors.divider),
              const SizedBox(height: 10),
              Text(widget.item['isi'],
                  style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      height: 1.6)),
            ],
          ],
        ),
      ),
    );
  }
}