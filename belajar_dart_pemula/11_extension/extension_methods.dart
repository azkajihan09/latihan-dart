// LATIHAN 22: Extension Methods
// Belajar menambahkan method baru ke class yang sudah ada

import 'dart:math';

void main() {
  print('=== EXTENSION METHODS ===\n');

  // Contoh 1: Extension pada String
  print('--- CONTOH 1: STRING EXTENSION ---');
  String nama = 'budi santoso';
  print('Original: $nama');
  print('Capitalize: ${nama.capitalize()}');
  print('Title case: ${nama.toTitleCase()}');
  print('Reverse: ${nama.reverse()}');
  print('Is email? ${nama.isEmail()}');
  print('Is email? ${"budi@email.com".isEmail()}');

  // Contoh 2: Extension pada int
  print('\n--- CONTOH 2: INT EXTENSION ---');
  int angka = 5;
  print('$angka!: ${angka.factorial()}');
  print('$angka squared: ${angka.squared()}');
  print('$angka cubed: ${angka.cubed()}');
  print('Is $angka even? ${angka.isEven}');
  print('Is $angka prime? ${angka.isPrime()}');

  // Contoh 3: Extension pada List
  print('\n--- CONTOH 3: LIST EXTENSION ---');
  List<int> numbers = [1, 2, 3, 4, 5];
  print('List: $numbers');
  print('Sum: ${numbers.sum()}');
  print('Average: ${numbers.average()}');
  print('Second: ${numbers.secondOrNull()}');

  List<String> names = ['Budi', 'Ani', 'Citra'];
  print('\nNames: $names');
  print('Join with dash: ${names.joinWith("-")}');

  // Contoh 4: Extension pada DateTime
  print('\n--- CONTOH 4: DATETIME EXTENSION ---');
  DateTime now = DateTime.now();
  print('Now: $now');
  print('Formatted: ${now.formatted()}');
  print('Is today? ${now.isToday()}');
  print('Is weekend? ${now.isWeekend()}');

  DateTime tomorrow = now.addDays(1);
  print('\nTomorrow: ${tomorrow.formatted()}');
  print('Days until tomorrow: ${now.daysUntil(tomorrow)}');

  // Contoh 5: Extension dengan generic
  print('\n--- CONTOH 5: GENERIC EXTENSION ---');
  print('Is 5 between 1 and 10? ${5.isBetween(1, 10)}');
  print('Is 15 between 1 and 10? ${15.isBetween(1, 10)}');
  print('Is "b" between "a" and "c"? ${"b".isBetween("a", "c")}');

  // Contoh 6: Extension pada double
  print('\n--- CONTOH 6: DOUBLE EXTENSION ---');
  double price = 15000.5;
  print('Price: $price');
  print('As currency: ${price.toCurrency()}');
  print('Rounded to 2 decimals: ${price.roundToDecimals(2)}');

  // Contoh 7: Extension getter
  print('\n--- CONTOH 7: EXTENSION GETTERS ---');
  String text = 'Hello World';
  print('Text: $text');
  print('Word count: ${text.wordCount}');
  print('Character count (no space): ${text.characterCount}');

  // Contoh 8: Extension operator
  print('\n--- CONTOH 8: MAP EXTENSION ---');
  Map<String, int> scores = {'Budi': 85, 'Ani': 92};
  print('Scores: $scores');
  print('Has key "Budi"? ${scores.hasKey("Budi")}');
  print('Get with default: ${scores.getOrDefault("Citra", 0)}');
}

// ===== CONTOH 1: String Extension =====

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }

  String toTitleCase() {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize()).join(' ');
  }

  String reverse() {
    return split('').reversed.join('');
  }

  bool isEmail() {
    return contains('@') && contains('.');
  }
}

// ===== CONTOH 2: Int Extension =====

extension IntExtension on int {
  int factorial() {
    if (this <= 1) return 1;
    return this * (this - 1).factorial();
  }

  int squared() {
    return this * this;
  }

  int cubed() {
    return this * this * this;
  }

  bool isPrime() {
    if (this < 2) return false;
    for (int i = 2; i <= this ~/ 2; i++) {
      if (this % i == 0) return false;
    }
    return true;
  }
}

// ===== CONTOH 3: List Extension =====

extension ListIntExtension on List<int> {
  int sum() {
    return fold(0, (prev, element) => prev + element);
  }

  double average() {
    if (isEmpty) return 0;
    return sum() / length;
  }
}

extension ListExtension<T> on List<T> {
  T? secondOrNull() {
    if (length < 2) return null;
    return this[1];
  }

  String joinWith(String separator) {
    return join(separator);
  }
}

// ===== CONTOH 4: DateTime Extension =====

extension DateTimeExtension on DateTime {
  String formatted() {
    return '$day-$month-$year';
  }

  bool isToday() {
    DateTime now = DateTime.now();
    return day == now.day && month == now.month && year == now.year;
  }

  bool isWeekend() {
    return weekday == DateTime.saturday || weekday == DateTime.sunday;
  }

  DateTime addDays(int days) {
    return add(Duration(days: days));
  }

  int daysUntil(DateTime other) {
    return other.difference(this).inDays;
  }
}

// ===== CONTOH 5: Generic Extension =====

extension ComparableExtension<T extends Comparable> on T {
  bool isBetween(T min, T max) {
    return compareTo(min) >= 0 && compareTo(max) <= 0;
  }
}

// ===== CONTOH 6: Double Extension =====

extension DoubleExtension on double {
  String toCurrency() {
    return 'Rp ${toStringAsFixed(2)}';
  }

  double roundToDecimals(int decimals) {
    num mod = pow(10, decimals);
    return ((this * mod).round() / mod);
  }
}

// ===== CONTOH 7: Extension Getters =====

extension StringGetterExtension on String {
  int get wordCount => split(' ').length;

  int get characterCount => replaceAll(' ', '').length;
}

// ===== CONTOH 8: Map Extension =====

extension MapExtension<K, V> on Map<K, V> {
  bool hasKey(K key) {
    return containsKey(key);
  }

  V getOrDefault(K key, V defaultValue) {
    return this[key] ?? defaultValue;
  }
}
