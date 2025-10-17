// LATIHAN 17: Custom Exceptions
// Belajar membuat custom exception classes

void main() {
  print('=== CUSTOM EXCEPTIONS ===\n');

  // Contoh 1: Validasi user
  print('--- CONTOH 1: USER VALIDATION ---');
  validasiUser('', 'password123');
  validasiUser('budi', '123');
  validasiUser('budi@email', 'Pass123!@#');

  // Contoh 2: Banking operations
  print('\n--- CONTOH 2: BANKING OPERATIONS ---');
  BankAccount akun = BankAccount('Budi', 1000000);
  akun.info();
  akun.tarik(500000);
  akun.tarik(800000); // Error: saldo tidak cukup
  akun.tarik(-100); // Error: jumlah invalid

  // Contoh 3: API Response handling
  print('\n--- CONTOH 3: API RESPONSE ---');
  prosesAPIResponse(200, 'Success');
  prosesAPIResponse(404, 'Not Found');
  prosesAPIResponse(500, 'Server Error');

  // Contoh 4: Product validation
  print('\n--- CONTOH 4: PRODUCT VALIDATION ---');
  try {
    Product produk1 = Product('Laptop', 5000000, 10);
    produk1.info();

    // ignore: unused_local_variable
    Product produk2 = Product('', 1000, 5); // Error: nama kosong
  } on ProductException catch (e) {
    print('❌ ${e.toString()}');
  }
}

// ===== CONTOH 1: User Validation Exceptions =====

class UserValidationException implements Exception {
  final String message;
  final String field;

  UserValidationException(this.message, this.field);

  @override
  String toString() => 'UserValidationException [$field]: $message';
}

void validasiUser(String username, String password) {
  try {
    if (username.isEmpty) {
      throw UserValidationException('Username tidak boleh kosong', 'username');
    }
    if (username.length < 5) {
      throw UserValidationException('Username minimal 5 karakter', 'username');
    }
    if (password.length < 8) {
      throw UserValidationException('Password minimal 8 karakter', 'password');
    }
    if (!password.contains(RegExp(r'[A-Z]'))) {
      throw UserValidationException(
        'Password harus ada huruf besar',
        'password',
      );
    }
    print('✓ User "$username" valid!');
  } on UserValidationException catch (e) {
    print('❌ Validasi gagal: ${e.message} (Field: ${e.field})');
  }
}

// ===== CONTOH 2: Banking Exceptions =====

class InsufficientBalanceException implements Exception {
  final double saldo;
  final double jumlahTarik;

  InsufficientBalanceException(this.saldo, this.jumlahTarik);

  @override
  String toString() =>
      'InsufficientBalanceException: Saldo tidak cukup (Saldo: Rp$saldo, Tarik: Rp$jumlahTarik)';
}

class InvalidAmountException implements Exception {
  final double jumlah;

  InvalidAmountException(this.jumlah);

  @override
  String toString() => 'InvalidAmountException: Jumlah tidak valid (Rp$jumlah)';
}

class BankAccount {
  String pemilik;
  double saldo;

  BankAccount(this.pemilik, this.saldo);

  void info() {
    print('Rekening: $pemilik, Saldo: Rp$saldo');
  }

  void tarik(double jumlah) {
    try {
      if (jumlah <= 0) {
        throw InvalidAmountException(jumlah);
      }
      if (jumlah > saldo) {
        throw InsufficientBalanceException(saldo, jumlah);
      }
      saldo -= jumlah;
      print('✓ Tarik Rp$jumlah berhasil. Saldo: Rp$saldo');
    } on InvalidAmountException catch (e) {
      print('❌ $e');
    } on InsufficientBalanceException catch (e) {
      print('❌ $e');
    }
  }
}

// ===== CONTOH 3: API Response Exceptions =====

class APIException implements Exception {
  final int statusCode;
  final String message;
  final DateTime timestamp;

  APIException(this.statusCode, this.message) : timestamp = DateTime.now();

  @override
  String toString() => 'APIException [$statusCode]: $message at $timestamp';
}

void prosesAPIResponse(int statusCode, String message) {
  try {
    if (statusCode == 200) {
      print('✓ API Success: $message');
      return;
    }
    throw APIException(statusCode, message);
  } on APIException catch (e) {
    if (e.statusCode >= 400 && e.statusCode < 500) {
      print('❌ Client Error: ${e.message} (${e.statusCode})');
    } else if (e.statusCode >= 500) {
      print('❌ Server Error: ${e.message} (${e.statusCode})');
    }
  }
}

// ===== CONTOH 4: Product Exceptions =====

class ProductException implements Exception {
  final String message;
  final String type;

  ProductException(this.message, this.type);

  @override
  String toString() => 'ProductException [$type]: $message';
}

class Product {
  String nama;
  double harga;
  int stok;

  Product(this.nama, this.harga, this.stok) {
    _validate();
  }

  void _validate() {
    if (nama.isEmpty) {
      throw ProductException('Nama produk tidak boleh kosong', 'INVALID_NAME');
    }
    if (harga <= 0) {
      throw ProductException('Harga harus lebih dari 0', 'INVALID_PRICE');
    }
    if (stok < 0) {
      throw ProductException('Stok tidak boleh negatif', 'INVALID_STOCK');
    }
  }

  void info() {
    print('Produk: $nama, Harga: Rp$harga, Stok: $stok');
  }
}
