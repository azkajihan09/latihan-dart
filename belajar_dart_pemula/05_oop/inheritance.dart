// LATIHAN 10: Inheritance (Pewarisan)
// Belajar konsep pewarisan dalam OOP

void main() {
  // Contoh 1: Inheritance dasar
  print('=== CONTOH 1: INHERITANCE DASAR ===');
  Hewan hewan = Hewan('Hewan Umum');
  hewan.bersuara();

  Kucing kucing = Kucing('Kitty');
  kucing.bersuara(); // Override method
  kucing.bersuara(); // Memanggil lagi

  Anjing anjing = Anjing('Bobby');
  anjing.bersuara(); // Override method
  anjing.bersuara(); // Memanggil lagi

  // Contoh 2: Menggunakan super
  print('\n=== CONTOH 2: SUPER KEYWORD ===');
  Burung burung = Burung('Pipit', 'Biru');
  burung.tampilkanInfo();
  burung.bersuara();
  burung.terbang();

  // Contoh 3: Inheritance dengan method tambahan
  print('\n=== CONTOH 3: METHOD TAMBAHAN ===');
  Mahasiswa mhs = Mahasiswa('Andi', 20, 'Teknik Informatika');
  mhs.perkenalan();
  mhs.belajar();

  Dosen dosen = Dosen('Dr. Budi', 45, 'Matematika');
  dosen.perkenalan();
  dosen.mengajar();

  // Contoh 4: Multilevel Inheritance
  print('\n=== CONTOH 4: MULTILEVEL INHERITANCE ===');
  Smartphone hp = Smartphone('Samsung Galaxy', 'Android', '128GB');
  hp.tampilkanSpesifikasi();
  hp.telepon();
  hp.bukaAplikasi('Instagram');
}

// Parent class (superclass)
class Hewan {
  String nama;

  Hewan(this.nama);

  void bersuara() {
    print('$nama mengeluarkan suara');
  }
}

// Child class (subclass) - Kucing
class Kucing extends Hewan {
  Kucing(String nama) : super(nama);

  // Override method dari parent
  @override
  void bersuara() {
    print('$nama: Meong meong! 🐱');
  }
}

// Child class (subclass) - Anjing
class Anjing extends Hewan {
  Anjing(String nama) : super(nama);

  // Override method dari parent
  @override
  void bersuara() {
    print('$nama: Guk guk! 🐶');
  }
}

// Child class dengan property tambahan
class Burung extends Hewan {
  String warna;

  Burung(String nama, this.warna) : super(nama);

  void tampilkanInfo() {
    print('Nama: $nama, Warna: $warna');
  }

  @override
  void bersuara() {
    print('$nama: Cuit cuit! 🐦');
  }

  void terbang() {
    print('$nama sedang terbang!');
  }
}

// Parent class untuk contoh 3
class Orang {
  String nama;
  int umur;

  Orang(this.nama, this.umur);

  void perkenalan() {
    print('Halo, nama saya $nama, umur $umur tahun');
  }
}

// Child class - Mahasiswa
class Mahasiswa extends Orang {
  String jurusan;

  Mahasiswa(String nama, int umur, this.jurusan) : super(nama, umur);

  @override
  void perkenalan() {
    super.perkenalan(); // Memanggil method parent
    print('Saya mahasiswa jurusan $jurusan');
  }

  void belajar() {
    print('$nama sedang belajar');
  }
}

// Child class - Dosen
class Dosen extends Orang {
  String mataKuliah;

  Dosen(String nama, int umur, this.mataKuliah) : super(nama, umur);

  @override
  void perkenalan() {
    super.perkenalan();
    print('Saya dosen mata kuliah $mataKuliah');
  }

  void mengajar() {
    print('$nama sedang mengajar $mataKuliah');
  }
}

// Multilevel Inheritance
class Elektronik {
  String merk;

  Elektronik(this.merk);

  void nyalakan() {
    print('$merk dinyalakan');
  }
}

class HandPhone extends Elektronik {
  String sistem;

  HandPhone(String merk, this.sistem) : super(merk);

  void telepon() {
    print('Melakukan panggilan dari $merk');
  }
}

class Smartphone extends HandPhone {
  String kapasitasMemori;

  Smartphone(String merk, String sistem, this.kapasitasMemori)
    : super(merk, sistem);

  void tampilkanSpesifikasi() {
    print('Merk: $merk');
    print('Sistem: $sistem');
    print('Memory: $kapasitasMemori');
  }

  void bukaAplikasi(String namaApp) {
    print('Membuka aplikasi $namaApp di $merk');
  }
}
