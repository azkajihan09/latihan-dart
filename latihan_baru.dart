import 'dart:io';

class Expense {
  String description;
  double amount;
  String category;
  DateTime date;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });

  @override
  String toString() {
    return '$description - \\${amount.toStringAsFixed(2)}';
  }
}

void main() {
  List<Expense> expenses = [];

  while (true) {
    print('1. Tambah Pengeluaran');
    print('2. Lihat Semua Pengeluaran');
    print('3. Hitung Total Pengeluaran');
    print('4. Keluar');
    stdout.write('Pilih opsi: ');
    String? choice = stdin.readLineSync();

    if (choice == '1') {
      stdout.write('Masukkan deskripsi: ');
      String? description = stdin.readLineSync();

      stdout.write('Masukkan jumlah: ');
      double? amount = double.tryParse(stdin.readLineSync() ?? '');

      stdout.write('Masukkan kategori: ');
      String? category = stdin.readLineSync();

      if (description != null && amount != null && category != null) {
        expenses.add(Expense(
          description: description,
          amount: amount,
          category: category,
          date: DateTime.now(),
        ));
        print('Pengeluaran berhasil ditambahkan!\n');
      } else {
        print('Input tidak valid. Coba lagi.\n');
      }
    } else if (choice == '2') {
      if (expenses.isEmpty) {
        print('Belum ada pengeluaran.\n');
      } else {
        print('Daftar Pengeluaran:');
        for (var expense in expenses) {
          print(expense);
        }
        print('');
      }
    } else if (choice == '3') {
      double total = expenses.fold(0, (sum, expense) => sum + expense.amount);
      print('Total Pengeluaran: \\${total.toStringAsFixed(2)}\n');
    } else if (choice == '4') {
      print('Keluar dari program.');
      break;
    } else {
      print('Pilihan tidak valid. Coba lagi.\n');
    }
  }
}