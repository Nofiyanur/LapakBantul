import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'pbb_screen.dart';

class DetailSpptScreen extends StatelessWidget {
  final SpptData data;
  const DetailSpptScreen({super.key, required this.data});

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
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // NOP
            Text(
              'No. NOP ${data.nop}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
            const SizedBox(height: 6),

            // Nama WP
            Text(
              data.namawp,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
            ),
            const SizedBox(height: 4),

            // Alamat WP
            Text(
              'Alamat Lengkap WP : Kab Bantul, Kec. Sewon, DS. Ngireng-ireng, RT01/RW01',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),

            const SizedBox(height: 20),

            // Detail Rows
            _DetailRow(label: 'Lokasi', value: data.lokasi),
            _DetailRow(
              label: 'Status',
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: data.lunas ? AppColors.lunas : AppColors.belumLunas,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  data.lunas ? 'Sudah Lunas' : 'Belum Lunas',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            _DetailRow(
                label: 'Denda',
                value: 'Rp. ${_formatRp(data.denda)}'),
            _DetailRow(
                label: 'NJOP Bumi',
                value: 'Rp. ${_formatRp(data.njopBumi)}'),
            _DetailRow(
                label: 'NJOP Bangunan',
                value: 'Rp. ${_formatRp(data.njopBangunan)}'),
            _DetailRow(label: 'Luas Bumi', value: '${data.luasBumi}m'),
            _DetailRow(
                label: 'Luas Bangunan',
                value: '${data.luasBangunan}m',
                isLast: true),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  String _formatRp(int value) {
    if (value == 0) return '0';
    return value.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]},',
        );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String? value;
  final Widget? child;
  final bool isLast;

  const _DetailRow({
    required this.label,
    this.value,
    this.child,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
              const SizedBox(height: 4),
              child ??
                  Text(
                    value ?? '-',
                    style:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                  ),
            ],
          ),
        ),
        if (!isLast)
          const Divider(height: 0, thickness: 1, color: AppColors.divider),
      ],
    );
  }
}