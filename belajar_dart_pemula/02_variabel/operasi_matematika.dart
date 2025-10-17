// LATIHAN 3: Operasi Matematika
// Belajar operator matematika dasar

void main() {
  int a = 10;
  int b = 3;

  // Operasi dasar
  print('=== OPERASI MATEMATIKA ===');
  print('a = $a, b = $b');
  print('Penjumlahan: $a + $b = ${a + b}');
  print('Pengurangan: $a - $b = ${a - b}');
  print('Perkalian: $a * $b = ${a * b}');
  print('Pembagian: $a / $b = ${a / b}');
  print('Pembagian Bulat: $a ~/ $b = ${a ~/ b}');
  print('Sisa Bagi (Modulo): $a % $b = ${a % b}');

  // Increment dan Decrement
  print('\n=== INCREMENT & DECREMENT ===');
  int x = 5;
  print('x awal = $x');
  x++; // x = x + 1
  print('Setelah x++: $x');
  x--; // x = x - 1
  print('Setelah x--: $x');

  // Operasi gabungan
  print('\n=== OPERASI GABUNGAN ===');
  int y = 10;
  print('y awal = $y');
  y += 5; // y = y + 5
  print('y += 5: $y');
  y -= 3; // y = y - 3
  print('y -= 3: $y');
  y *= 2; // y = y * 2
  print('y *= 2: $y');
  y ~/= 4; // y = y ~/ 4
  print('y ~/= 4: $y');
}
