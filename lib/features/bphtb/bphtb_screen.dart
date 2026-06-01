import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class BphtbScreen extends StatefulWidget {
  const BphtbScreen({super.key});

  @override
  State<BphtbScreen> createState() => _BphtbScreenState();
}

class _BphtbScreenState extends State<BphtbScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  List<Map<String, dynamic>>? _results;
  bool _searched = false;

  static const Map<String, List<Map<String, dynamic>>> _dummyData = {
    '3402010101': [
      {
        'no_sk': 'SK-BPHTB-2024-001',
        'nama': 'BUDI SANTOSO',
        'alamat': 'Jl. Mawar No.5, Bantul',
        'npop': 350000000,
        'bphtb': 14500000,
        'status': 'Belum Lunas',
        'tanggal': '10 Januari 2024',
      },
      {
        'no_sk': 'SK-BPHTB-2023-045',
        'nama': 'BUDI SANTOSO',
        'alamat': 'Jl. Mawar No.5, Bantul',
        'npop': 200000000,
        'bphtb': 7000000,
        'status': 'Lunas',
        'tanggal': '5 Maret 2023',
      },
    ],
  };

  void _search() {
    final no = _controller.text.trim();
    if (no.isEmpty) return;
    _focusNode.unfocus();
    setState(() {
      _searched = true;
      _results = _dummyData[no] ?? [];
    });
  }

  void _clear() {
    _controller.clear();
    setState(() { _results = null; _searched = false; });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  String _formatRp(int v) => v.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('BPHTB'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Search
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.primary, width: 1.5),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: _search,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Icon(Icons.search, color: AppColors.primary),
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (_) => _search(),
                      decoration: const InputDecoration(
                        hintText: 'Masukan Nomor Objek...',
                        hintStyle: TextStyle(color: AppColors.textSecondary),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 14),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  if (_controller.text.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.close, size: 18, color: AppColors.textSecondary),
                      onPressed: _clear,
                    ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _searched
                  ? (_results != null && _results!.isNotEmpty
                      ? ListView.separated(
                          itemCount: _results!.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 12),
                          itemBuilder: (context, i) {
                            final d = _results![i];
                            final lunas = d['status'] == 'Lunas';
                            return Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.divider),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(children: [
                                    Expanded(child: Text(d['no_sk'],
                                        style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.textPrimary))),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: lunas ? AppColors.lunas : AppColors.belumLunas,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(d['status'],
                                          style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                                    ),
                                  ]),
                                  const SizedBox(height: 8),
                                  Row(children: [
                                    const Icon(Icons.person_outline, size: 14, color: AppColors.textSecondary),
                                    const SizedBox(width: 4),
                                    Text(d['nama'], style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                                  ]),
                                  const SizedBox(height: 4),
                                  Row(children: [
                                    const Icon(Icons.location_on_outlined, size: 14, color: AppColors.textSecondary),
                                    const SizedBox(width: 4),
                                    Expanded(child: Text(d['alamat'], style: const TextStyle(color: AppColors.textSecondary, fontSize: 12))),
                                  ]),
                                  const SizedBox(height: 4),
                                  Row(children: [
                                    const Icon(Icons.calendar_today_outlined, size: 14, color: AppColors.textSecondary),
                                    const SizedBox(width: 4),
                                    Text(d['tanggal'], style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                                  ]),
                                  const Divider(height: 16, color: AppColors.divider),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                        const Text('NPOP', style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                                        Text('Rp ${_formatRp(d['npop'])}',
                                            style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                                      ]),
                                      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                        const Text('BPHTB Terutang', style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                                        Text('Rp ${_formatRp(d['bphtb'])}',
                                            style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                                      ]),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          })
                      : const Center(child: Text('Data tidak ditemukan.', style: TextStyle(color: AppColors.textSecondary))))
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 80, height: 80,
                            decoration: BoxDecoration(color: AppColors.serviceCardBg, borderRadius: BorderRadius.circular(20)),
                            child: const Icon(Icons.manage_search, size: 48, color: AppColors.primary),
                          ),
                          const SizedBox(height: 16),
                          const Text('Masukan Nomor Objek untuk melihat\ndata BPHTB.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}