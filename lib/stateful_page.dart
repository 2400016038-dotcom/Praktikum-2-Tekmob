import 'package:flutter/material.dart';

class StatefulPage extends StatefulWidget {
  const StatefulPage({super.key});

  @override
  State<StatefulPage> createState() => _StatefulPageState();
}

class _StatefulPageState extends State<StatefulPage> {
  int _angkaCounter = 0; // State penyimpan data

  void _tambahAngka() {
    setState(() { // setState memicu layar untuk dirender ulang
      _angkaCounter++;
    });
  }

  void _kurangiAngka() {
    setState(() {
      if (_angkaCounter > 0) _angkaCounter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateful Page'),
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Tombol sudah ditekan sebanyak:',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Text(
              '$_angkaCounter', // Menampilkan state dinamis
              style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: _kurangiAngka,
                  heroTag: 'btnKurang',
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(width: 30),
                FloatingActionButton(
                  onPressed: _tambahAngka,
                  heroTag: 'btnTambah',
                  child: const Icon(Icons.add),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}