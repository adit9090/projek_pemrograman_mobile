import 'package:flutter/material.dart';
import 'models/mahasiswa.dart';
import 'pages/profile_page.dart';
import 'pages/counter_page.dart';
import 'pages/navigation_page.dart';

void main() {
  // Contoh penggunaan class Mahasiswa (Soal Nomor 2).
  final mahasiswa1 = Mahasiswa(
    nim: '23552010057',
    nama: 'Aditya Ardiansyah',
    ipk: 3.75,
  );
  final mahasiswa2 = Mahasiswa(
    nim: '23552010058',
    nama: 'Budi Santoso',
    ipk: 3.60,
  );

  mahasiswa1.tampilInfo();
  mahasiswa2.tampilInfo();

  runApp(const UtsMobileApp());
}

class UtsMobileApp extends StatelessWidget {
  const UtsMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTS Pemrograman Mobile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UTS Pemrograman Mobile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Pilih demonstrasi soal:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _MenuButton(
            title: 'Soal 3 - Kartu Profil Mahasiswa',
            icon: Icons.account_circle,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            ),
          ),
          _MenuButton(
            title: 'Soal 4 - Aplikasi Counter',
            icon: Icons.exposure,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CounterPage()),
            ),
          ),
          _MenuButton(
            title: 'Soal 5 - Navigasi Dua Halaman',
            icon: Icons.swap_horiz,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NavigationPage()),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onPressed;

  const _MenuButton({
    required this.title,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: ListTile(
          leading: Icon(icon, color: Colors.indigo),
          title: Text(title),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: onPressed,
        ),
      ),
    );
  }
}
