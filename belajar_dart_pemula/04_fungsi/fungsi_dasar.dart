// LATIHAN 7: Fungsi (Function)
// Belajar membuat dan menggunakan fungsi

void main() {
  // Contoh 1: Memanggil fungsi sederhana
  print('=== CONTOH 1: FUNGSI SEDERHANA ===');
  sapa(); // Memanggil fungsi
  sapa(); // Bisa dipanggil berkali-kali

  // Contoh 2: Fungsi dengan parameter
  print('\n=== CONTOH 2: FUNGSI DENGAN PARAMETER ===');
  sapaNama('Budi');
  sapaNama('Ani');

  // Contoh 3: Fungsi dengan return value
  print('\n=== CONTOH 3: FUNGSI DENGAN RETURN ===');
  int hasil = tambah(5, 3);
  print('5 + 3 = $hasil');

  // Contoh 4: Fungsi dengan multiple parameter
  print('\n=== CONTOH 4: MULTIPLE PARAMETER ===');
  perkenalan('Andi', 20, 'Jakarta');

  // Contoh 5: Optional parameter
  print('\n=== CONTOH 5: OPTIONAL PARAMETER ===');
  buatProfil('Siti'); // Tanpa parameter opsional
  buatProfil('Deni', umur: 25); // Dengan parameter opsional
  buatProfil('Rina', umur: 22, kota: 'Bandung');

  // Contoh 6: Default parameter value
  print('\n=== CONTOH 6: DEFAULT PARAMETER ===');
  hitungLuasPersegiPanjang(5, 3);
  hitungLuasPersegi(4); // Menggunakan nilai default
}

// Fungsi tanpa parameter dan tanpa return
void sapa() {
  print('Halo! Selamat datang di Dart!');
}

// Fungsi dengan parameter
void sapaNama(String nama) {
  print('Halo, $nama! Apa kabar?');
}

// Fungsi dengan return value
int tambah(int a, int b) {
  return a + b;
}

// Fungsi dengan banyak parameter
void perkenalan(String nama, int umur, String kota) {
  print('Nama: $nama, Umur: $umur tahun, Kota: $kota');
}

// Fungsi dengan optional named parameter
void buatProfil(String nama, {int? umur, String? kota}) {
  print('Nama: $nama');
  if (umur != null) {
    print('Umur: $umur tahun');
  }
  if (kota != null) {
    print('Kota: $kota');
  }
  print('---');
}

// Fungsi dengan default parameter
void hitungLuasPersegiPanjang(int panjang, int lebar) {
  int luas = panjang * lebar;
  print('Luas persegi panjang ($panjang x $lebar) = $luas');
}

void hitungLuasPersegi(int sisi) {
  int luas = sisi * sisi;
  print('Luas persegi ($sisi x $sisi) = $luas');
}
