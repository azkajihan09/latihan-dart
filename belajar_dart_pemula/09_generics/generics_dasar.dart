// LATIHAN 18: Generics
// Belajar tentang generic types untuk membuat kode yang reusable

void main() {
  print('=== GENERICS ===\n');

  // Contoh 1: Generic Class - Box
  print('--- CONTOH 1: GENERIC CLASS ---');
  Box<int> boxAngka = Box(42);
  print('Box berisi angka: ${boxAngka.getValue()}');

  Box<String> boxString = Box('Hello Dart!');
  print('Box berisi string: ${boxString.getValue()}');

  Box<bool> boxBool = Box(true);
  print('Box berisi boolean: ${boxBool.getValue()}');

  // Contoh 2: Generic List
  print('\n--- CONTOH 2: GENERIC LIST ---');
  List<int> angkaList = [1, 2, 3, 4, 5];
  print('Integer list: $angkaList');

  List<String> namaList = ['Budi', 'Ani', 'Citra'];
  print('String list: $namaList');

  // Contoh 3: Generic Functions
  print('\n--- CONTOH 3: GENERIC FUNCTIONS ---');
  print('Cetak int: ${cetakTipe(100)}');
  print('Cetak string: ${cetakTipe("Hello")}');
  print('Cetak double: ${cetakTipe(3.14)}');

  // Swap values
  print('\nSebelum swap:');
  int a = 10, b = 20;
  print('a = $a, b = $b');

  var swapped = swap(a, b);
  print('Setelah swap:');
  print('a = ${swapped.$1}, b = ${swapped.$2}');

  // Contoh 4: Generic dengan constraint
  print('\n--- CONTOH 4: GENERIC DENGAN CONSTRAINT ---');
  Calculator<int> calcInt = Calculator(10, 5);
  print('Int: 10 + 5 = ${calcInt.tambah()}');

  Calculator<double> calcDouble = Calculator(10.5, 3.2);
  print('Double: 10.5 + 3.2 = ${calcDouble.tambah()}');

  // Contoh 5: Generic Collection class
  print('\n--- CONTOH 5: GENERIC COLLECTION ---');
  Stack<String> stackString = Stack();
  stackString.push('A');
  stackString.push('B');
  stackString.push('C');
  print('Stack: ${stackString.items}');
  print('Pop: ${stackString.pop()}');
  print('Stack sekarang: ${stackString.items}');

  Stack<int> stackInt = Stack();
  stackInt.push(1);
  stackInt.push(2);
  stackInt.push(3);
  print('\nStack angka: ${stackInt.items}');
  print('Peek: ${stackInt.peek()}');

  // Contoh 6: Pair class
  print('\n--- CONTOH 6: PAIR CLASS ---');
  Pair<String, int> person = Pair('Budi', 25);
  print('Nama: ${person.first}, Umur: ${person.second}');

  Pair<int, String> idName = Pair(101, 'Ani');
  print('ID: ${idName.first}, Nama: ${idName.second}');

  // Contoh 7: Generic Repository pattern
  print('\n--- CONTOH 7: REPOSITORY PATTERN ---');
  Repository<User> userRepo = Repository();
  userRepo.add(User(1, 'Budi'));
  userRepo.add(User(2, 'Ani'));
  userRepo.add(User(3, 'Citra'));

  print('Total users: ${userRepo.count()}');
  print('Semua users:');
  userRepo.getAll().forEach((user) => print('  - ${user.name}'));

  User? user = userRepo.getById(2);
  print('User dengan ID 2: ${user?.name}');
}

// ===== CONTOH 1: Generic Class =====

class Box<T> {
  T value;

  Box(this.value);

  T getValue() => value;

  void setValue(T newValue) {
    value = newValue;
  }
}

// ===== CONTOH 3: Generic Functions =====

T cetakTipe<T>(T value) {
  print('Tipe: ${value.runtimeType}, Nilai: $value');
  return value;
}

(T, T) swap<T>(T a, T b) {
  return (b, a);
}

// ===== CONTOH 4: Generic dengan Constraint =====

// T harus extends num (int atau double)
class Calculator<T extends num> {
  T a;
  T b;

  Calculator(this.a, this.b);

  num tambah() => a + b;
  num kurang() => a - b;
  num kali() => a * b;
  num bagi() => a / b;
}

// ===== CONTOH 5: Generic Stack =====

class Stack<T> {
  final List<T> _items = [];

  void push(T item) {
    _items.add(item);
  }

  T? pop() {
    if (_items.isEmpty) return null;
    return _items.removeLast();
  }

  T? peek() {
    if (_items.isEmpty) return null;
    return _items.last;
  }

  bool get isEmpty => _items.isEmpty;
  int get length => _items.length;
  List<T> get items => _items;
}

// ===== CONTOH 6: Pair Class =====

class Pair<F, S> {
  F first;
  S second;

  Pair(this.first, this.second);

  @override
  String toString() => 'Pair($first, $second)';
}

// ===== CONTOH 7: Repository Pattern =====

class User {
  int id;
  String name;

  User(this.id, this.name);
}

class Repository<T> {
  final List<T> _items = [];

  void add(T item) {
    _items.add(item);
  }

  void remove(T item) {
    _items.remove(item);
  }

  List<T> getAll() {
    return _items;
  }

  T? getById(int id) {
    for (var item in _items) {
      if (item is User && item.id == id) {
        return item;
      }
    }
    return null;
  }

  int count() {
    return _items.length;
  }

  void clear() {
    _items.clear();
  }
}
