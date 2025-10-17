// LATIHAN 4: If-Else Statement
// Belajar pengkondisian dengan if-else

void main() {
  // Contoh 1: If sederhana
  print('=== CONTOH 1: IF SEDERHANA ===');
  int nilai = 75;
  if (nilai >= 70) {
    print('Selamat! Anda lulus!');
  }

  // Contoh 2: If-Else
  print('\n=== CONTOH 2: IF-ELSE ===');
  int umur = 17;
  if (umur >= 18) {
    print('Anda sudah dewasa');
  } else {
    print('Anda masih di bawah umur');
  }

  // Contoh 3: If-Else If-Else
  print('\n=== CONTOH 3: IF-ELSE IF-ELSE ===');
  int score = 85;
  if (score >= 90) {
    print('Grade: A (Sangat Baik)');
  } else if (score >= 80) {
    print('Grade: B (Baik)');
  } else if (score >= 70) {
    print('Grade: C (Cukup)');
  } else if (score >= 60) {
    print('Grade: D (Kurang)');
  } else {
    print('Grade: E (Gagal)');
  }

  // Contoh 4: Operator Perbandingan
  print('\n=== CONTOH 4: OPERATOR PERBANDINGAN ===');
  int a = 10;
  int b = 20;
  print('a = $a, b = $b');
  print('a == b: ${a == b}'); // sama dengan
  print('a != b: ${a != b}'); // tidak sama dengan
  print('a > b: ${a > b}'); // lebih besar
  print('a < b: ${a < b}'); // lebih kecil
  print('a >= b: ${a >= b}'); // lebih besar sama dengan
  print('a <= b: ${a <= b}'); // lebih kecil sama dengan

  // Contoh 5: Operator Logika
  print('\n=== CONTOH 5: OPERATOR LOGIKA ===');
  bool punya_sim = true;
  bool umur_cukup = true;

  // AND (&&) - kedua kondisi harus benar
  if (punya_sim && umur_cukup) {
    print('Boleh mengemudi');
  }

  // OR (||) - salah satu kondisi benar
  bool hujan = false;
  bool mendung = true;
  if (hujan || mendung) {
    print('Bawa payung!');
  }

  // NOT (!) - membalik kondisi
  bool tidur = false;
  if (!tidur) {
    print('Masih terjaga');
  }
}
