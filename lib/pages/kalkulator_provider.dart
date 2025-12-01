import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class KalkulatorProviderPage extends StatelessWidget {
  const KalkulatorProviderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final angka1Controller = TextEditingController();
    final angka2Controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator Provider")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: angka1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Angka 1"),
              onChanged: (val) => context.read<CalculatorProvider>().setAngka1(val),
            ),
            TextField(
              controller: angka2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Angka 2"),
              onChanged: (val) => context.read<CalculatorProvider>().setAngka2(val),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => context.read<CalculatorProvider>().hitungTambah(),
                  child: const Text("Tambah"),
                ),
                ElevatedButton(
                  onPressed: () => context.read<CalculatorProvider>().hitungKurang(),
                  child: const Text("Kurang"),
                ),
                ElevatedButton(
                  onPressed: () => context.read<CalculatorProvider>().hitungKali(),
                  child: const Text("Kali"),
                ),
                ElevatedButton(
                  onPressed: () => context.read<CalculatorProvider>().hitungBagi(),
                  child: const Text("Bagi"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Consumer<CalculatorProvider>(
              builder: (context, provider, child) {
                return Text("Hasil: ${provider.hasil}", style: const TextStyle(fontSize: 20));
              },
            ),
          ],
        ),
      ),
    );
  }
}