import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url:
        'https://bvfmplimzzljvdgdnxmm.supabase.co', // GANTI dengan Project URL kamu
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ2Zm1wbGltenpsanZkZ2RueG1tIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODAxMDc1NzksImV4cCI6MjA5NTY4MzU3OX0.PmOByzaYt52iBXYLsSj657kxWTlageUTj1TpdqGkMPk', // GANTI dengan anon key kamu
  );

  runApp(const KramaDriverApp());
}

class KramaDriverApp extends StatelessWidget {
  const KramaDriverApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Krama Driver',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF97316)),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
