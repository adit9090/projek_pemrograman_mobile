import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kartu Profil Mahasiswa')),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(24),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 55,
                  backgroundColor: Colors.indigo,
                  child: Icon(Icons.person, size: 65, color: Colors.white),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Aditya Ardiansyah',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                const Text('NIM: 23552010057'),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    showDialog<void>(
                      context: context,
                      builder: (dialogContext) => AlertDialog(
                        title: const Text('Detail Mahasiswa'),
                        content: const Text(
                          'Nama: Aditya Ardiansyah\\n'
                          'NIM: 23552010057\\n'
                          'Program Studi: Teknik Informatika',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(dialogContext),
                            child: const Text('Tutup'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Text('Lihat Detail'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
