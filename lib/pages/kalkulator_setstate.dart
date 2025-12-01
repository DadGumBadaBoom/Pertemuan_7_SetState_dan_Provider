import 'package:flutter/material.dart';

class KalkulatorSetStatePage extends StatefulWidget {
  const KalkulatorSetStatePage({super.key});

  @override
  State<KalkulatorSetStatePage> createState() => _KalkulatorSetStatePageState();
}

class _KalkulatorSetStatePageState extends State<KalkulatorSetStatePage> {
  final TextEditingController _angka1Controller = TextEditingController();
  final TextEditingController _angka2Controller = TextEditingController();
  double _hasil = 0;

  void _hitung(String operasi) {
    final double angka1 = double.tryParse(_angka1Controller.text) ?? 0;
    final double angka2 = double.tryParse(_angka2Controller.text) ?? 0;

    setState(() {
      switch (operasi) {
        case 'tambah':
          _hasil = angka1 + angka2;
          break;
        case 'kurang':
          _hasil = angka1 - angka2;
          break;
        case 'kali':
          _hasil = angka1 * angka2;
          break;
        case 'bagi':
          _hasil = angka2 != 0 ? angka1 / angka2 : 0;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator SetState")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _angka1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Angka 1"),
            ),
            TextField(
              controller: _angka2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Angka 2"),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => _hitung('tambah'),
                  child: const Text("Tambah"),
                ),
                ElevatedButton(
                  onPressed: () => _hitung('kurang'),
                  child: const Text("Kurang"),
                ),
                ElevatedButton(
                  onPressed: () => _hitung('kali'),
                  child: const Text("Kali"),
                ),
                ElevatedButton(
                  onPressed: () => _hitung('bagi'),
                  child: const Text("Bagi"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text("Hasil: $_hasil", style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}