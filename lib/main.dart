import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/login/login_screen.dart';
import 'features/home/home_screen.dart';
import 'features/layanan_keliling/layanan_keliling_screen.dart';
import 'features/pbb/pbb_screen.dart';
import 'features/bphtb/bphtb_screen.dart';
import 'features/rekap/rekap_screen.dart';
import 'features/info/info_screen.dart';
import 'features/menu/menu_screen.dart';

void main() {
  runApp(const LaPakBantulApp());
}

class LaPakBantulApp extends StatelessWidget {
  const LaPakBantulApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LaPak Bantul',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/',       // ← mulai dari login
      routes: {
        '/':               (context) => const LoginScreen(),
        '/home':           (context) => const HomeScreen(),
        '/layanan-keliling':(context) => const LayananKelilingScreen(),
        '/pbb':            (context) => const PbbScreen(),
        '/bphtb':          (context) => const BphtbScreen(),
        '/rekap':          (context) => const RekapScreen(),
        '/info':           (context) => const InfoScreen(),
        '/menu':           (context) => const MenuScreen(),
      },
    );
  }
}