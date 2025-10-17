// LATIHAN 2: Tipe Data dan Variabel
// Belajar tentang berbagai tipe data di Dart

void main() {
  // String (teks)
  String nama = 'Budi';
  String alamat = "Jakarta";
  print('Nama: $nama');
  print('Alamat: $alamat');

  // Integer (bilangan bulat)
  int umur = 25;
  int jumlahSiswa = 30;
  print('Umur: $umur tahun');
  print('Jumlah siswa: $jumlahSiswa');

  // Double (bilangan desimal)
  double tinggi = 170.5;
  double berat = 65.8;
  print('Tinggi: $tinggi cm');
  print('Berat: $berat kg');

  // Boolean (true/false)
  bool lulus = true;
  bool hadir = false;
  print('Lulus: $lulus');
  print('Hadir: $hadir');

  // Dynamic (bisa berubah tipe)
  dynamic variabel = 'Awalnya string';
  print(variabel);
  variabel = 100; // Sekarang jadi angka
  print(variabel);

  // Var (otomatis mendeteksi tipe)
  var kota = 'Bandung'; // Otomatis jadi String
  var angka = 42; // Otomatis jadi int
  print('Kota: $kota, Angka: $angka');
}
