import 'package:flutter/material.dart';

class CalculatorProvider extends ChangeNotifier {
  double angka1 = 0;
  double angka2 = 0;
  double hasil = 0;

  void setAngka1(String value) {
    angka1 = double.tryParse(value) ?? 0;
  }

  void setAngka2(String value) {
    angka2 = double.tryParse(value) ?? 0;
  }

  void hitungTambah() {
    hasil = angka1 + angka2;
    notifyListeners();
  }

  void hitungKurang() {
    hasil = angka1 - angka2;
    notifyListeners();
  }

  void hitungKali() {
    hasil = angka1 * angka2;
    notifyListeners();
  }

  void hitungBagi() {
    hasil = angka2 != 0 ? angka1 / angka2 : 0;
    notifyListeners();
  }
}