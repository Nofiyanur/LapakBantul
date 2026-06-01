import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  final List<Map<String, dynamic>> _menus = const [
    {'label': 'PBB',              'icon': Icons.description_outlined,       'route': '/pbb'},
    {'label': 'BPHTB',            'icon': Icons.file_copy_outlined,         'route': '/bphtb'},
    {'label': 'Rekap',            'icon': Icons.event_note_outlined,        'route': '/rekap'},
    {'label': 'Info',             'icon': Icons.info_outline,               'route': '/info'},
    {'label': 'Layanan\nKeliling','icon': Icons.local_shipping_outlined,    'route': '/layanan-keliling'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Semua Layanan'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: _menus.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 0.9,
        ),
        itemBuilder: (context, i) {
          final m = _menus[i];
          return GestureDetector(
            onTap: () => Navigator.pushNamed(context, m['route']),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.serviceCardBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(m['icon'] as IconData,
                        size: 26, color: AppColors.primary),
                  ),
                  const SizedBox(height: 8),
                  Text(m['label'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}