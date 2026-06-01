import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, dynamic>> _services = const [
    {'label': 'PBB',   'icon': Icons.description_outlined, 'route': '/pbb'},
    {'label': 'BPHTB', 'icon': Icons.file_copy_outlined,   'route': '/bphtb'},
    {'label': 'Rekap', 'icon': Icons.event_note_outlined,  'route': '/rekap'},
    {'label': 'Info',  'icon': Icons.info_outline,         'route': '/info'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('LaPak Bantul',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              )),
                      const SizedBox(height: 2),
                      Text('Pusat layanan pajak terpadu',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Colors.white70,
                              )),
                    ],
                  ),
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: ClipOval(
                      child: Image.asset('assets/images/gambar.png',
                          fit: BoxFit.cover),
                    ),
                  ),
                ],
              ),
            ),

            // ── Body ──
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Service Grid ──
                      _buildServiceGrid(context),
                      const SizedBox(height: 16),

                      // ── Layanan Keliling Banner ──
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/layanan-keliling'),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(Icons.local_shipping_outlined,
                                    color: Colors.white, size: 24),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Layanan keliling',
                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600,
                                            )),
                                    const SizedBox(height: 2),
                                    Text('Lihat jadwal layanan keliling',
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                              color: Colors.white70,
                                            )),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right, color: Colors.white70),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // ── Informasi Pajak ──
                      Text('Informasi pajak',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              )),
                      const SizedBox(height: 12),
                      const _InformasiPajakBanner(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceGrid(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 12.0;
        final cardWidth = (constraints.maxWidth - spacing) / 2;
        final cardHeight = cardWidth / 1.2;
        final rows = <Widget>[];
        for (int i = 0; i < _services.length; i += 2) {
          final isLastOdd = i + 1 >= _services.length;
          rows.add(Row(
            children: [
              _ServiceCard(
                label: _services[i]['label'],
                icon: _services[i]['icon'],
                width: cardWidth,
                height: cardHeight,
                onTap: () => Navigator.pushNamed(context, _services[i]['route']),
              ),
              const SizedBox(width: spacing),
              if (!isLastOdd)
                _ServiceCard(
                  label: _services[i + 1]['label'],
                  icon: _services[i + 1]['icon'],
                  width: cardWidth,
                  height: cardHeight,
                  onTap: () => Navigator.pushNamed(context, _services[i + 1]['route']),
                )
              else
                SizedBox(width: cardWidth),
            ],
          ));
          if (i + 2 < _services.length) rows.add(const SizedBox(height: spacing));
        }
        return Column(children: rows);
      },
    );
  }
}

// ── Informasi Pajak Banner Geser ──
class _InformasiPajakBanner extends StatefulWidget {
  const _InformasiPajakBanner();

  @override
  State<_InformasiPajakBanner> createState() => _InformasiPajakBannerState();
}

class _InformasiPajakBannerState extends State<_InformasiPajakBanner> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _banners = const [
    {
      'title': 'Batas Pembayaran PBB',
      'desc': 'Pembayaran PBB tahun 2024 paling lambat 31 Agustus 2024. Segera lunasi untuk menghindari denda.',
      'color': Color(0xFF1A2E5A),
      'icon': Icons.calendar_month_outlined,
      'tag': 'Pengumuman',
    },
    {
      'title': 'Tarif BPHTB Kabupaten Bantul',
      'desc': 'Tarif BPHTB ditetapkan sebesar 5% dari NPOP setelah dikurangi NPOPTKP sebesar Rp 60.000.000.',
      'color': Color(0xFF1565C0),
      'icon': Icons.percent_outlined,
      'tag': 'Informasi',
    },
    {
      'title': 'Layanan Konsultasi Pajak',
      'desc': 'Konsultasi pajak daerah tersedia setiap hari kerja pukul 08.00 – 15.00 WIB di kantor BAPENDA Bantul.',
      'color': Color(0xFF0D47A1),
      'icon': Icons.support_agent_outlined,
      'tag': 'Layanan',
    },
    {
      'title': 'Sanksi Keterlambatan PBB',
      'desc': 'Keterlambatan pembayaran PBB dikenakan denda 2% per bulan dari pokok pajak yang terutang.',
      'color': Color(0xFF283593),
      'icon': Icons.warning_amber_outlined,
      'tag': 'Penting',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 150,
          child: PageView.builder(
            controller: _pageController,
            itemCount: _banners.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (context, i) {
              final b = _banners[i];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 2),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: b['color'] as Color,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Tag
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Icon(b['icon'] as IconData,
                                  color: Colors.white70, size: 12),
                              const SizedBox(width: 4),
                              Text(b['tag'] as String,
                                  style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Title
                    Text(b['title'] as String,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    // Desc
                    Expanded(
                      child: Text(b['desc'] as String,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 11)),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        // ── Dot Indicator ──
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_banners.length, (i) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _currentPage == i ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: _currentPage == i
                    ? AppColors.primary
                    : AppColors.divider,
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }
}

// ── Service Card ──
class _ServiceCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final double width;
  final double height;

  const _ServiceCard({
    required this.label,
    required this.icon,
    required this.onTap,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.serviceCardBg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: AppColors.iconBlue),
            if (label.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(label,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      )),
            ],
          ],
        ),
      ),
    );
  }
}