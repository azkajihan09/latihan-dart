// LATIHAN 6: Looping (Perulangan)
// Belajar berbagai jenis loop: for, while, do-while

void main() {
  // Contoh 1: For Loop
  print('=== CONTOH 1: FOR LOOP ===');
  print('Menghitung 1 sampai 5:');
  for (int i = 1; i <= 5; i++) {
    print('Angka: $i');
  }

  // Contoh 2: For Loop dengan step
  print('\n=== CONTOH 2: FOR LOOP BILANGAN GENAP ===');
  print('Bilangan genap 2 sampai 10:');
  for (int i = 2; i <= 10; i += 2) {
    print(i);
  }

  // Contoh 3: For Loop menurun
  print('\n=== CONTOH 3: FOR LOOP MUNDUR ===');
  print('Hitung mundur dari 5:');
  for (int i = 5; i >= 1; i--) {
    print(i);
  }
  print('GO!');

  // Contoh 4: While Loop
  print('\n=== CONTOH 4: WHILE LOOP ===');
  int jumlah = 0;
  int counter = 1;
  while (counter <= 5) {
    jumlah += counter;
    print('Counter: $counter, Jumlah: $jumlah');
    counter++;
  }

  // Contoh 5: Do-While Loop
  print('\n=== CONTOH 5: DO-WHILE LOOP ===');
  int angka = 1;
  do {
    print('Angka: $angka');
    angka++;
  } while (angka <= 3);

  // Contoh 6: Break (keluar dari loop)
  print('\n=== CONTOH 6: BREAK ===');
  print('Mencari angka 7:');
  for (int i = 1; i <= 10; i++) {
    if (i == 7) {
      print('Angka 7 ditemukan!');
      break; // Keluar dari loop
    }
    print('Cek angka: $i');
  }

  // Contoh 7: Continue (lanjut ke iterasi berikutnya)
  print('\n=== CONTOH 7: CONTINUE ===');
  print('Bilangan ganjil 1 sampai 10:');
  for (int i = 1; i <= 10; i++) {
    if (i % 2 == 0) {
      continue; // Lewati bilangan genap
    }
    print(i);
  }

  // Contoh 8: Nested Loop (loop bersarang)
  print('\n=== CONTOH 8: NESTED LOOP ===');
  print('Tabel perkalian 3x3:');
  for (int i = 1; i <= 3; i++) {
    String baris = '';
    for (int j = 1; j <= 3; j++) {
      baris += '${i * j}\t';
    }
    print(baris);
  }
}
