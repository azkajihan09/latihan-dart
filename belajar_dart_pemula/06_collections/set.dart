// LATIHAN 12: Set
// Belajar tentang Set - koleksi data unik (tidak ada duplikat)

void main() {
  // Contoh 1: Set sederhana
  print('=== CONTOH 1: SET SEDERHANA ===');
  Set<String> buah = {'Apel', 'Jeruk', 'Pisang', 'Mangga'};
  print('Set buah: $buah');
  print('Jumlah buah: ${buah.length}');

  // Contoh 2: Set tidak menerima duplikat
  print('\n=== CONTOH 2: TIDAK ADA DUPLIKAT ===');
  Set<int> angka = {1, 2, 3, 4, 5};
  angka.add(2); // Coba tambah duplikat
  angka.add(1); // Coba tambah duplikat
  print('Set angka (otomatis hilangkan duplikat): $angka');

  // Contoh 3: Menambah elemen
  print('\n=== CONTOH 3: MENAMBAH ELEMEN ===');
  Set<String> warna = {'Merah', 'Biru'};
  print('Warna awal: $warna');

  warna.add('Hijau');
  print('Setelah add("Hijau"): $warna');

  warna.add('Merah'); // Tidak akan ditambah (duplikat)
  print('Setelah add("Merah"): $warna'); // Tetap sama

  warna.addAll({'Kuning', 'Ungu'});
  print('Setelah addAll: $warna');

  // Contoh 4: Menghapus elemen
  print('\n=== CONTOH 4: MENGHAPUS ELEMEN ===');
  Set<String> hewan = {'Kucing', 'Anjing', 'Burung', 'Ikan'};
  print('Hewan awal: $hewan');

  hewan.remove('Anjing');
  print('Setelah remove("Anjing"): $hewan');

  hewan.removeAll({'Burung', 'Ikan'});
  print('Setelah removeAll: $hewan');

  // Contoh 5: Operasi Set
  print('\n=== CONTOH 5: OPERASI SET ===');
  Set<int> setA = {1, 2, 3, 4, 5};
  Set<int> setB = {4, 5, 6, 7, 8};

  print('Set A: $setA');
  print('Set B: $setB');

  // Union (gabungan)
  Set<int> gabungan = setA.union(setB);
  print('Union (A ∪ B): $gabungan');

  // Intersection (irisan)
  Set<int> irisan = setA.intersection(setB);
  print('Intersection (A ∩ B): $irisan');

  // Difference (selisih)
  Set<int> selisih = setA.difference(setB);
  print('Difference (A - B): $selisih');

  // Contoh 6: Cek keberadaan elemen
  print('\n=== CONTOH 6: CEK ELEMEN ===');
  Set<String> kota = {'Jakarta', 'Bandung', 'Surabaya'};
  print('Kota: $kota');
  print('Apakah ada "Bandung"? ${kota.contains("Bandung")}');
  print('Apakah ada "Medan"? ${kota.contains("Medan")}');

  // Contoh 7: Loop pada Set
  print('\n=== CONTOH 7: LOOP PADA SET ===');
  Set<String> bahasa = {'Dart', 'Java', 'Python', 'JavaScript'};

  print('Menggunakan for-in:');
  for (String b in bahasa) {
    print('- $b');
  }

  print('\nMenggunakan forEach:');
  bahasa.forEach((b) => print('Belajar $b'));

  // Contoh 8: Konversi List ke Set (hapus duplikat)
  print('\n=== CONTOH 8: LIST KE SET ===');
  List<int> listDuplikat = [1, 2, 2, 3, 3, 3, 4, 4, 5];
  print('List dengan duplikat: $listDuplikat');

  Set<int> setUnique = listDuplikat.toSet();
  print('Set tanpa duplikat: $setUnique');

  List<int> listBersih = setUnique.toList();
  print('Kembali ke List bersih: $listBersih');

  // Contoh 9: Set methods
  print('\n=== CONTOH 9: SET METHODS ===');
  Set<int> numbers = {5, 2, 8, 1, 9};
  print('Numbers: $numbers');
  print('First: ${numbers.first}');
  print('Last: ${numbers.last}');
  print('Is empty? ${numbers.isEmpty}');
  print('Is not empty? ${numbers.isNotEmpty}');

  numbers.clear();
  print('Setelah clear(): $numbers');
}
