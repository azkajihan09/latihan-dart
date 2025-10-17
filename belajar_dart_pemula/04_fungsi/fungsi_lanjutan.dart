// LATIHAN 8: Fungsi Lanjutan
// Arrow function, anonymous function, dan higher-order function

void main() {
  // Contoh 1: Arrow Function (untuk fungsi satu baris)
  print('=== CONTOH 1: ARROW FUNCTION ===');
  int hasilKali = kali(6, 7);
  print('6 x 7 = $hasilKali');

  double hasilBagi = bagi(10, 2);
  print('10 / 2 = $hasilBagi');

  // Contoh 2: Anonymous Function
  print('\n=== CONTOH 2: ANONYMOUS FUNCTION ===');
  var angkaList = [1, 2, 3, 4, 5];
  print('Angka asli: $angkaList');

  angkaList.forEach((angka) {
    print('Angka x 2 = ${angka * 2}');
  });

  // Contoh 3: Function sebagai variable
  print('\n=== CONTOH 3: FUNCTION SEBAGAI VARIABLE ===');
  var sapaUser = (String nama) {
    return 'Halo, $nama!';
  };
  print(sapaUser('Budi'));
  print(sapaUser('Ani'));

  // Contoh 4: Higher-Order Function
  print('\n=== CONTOH 4: HIGHER-ORDER FUNCTION ===');
  lakukanOperasi(10, 5, tambah2);
  lakukanOperasi(10, 5, kurang2);
  lakukanOperasi(10, 5, kali2);

  // Contoh 5: Return function dari function
  print('\n=== CONTOH 5: FUNCTION RETURN FUNCTION ===');
  var pengaliDua = buatPengali(2);
  var pengaliTiga = buatPengali(3);

  print('5 x 2 = ${pengaliDua(5)}');
  print('5 x 3 = ${pengaliTiga(5)}');

  // Contoh 6: Closure
  print('\n=== CONTOH 6: CLOSURE ===');
  var counter = buatCounter();
  print('Counter: ${counter()}'); // 1
  print('Counter: ${counter()}'); // 2
  print('Counter: ${counter()}'); // 3
}

// Arrow function untuk perkalian
int kali(int a, int b) => a * b;

// Arrow function untuk pembagian
double bagi(double a, double b) => a / b;

// Function untuk higher-order function
int tambah2(int a, int b) {
  return a + b;
}

int kurang2(int a, int b) {
  return a - b;
}

int kali2(int a, int b) {
  return a * b;
}

// Higher-order function: menerima function sebagai parameter
void lakukanOperasi(int a, int b, Function operasi) {
  int hasil = operasi(a, b);
  print('Hasil: $hasil');
}

// Function yang return function
Function buatPengali(int pengali) {
  return (int nilai) => nilai * pengali;
}

// Closure: function yang mengingat variabel di scope-nya
Function buatCounter() {
  int count = 0;
  return () {
    count++;
    return count;
  };
}
