// LATIHAN 11: List (Array)
// Belajar tentang List - koleksi data terurut

void main() {
  // Contoh 1: List sederhana
  print('=== CONTOH 1: LIST SEDERHANA ===');
  List<String> buah = ['Apel', 'Jeruk', 'Pisang', 'Mangga'];
  print('List buah: $buah');
  print('Jumlah buah: ${buah.length}');

  // Contoh 2: Mengakses elemen List
  print('\n=== CONTOH 2: AKSES ELEMEN ===');
  print('Buah pertama: ${buah[0]}');
  print('Buah kedua: ${buah[1]}');
  print('Buah terakhir: ${buah[buah.length - 1]}');

  // Contoh 3: Menambah elemen
  print('\n=== CONTOH 3: MENAMBAH ELEMEN ===');
  List<int> angka = [1, 2, 3];
  print('Angka awal: $angka');

  angka.add(4); // Menambah di akhir
  print('Setelah add(4): $angka');

  angka.insert(0, 0); // Menambah di index 0
  print('Setelah insert(0, 0): $angka');

  angka.addAll([5, 6, 7]); // Menambah banyak
  print('Setelah addAll([5,6,7]): $angka');

  // Contoh 4: Menghapus elemen
  print('\n=== CONTOH 4: MENGHAPUS ELEMEN ===');
  List<String> warna = ['Merah', 'Biru', 'Hijau', 'Kuning', 'Biru'];
  print('Warna awal: $warna');

  warna.remove('Biru'); // Hapus nilai pertama 'Biru'
  print('Setelah remove("Biru"): $warna');

  warna.removeAt(0); // Hapus index 0
  print('Setelah removeAt(0): $warna');

  warna.removeLast(); // Hapus elemen terakhir
  print('Setelah removeLast(): $warna');

  // Contoh 5: Mengubah elemen
  print('\n=== CONTOH 5: MENGUBAH ELEMEN ===');
  List<String> hari = ['Senin', 'Selasa', 'Rabu'];
  print('Hari awal: $hari');

  hari[1] = 'Tuesday'; // Ubah index 1
  print('Setelah diubah: $hari');

  // Contoh 6: Loop pada List
  print('\n=== CONTOH 6: LOOP PADA LIST ===');
  List<String> nama = ['Budi', 'Ani', 'Citra', 'Deni'];

  print('Menggunakan for loop:');
  for (int i = 0; i < nama.length; i++) {
    print('${i + 1}. ${nama[i]}');
  }

  print('\nMenggunakan for-in:');
  for (String n in nama) {
    print('Halo, $n!');
  }

  print('\nMenggunakan forEach:');
  nama.forEach((n) => print('Selamat datang, $n!'));

  // Contoh 7: Method List berguna
  print('\n=== CONTOH 7: METHOD LIST ===');
  List<int> nilai = [85, 70, 90, 65, 88];
  print('Nilai: $nilai');
  print('Nilai tertinggi: ${nilai.reduce((a, b) => a > b ? a : b)}');
  print('Nilai terendah: ${nilai.reduce((a, b) => a < b ? a : b)}');
  print('Apakah ada nilai > 80? ${nilai.any((n) => n > 80)}');
  print('Apakah semua nilai > 60? ${nilai.every((n) => n > 60)}');

  // Filter nilai > 80
  List<int> nilaiTinggi = nilai.where((n) => n > 80).toList();
  print('Nilai > 80: $nilaiTinggi');

  // Contoh 8: List methods lainnya
  print('\n=== CONTOH 8: LIST METHODS LAINNYA ===');
  List<int> numbers = [3, 1, 4, 1, 5, 9, 2, 6];
  print('Numbers awal: $numbers');

  numbers.sort(); // Urutkan
  print('Setelah sort(): $numbers');

  print('Apakah mengandung 5? ${numbers.contains(5)}');
  print('Index dari 9: ${numbers.indexOf(9)}');

  List<int> numbersCopy = List.from(numbers); // Copy list
  print('Copy list: $numbersCopy');

  numbers.clear(); // Hapus semua
  print('Setelah clear(): $numbers');
  print('Apakah kosong? ${numbers.isEmpty}');
}
