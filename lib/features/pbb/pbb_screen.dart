import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'detail_sppt_screen.dart';

class SpptData {
  final String tahun;
  final String alamat;
  final String njop;
  final int njopValue;
  final bool lunas;
  final String nop;
  final String namawp;
  final String lokasi;
  final int denda;
  final int njopBumi;
  final int njopBangunan;
  final int luasBumi;
  final int luasBangunan;

  const SpptData({
    required this.tahun,
    required this.alamat,
    required this.njop,
    required this.njopValue,
    required this.lunas,
    required this.nop,
    required this.namawp,
    required this.lokasi,
    required this.denda,
    required this.njopBumi,
    required this.njopBangunan,
    required this.luasBumi,
    required this.luasBangunan,
  });
}

class PbbScreen extends StatefulWidget {
  const PbbScreen({super.key});

  @override
  State<PbbScreen> createState() => _PbbScreenState();
}

class _PbbScreenState extends State<PbbScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  List<SpptData>? _results;
  bool _searched = false;

  // ── Data dummy (nanti ganti dengan API) ──
  static const Map<String, List<SpptData>> _dummyData = {
    '764177342178410': [
      SpptData(
        tahun: 'SPPT 2021',
        alamat: 'DS. Ngireng-ireng RT01/RW01',
        njop: '200,000',
        njopValue: 200000,
        lunas: false,
        nop: '764177342178410',
        namawp: 'AHMAD NABIL BAHROIN ROGER SUMATRA',
        lokasi: 'DS. Ngireng-ireng, RT01/RW01',
        denda: 0,
        njopBumi: 300000,
        njopBangunan: 0,
        luasBumi: 227,
        luasBangunan: 0,
      ),
      SpptData(
        tahun: 'SPPT 2020',
        alamat: 'DS. Ngireng-ireng RT01/RW01',
        njop: '376,000',
        njopValue: 376000,
        lunas: true,
        nop: '764177342178410',
        namawp: 'AHMAD NABIL BAHROIN ROGER SUMATRA',
        lokasi: 'DS. Ngireng-ireng, RT01/RW01',
        denda: 0,
        njopBumi: 376000,
        njopBangunan: 0,
        luasBumi: 227,
        luasBangunan: 0,
      ),
    ],
  };

  void _search() {
    final nop = _controller.text.trim();
    if (nop.isEmpty) return;
    _focusNode.unfocus();
    setState(() {
      _searched = true;
      _results = _dummyData[nop] ?? [];
    });
  }

  void _clear() {
    _controller.clear();
    setState(() {
      _results = null;
      _searched = false;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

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
        title: const Text('PBB'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ── Search Field ──
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.primary, width: 1.5),
              ),
              child: Row(
                children: [
                  // Icon search — bisa di-tap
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
                        hintText: 'Masukan NOP...',
                        hintStyle:
                            TextStyle(color: AppColors.textSecondary),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 14),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  if (_controller.text.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.close,
                          size: 18, color: AppColors.textSecondary),
                      onPressed: _clear,
                    ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: _searched
                  ? (_results != null && _results!.isNotEmpty
                      ? _buildResults()
                      : _buildNotFound())
                  : _buildEmptyState(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.serviceCardBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.manage_search,
                size: 48, color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          const Text(
            'Masukan NOP untuk melihat\nrincian pajak.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildNotFound() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off, size: 56, color: AppColors.textSecondary),
          const SizedBox(height: 12),
          Text(
            'NOP "${_controller.text.trim()}" tidak ditemukan.',
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: AppColors.textSecondary, fontSize: 14),
          ),
          const SizedBox(height: 4),
          const Text(
            'Periksa kembali nomor yang dimasukan.',
            textAlign: TextAlign.center,
            style:
                TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    return ListView.separated(
      itemCount: _results!.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final sppt = _results![i];
        return _SpptCard(
          data: sppt,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailSpptScreen(data: sppt),
            ),
          ),
        );
      },
    );
  }
}

class _SpptCard extends StatelessWidget {
  final SpptData data;
  final VoidCallback onTap;
  const _SpptCard({required this.data, required this.onTap});

  @override
  Widget build(BuildContext context) {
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
          Row(
            children: [
              Expanded(
                child: Text(
                  data.tahun,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color:
                      data.lunas ? AppColors.lunas : AppColors.belumLunas,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  data.lunas ? 'Lunas' : 'Belum lunas',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on_outlined,
                  size: 14, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text(data.alamat,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.textSecondary)),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.monetization_on_outlined,
                  size: 14, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text('NJOP Bumi dan Bangunan',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.textSecondary)),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(data.njop,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const Divider(height: 20, color: AppColors.divider),
          GestureDetector(
            onTap: onTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('Lihat Detail',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.textSecondary)),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right,
                    size: 16, color: AppColors.textSecondary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}