// LATIHAN 9: Class dan Object
// Belajar Object-Oriented Programming (OOP) dasar

void main() {
  // Contoh 1: Membuat object dari class
  print('=== CONTOH 1: MEMBUAT OBJECT ===');
  Mobil mobil1 = Mobil();
  mobil1.merk = 'Toyota';
  mobil1.warna = 'Merah';
  mobil1.tahun = 2020;

  mobil1.tampilkanInfo();
  mobil1.klakson();

  // Contoh 2: Membuat banyak object
  print('\n=== CONTOH 2: BANYAK OBJECT ===');
  Mobil mobil2 = Mobil();
  mobil2.merk = 'Honda';
  mobil2.warna = 'Hitam';
  mobil2.tahun = 2021;
  mobil2.tampilkanInfo();

  // Contoh 3: Class dengan constructor
  print('\n=== CONTOH 3: CONSTRUCTOR ===');
  Siswa siswa1 = Siswa('Budi', 'XII IPA 1', 85);
  siswa1.tampilkanInfo();

  Siswa siswa2 = Siswa('Ani', 'XII IPA 2', 92);
  siswa2.tampilkanInfo();

  // Contoh 4: Named constructor
  print('\n=== CONTOH 4: NAMED CONSTRUCTOR ===');
  Produk produk1 = Produk('Laptop', 10000000);
  produk1.tampilkanInfo();

  Produk produk2 = Produk.gratis('Sample Gratis');
  produk2.tampilkanInfo();

  // Contoh 5: Getter dan Setter
  print('\n=== CONTOH 5: GETTER & SETTER ===');
  Akun akun = Akun('Doni');
  print('Nama: ${akun.nama}');
  print('Saldo: Rp ${akun.saldo}');

  akun.setor(50000);
  akun.tarik(20000);
  print('Saldo akhir: Rp ${akun.saldo}');
}

// Class sederhana
class Mobil {
  String? merk;
  String? warna;
  int? tahun;

  void tampilkanInfo() {
    print('Mobil $merk warna $warna tahun $tahun');
  }

  void klakson() {
    print('Tin tin! 🚗');
  }
}

// Class dengan constructor
class Siswa {
  String nama;
  String kelas;
  int nilai;

  // Constructor
  Siswa(this.nama, this.kelas, this.nilai);

  void tampilkanInfo() {
    print('Nama: $nama, Kelas: $kelas, Nilai: $nilai');
    if (nilai >= 80) {
      print('Status: Lulus dengan Baik! 👍');
    } else if (nilai >= 60) {
      print('Status: Lulus');
    } else {
      print('Status: Tidak Lulus');
    }
  }
}

// Class dengan named constructor
class Produk {
  String nama;
  double harga;

  // Constructor default
  Produk(this.nama, this.harga);

  // Named constructor
  Produk.gratis(this.nama) : harga = 0;

  void tampilkanInfo() {
    if (harga == 0) {
      print('Produk: $nama (GRATIS!)');
    } else {
      print('Produk: $nama, Harga: Rp $harga');
    }
  }
}

// Class dengan getter dan setter
class Akun {
  String nama;
  double _saldo = 0; // Private variable (dimulai dengan _)

  Akun(this.nama);

  // Getter
  double get saldo => _saldo;

  // Method untuk setor
  void setor(double jumlah) {
    _saldo += jumlah;
    print('Setor Rp $jumlah. Saldo baru: Rp $_saldo');
  }

  // Method untuk tarik
  void tarik(double jumlah) {
    if (jumlah <= _saldo) {
      _saldo -= jumlah;
      print('Tarik Rp $jumlah. Saldo baru: Rp $_saldo');
    } else {
      print('Saldo tidak cukup!');
    }
  }
}
