import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class RekapScreen extends StatefulWidget {
  const RekapScreen({super.key});

  @override
  State<RekapScreen> createState() => _RekapScreenState();
}

class _RekapScreenState extends State<RekapScreen> {
  int _selectedYear = 2024;
  final List<int> _years = [2024, 2023, 2022, 2021];

  final Map<int, List<Map<String, dynamic>>> _dummyData = {
    2024: [
      {'bulan': 'Januari', 'pbb': 125000000, 'bphtb': 87000000, 'total': 212000000},
      {'bulan': 'Februari', 'pbb': 98000000, 'bphtb': 112000000, 'total': 210000000},
      {'bulan': 'Maret', 'pbb': 143000000, 'bphtb': 95000000, 'total': 238000000},
    ],
    2023: [
      {'bulan': 'Januari', 'pbb': 110000000, 'bphtb': 75000000, 'total': 185000000},
      {'bulan': 'Februari', 'pbb': 89000000, 'bphtb': 102000000, 'total': 191000000},
      {'bulan': 'Maret', 'pbb': 130000000, 'bphtb': 88000000, 'total': 218000000},
    ],
    2022: [
      {'bulan': 'Januari', 'pbb': 95000000, 'bphtb': 63000000, 'total': 158000000},
      {'bulan': 'Februari', 'pbb': 78000000, 'bphtb': 91000000, 'total': 169000000},
    ],
    2021: [
      {'bulan': 'Januari', 'pbb': 80000000, 'bphtb': 55000000, 'total': 135000000},
    ],
  };

  String _formatRp(int v) {
    if (v >= 1000000) return '${(v / 1000000).toStringAsFixed(1)} Jt';
    return v.toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.');
  }

  int get _totalPbb => (_dummyData[_selectedYear] ?? [])
      .fold(0, (s, e) => s + (e['pbb'] as int));
  int get _totalBphtb => (_dummyData[_selectedYear] ?? [])
      .fold(0, (s, e) => s + (e['bphtb'] as int));
  int get _totalAll => _totalPbb + _totalBphtb;

  @override
  Widget build(BuildContext context) {
    final data = _dummyData[_selectedYear] ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Rekap Pajak'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Pilih Tahun ──
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _years.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final selected = _years[i] == _selectedYear;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedYear = _years[i]),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                            color: selected ? AppColors.primary : AppColors.divider),
                      ),
                      child: Text(
                        '${_years[i]}',
                        style: TextStyle(
                          color: selected ? Colors.white : AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // ── Summary Cards ──
            Row(children: [
              Expanded(child: _SummaryCard(label: 'Total PBB', value: 'Rp ${_formatRp(_totalPbb)}', color: AppColors.primary)),
              const SizedBox(width: 12),
              Expanded(child: _SummaryCard(label: 'Total BPHTB', value: 'Rp ${_formatRp(_totalBphtb)}', color: const Color(0xFF1565C0))),
            ]),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.serviceCardBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total Keseluruhan',
                      style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                  Text('Rp ${_formatRp(_totalAll)}',
                      style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.primary, fontSize: 15)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Text('Detail Per Bulan',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 12),

            // ── Tabel ──
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.divider),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  // Header tabel
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(9), topRight: Radius.circular(9)),
                    ),
                    child: const Row(children: [
                      Expanded(child: Text('Bulan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12))),
                      SizedBox(width: 8),
                      SizedBox(width: 80, child: Text('PBB', textAlign: TextAlign.right, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12))),
                      SizedBox(width: 8),
                      SizedBox(width: 80, child: Text('BPHTB', textAlign: TextAlign.right, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12))),
                    ]),
                  ),
                  // Rows
                  ...data.asMap().entries.map((entry) {
                    final isLast = entry.key == data.length - 1;
                    final d = entry.value;
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: entry.key.isEven ? Colors.white : AppColors.serviceCardBg,
                        borderRadius: isLast
                            ? const BorderRadius.only(
                                bottomLeft: Radius.circular(9),
                                bottomRight: Radius.circular(9))
                            : null,
                      ),
                      child: Row(children: [
                        Expanded(child: Text(d['bulan'], style: const TextStyle(color: AppColors.textPrimary, fontSize: 13))),
                        const SizedBox(width: 8),
                        SizedBox(width: 80, child: Text(_formatRp(d['pbb']),
                            textAlign: TextAlign.right,
                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12))),
                        const SizedBox(width: 8),
                        SizedBox(width: 80, child: Text(_formatRp(d['bphtb']),
                            textAlign: TextAlign.right,
                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12))),
                      ]),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _SummaryCard({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14)),
      ]),
    );
  }
}