📱 Flutter Kalkulator Sederhana
Aplikasi kalkulator sederhana menggunakan Flutter dengan dua pendekatan state management:
- setState()
- Provider + ChangeNotifier

🚀 Fitur
- Input dua angka melalui TextField
- Operasi dasar: Tambah, Kurang, Kali, Bagi
- Halaman pertama menggunakan setState()
- Halaman kedua menggunakan Provider
- Navigasi antar halaman dengan tombol:
- Kalkulator SetState
- Kalkulator Provider

📂 Struktur Proyek
lib/
 ├─ main.dart
 ├─ pages/
 │   ├─ kalkulator_setstate.dart
 │   └─ kalkulator_provider.dart
 └─ providers/
     └─ calculator_provider.dart



⚙️ Instalasi & Menjalankan
- Clone repository ini:
git clone https://github.com/username/flutter-kalkulator.git
- Masuk ke folder proyek:
cd flutter-kalkulator
- Jalankan perintah berikut untuk menginstal dependencies:
flutter pub get
- Jalankan aplikasi:
flutter run



📄 Penjelasan File
main.dart
- Entry point aplikasi
- Menggunakan ChangeNotifierProvider untuk halaman Provider
- Menyediakan navigasi ke dua halaman kalkulator
pages/kalkulator_setstate.dart
- Implementasi kalkulator dengan setState()
- Hasil perhitungan langsung di-update dengan setState
pages/kalkulator_provider.dart
- Implementasi kalkulator dengan Provider
- Menggunakan context.watch untuk menampilkan hasil
- Menggunakan context.read untuk memanggil aksi tombol
providers/calculator_provider.dart
- Class CalculatorProvider extends ChangeNotifier
- State: angka1, angka2, hasil
- Fungsi: hitungTambah(), hitungKurang(), hitungKali(), hitungBagi()

🖼️ Tampilan
- Halaman SetState: Input angka + tombol operasi → hasil ditampilkan dengan setState
- Halaman Provider: Input angka + tombol operasi → hasil ditampilkan dengan Consumer / context.watch

📌 Catatan
- Pastikan sudah menginstal Flutter SDK minimal versi 3.x
- Package yang digunakan:
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.0.0



✨ Kontribusi
Silakan fork dan buat pull request jika ingin menambahkan fitur baru (misalnya validasi input, riwayat perhitungan, atau UI lebih menarik).
