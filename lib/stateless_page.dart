import 'package:flutter/material.dart';
import 'stateful_page.dart';

class StatelessPage extends StatelessWidget {
  const StatelessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateless Page'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Center( // Widget 1
        child: Column( // Widget 2
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.account_circle, size: 120, color: Colors.blue), // Widget 3
            const SizedBox(height: 20),
            const Text( // Widget 4
              'Halaman Profil Statis',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text('Tampilan di sini tidak bisa berubah-ubah.'),
            const SizedBox(height: 40),
            ElevatedButton( // Widget 5
              onPressed: () {
                // Fungsi Navigasi ke Stateful Page
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const StatefulPage()),
                );
              },
              child: const Text('Pergi ke Stateful Page'),
            ),
          ],
        ),
      ),
    );
  }
}