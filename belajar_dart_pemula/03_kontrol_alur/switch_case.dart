// LATIHAN 5: Switch Statement
// Belajar pengkondisian dengan switch-case

void main() {
  // Contoh 1: Switch sederhana
  print('=== CONTOH 1: SWITCH HARI ===');
  int hari = 3;

  switch (hari) {
    case 1:
      print('Senin');
      break;
    case 2:
      print('Selasa');
      break;
    case 3:
      print('Rabu');
      break;
    case 4:
      print('Kamis');
      break;
    case 5:
      print('Jumat');
      break;
    case 6:
      print('Sabtu');
      break;
    case 7:
      print('Minggu');
      break;
    default:
      print('Hari tidak valid');
  }

  // Contoh 2: Switch dengan String
  print('\n=== CONTOH 2: SWITCH BUAH ===');
  String buah = 'apel';

  switch (buah) {
    case 'apel':
      print('Buah apel berwarna merah');
      break;
    case 'pisang':
      print('Buah pisang berwarna kuning');
      break;
    case 'jeruk':
      print('Buah jeruk berwarna orange');
      break;
    default:
      print('Buah tidak dikenali');
  }

  // Contoh 3: Switch untuk kategori nilai
  print('\n=== CONTOH 3: SWITCH GRADE ===');
  String grade = 'B';

  switch (grade) {
    case 'A':
      print('Sangat Baik! Pertahankan!');
      break;
    case 'B':
      print('Baik! Tingkatkan lagi!');
      break;
    case 'C':
      print('Cukup, perlu belajar lebih giat');
      break;
    case 'D':
      print('Kurang, harus belajar lebih keras');
      break;
    case 'E':
      print('Gagal, jangan menyerah!');
      break;
    default:
      print('Grade tidak valid');
  }
}
