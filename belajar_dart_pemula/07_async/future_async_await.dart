// LATIHAN 14: Future dan Async-Await
// Belajar tentang pemrograman asynchronous

void main() async {
  print('=== PROGRAM DIMULAI ===\n');

  // Contoh 1: Future sederhana
  print('--- CONTOH 1: FUTURE SEDERHANA ---');
  ambilData();
  print('Kode ini dijalankan dulu (non-blocking)\n');

  await Future.delayed(Duration(seconds: 2)); // Tunggu agar contoh 1 selesai

  // Contoh 2: Menggunakan await
  print('--- CONTOH 2: MENGGUNAKAN AWAIT ---');
  String data = await ambilDataDenganAwait();
  print('Data diterima: $data\n');

  // Contoh 3: Multiple async operations
  print('--- CONTOH 3: MULTIPLE ASYNC ---');
  await lakukanBeberapaTugas();

  // Contoh 4: Future.then()
  print('\n--- CONTOH 4: FUTURE.THEN() ---');
  ambilNamaUser()
      .then((nama) {
        print('Selamat datang, $nama!');
        return nama.length;
      })
      .then((panjang) {
        print('Panjang nama: $panjang karakter');
      });

  await Future.delayed(Duration(seconds: 2));

  // Contoh 5: Simulasi API call
  print('\n--- CONTOH 5: SIMULASI API CALL ---');
  await fetchUserData();

  // Contoh 6: Parallel execution
  print('\n--- CONTOH 6: PARALLEL EXECUTION ---');
  await lakukanParallel();

  // Contoh 7: Future.wait untuk multiple futures
  print('\n--- CONTOH 7: FUTURE.WAIT ---');
  await jalankanBanyakFuture();

  print('\n=== PROGRAM SELESAI ===');
}

// Future sederhana
Future<void> ambilData() async {
  print('Memulai ambil data...');
  await Future.delayed(Duration(seconds: 1));
  print('Data berhasil diambil!');
}

// Future dengan return value
Future<String> ambilDataDenganAwait() async {
  print('Mengambil data dari server...');
  await Future.delayed(Duration(seconds: 1));
  return 'Data penting dari server';
}

// Multiple async operations
Future<void> lakukanBeberapaTugas() async {
  print('Tugas 1: Memulai...');
  await Future.delayed(Duration(milliseconds: 500));
  print('Tugas 1: Selesai ✓');

  print('Tugas 2: Memulai...');
  await Future.delayed(Duration(milliseconds: 500));
  print('Tugas 2: Selesai ✓');

  print('Tugas 3: Memulai...');
  await Future.delayed(Duration(milliseconds: 500));
  print('Tugas 3: Selesai ✓');
}

// Future.then() example
Future<String> ambilNamaUser() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Budi Santoso';
}

// Simulasi API call
Future<void> fetchUserData() async {
  print('Menghubungi API...');
  await Future.delayed(Duration(seconds: 1));

  Map<String, dynamic> userData = {
    'id': 1,
    'nama': 'Ani Wijaya',
    'email': 'ani@email.com',
    'umur': 25,
  };

  print('Data user berhasil diambil:');
  print('  - Nama: ${userData['nama']}');
  print('  - Email: ${userData['email']}');
  print('  - Umur: ${userData['umur']} tahun');
}

// Parallel execution
Future<void> lakukanParallel() async {
  print('Memulai 3 operasi secara parallel...');

  final stopwatch = Stopwatch()..start();

  // Sequential (satu per satu) - LAMBAT
  print('\nSequential (tunggu satu per satu):');
  await operasiLambat('A');
  await operasiLambat('B');
  await operasiLambat('C');
  print('Waktu sequential: ${stopwatch.elapsedMilliseconds}ms');

  stopwatch.reset();

  // Parallel (bersamaan) - CEPAT
  print('\nParallel (bersamaan):');
  await Future.wait([
    operasiLambat('X'),
    operasiLambat('Y'),
    operasiLambat('Z'),
  ]);
  print('Waktu parallel: ${stopwatch.elapsedMilliseconds}ms');
}

Future<void> operasiLambat(String nama) async {
  print('  Operasi $nama dimulai...');
  await Future.delayed(Duration(milliseconds: 300));
  print('  Operasi $nama selesai!');
}

// Future.wait example
Future<void> jalankanBanyakFuture() async {
  print('Menjalankan banyak future sekaligus...');

  // Jalankan semua future bersamaan dan tunggu sampai semua selesai
  List<String> results = await Future.wait([
    fetchData('Server 1', 500),
    fetchData('Server 2', 800),
    fetchData('Server 3', 300),
  ]);

  print('\nHasil dari semua server:');
  for (int i = 0; i < results.length; i++) {
    print('  ${i + 1}. ${results[i]}');
  }
}

Future<String> fetchData(String server, int delay) async {
  print('  Menghubungi $server...');
  await Future.delayed(Duration(milliseconds: delay));
  return 'Data dari $server';
}
