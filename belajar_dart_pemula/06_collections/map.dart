// LATIHAN 13: Map
// Belajar tentang Map - koleksi data key-value

void main() {
  // Contoh 1: Map sederhana
  print('=== CONTOH 1: MAP SEDERHANA ===');
  Map<String, int> umur = {'Budi': 25, 'Ani': 22, 'Citra': 28};
  print('Map umur: $umur');
  print('Umur Budi: ${umur['Budi']}');

  // Contoh 2: Membuat Map dengan berbagai cara
  print('\n=== CONTOH 2: MEMBUAT MAP ===');

  // Cara 1: Literal
  Map<String, String> ibuKota = {
    'Indonesia': 'Jakarta',
    'Jepang': 'Tokyo',
    'Korea': 'Seoul',
  };
  print('Ibu kota: $ibuKota');

  // Cara 2: Constructor
  Map<String, double> harga = Map();
  harga['Laptop'] = 10000000;
  harga['Mouse'] = 150000;
  harga['Keyboard'] = 500000;
  print('Harga: $harga');

  // Contoh 3: Mengakses nilai
  print('\n=== CONTOH 3: AKSES NILAI ===');
  Map<String, String> kontak = {
    'Budi': '08123456789',
    'Ani': '08198765432',
    'Citra': '08156781234',
  };

  print('Nomor Budi: ${kontak['Budi']}');
  print('Nomor Ani: ${kontak['Ani']}');
  print('Nomor tidak ada: ${kontak['Deni']}'); // null

  // Contoh 4: Menambah dan mengubah data
  print('\n=== CONTOH 4: TAMBAH & UBAH DATA ===');
  Map<String, int> nilai = {'Matematika': 85};
  print('Nilai awal: $nilai');

  nilai['Fisika'] = 90; // Tambah data baru
  print('Setelah tambah Fisika: $nilai');

  nilai['Matematika'] = 88; // Ubah data existing
  print('Setelah ubah Matematika: $nilai');

  nilai.addAll({'Kimia': 87, 'Biologi': 92});
  print('Setelah addAll: $nilai');

  // Contoh 5: Menghapus data
  print('\n=== CONTOH 5: HAPUS DATA ===');
  Map<String, String> buah = {
    'A': 'Apel',
    'B': 'Banana',
    'C': 'Cherry',
    'D': 'Durian',
  };
  print('Buah awal: $buah');

  buah.remove('B');
  print('Setelah remove("B"): $buah');

  buah.removeWhere((key, value) => value.length > 5);
  print('Setelah hapus nilai > 5 karakter: $buah');

  // Contoh 6: Cek keberadaan
  print('\n=== CONTOH 6: CEK KEBERADAAN ===');
  Map<String, int> stock = {'Apel': 50, 'Jeruk': 30, 'Pisang': 40};

  print('Stock: $stock');
  print('Apakah ada key "Apel"? ${stock.containsKey("Apel")}');
  print('Apakah ada key "Mangga"? ${stock.containsKey("Mangga")}');
  print('Apakah ada value 30? ${stock.containsValue(30)}');
  print('Apakah ada value 100? ${stock.containsValue(100)}');

  // Contoh 7: Loop pada Map
  print('\n=== CONTOH 7: LOOP PADA MAP ===');
  Map<String, String> negara = {
    'ID': 'Indonesia',
    'JP': 'Jepang',
    'US': 'Amerika',
    'UK': 'Inggris',
  };

  print('Loop dengan forEach:');
  negara.forEach((kode, nama) {
    print('$kode: $nama');
  });

  print('\nLoop dengan entries:');
  for (var entry in negara.entries) {
    print('${entry.key} => ${entry.value}');
  }

  print('\nLoop keys saja:');
  for (var key in negara.keys) {
    print('Key: $key');
  }

  print('\nLoop values saja:');
  for (var value in negara.values) {
    print('Value: $value');
  }

  // Contoh 8: Map dengan value kompleks
  print('\n=== CONTOH 8: MAP KOMPLEKS ===');
  Map<String, Map<String, dynamic>> mahasiswa = {
    'M001': {
      'nama': 'Budi Santoso',
      'jurusan': 'Teknik Informatika',
      'nilai': 85,
    },
    'M002': {'nama': 'Ani Wijaya', 'jurusan': 'Sistem Informasi', 'nilai': 92},
  };

  print('Data mahasiswa M001:');
  print('Nama: ${mahasiswa['M001']!['nama']}');
  print('Jurusan: ${mahasiswa['M001']!['jurusan']}');
  print('Nilai: ${mahasiswa['M001']!['nilai']}');

  // Contoh 9: Map methods
  print('\n=== CONTOH 9: MAP METHODS ===');
  Map<String, int> skor = {'A': 100, 'B': 85, 'C': 90};
  print('Skor: $skor');
  print('Length: ${skor.length}');
  print('Is empty? ${skor.isEmpty}');
  print('Keys: ${skor.keys}');
  print('Values: ${skor.values}');

  skor.clear();
  print('Setelah clear(): $skor');
}
