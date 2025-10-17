// LATIHAN 16: Exception Handling
// Belajar tentang try-catch, throw, dan custom exceptions

void main() {
  print('=== EXCEPTION HANDLING ===\n');

  // Contoh 1: Try-Catch dasar
  print('--- CONTOH 1: TRY-CATCH DASAR ---');
  try {
    int hasil = 10 ~/ 0; // Pembagian dengan 0
    print('Hasil: $hasil');
  } catch (e) {
    print('❌ Error terjadi: $e');
  }

  // Contoh 2: Try-Catch dengan tipe spesifik
  print('\n--- CONTOH 2: CATCH TIPE SPESIFIK ---');
  try {
    List<int> list = [1, 2, 3];
    print(list[10]); // Index out of range
  } on RangeError {
    print('❌ Error: Index di luar jangkauan!');
  } catch (e) {
    print('❌ Error lain: $e');
  }

  // Contoh 3: Try-Catch-Finally
  print('\n--- CONTOH 3: TRY-CATCH-FINALLY ---');
  try {
    print('Membuka file...');
    throw Exception('File tidak ditemukan!');
  } catch (e) {
    print('❌ Error: $e');
  } finally {
    print('✓ Finally: Menutup file (selalu dijalankan)');
  }

  // Contoh 4: Throw exception
  print('\n--- CONTOH 4: THROW EXCEPTION ---');
  cekUmur(15);
  cekUmur(20);

  // Contoh 5: Multiple catch
  print('\n--- CONTOH 5: MULTIPLE CATCH ---');
  bukaFile('data.txt');
  bukaFile('');
  bukaFile('virus.exe');

  // Contoh 6: Rethrow
  print('\n--- CONTOH 6: RETHROW ---');
  try {
    prosesDataDenganRethrow();
  } catch (e) {
    print('❌ Error tertangkap di main: $e');
  }

  // Contoh 7: Custom Exception
  print('\n--- CONTOH 7: CUSTOM EXCEPTION ---');
  validasiTransfer(-5000);
  validasiTransfer(15000);

  // Contoh 8: Stack trace
  print('\n--- CONTOH 8: STACK TRACE ---');
  try {
    fungsiA();
  } catch (e, stackTrace) {
    print('❌ Error: $e');
    print('Stack trace:');
    print(stackTrace);
  }
}

// Contoh 4: Function yang throw exception
void cekUmur(int umur) {
  try {
    if (umur < 17) {
      throw Exception('Umur kurang dari 17 tahun!');
    }
    print('✓ Umur $umur: Boleh buat KTP');
  } catch (e) {
    print('❌ Umur $umur: $e');
  }
}

// Contoh 5: Multiple catch dengan tipe berbeda
void bukaFile(String namaFile) {
  try {
    if (namaFile.isEmpty) {
      throw FormatException('Nama file kosong!');
    }
    if (namaFile.contains('virus')) {
      throw StateError('File berbahaya terdeteksi!');
    }
    print('✓ File "$namaFile" berhasil dibuka');
  } on FormatException catch (e) {
    print('❌ Format Error: ${e.message}');
  } on StateError catch (e) {
    print('❌ State Error: ${e.message}');
  } catch (e) {
    print('❌ Unknown Error: $e');
  }
}

// Contoh 6: Rethrow exception
void prosesDataDenganRethrow() {
  try {
    validasiData();
  } catch (e) {
    print('❌ Error di prosesDataDenganRethrow: $e');
    print('⚠️  Melempar ulang exception...');
    rethrow; // Lempar ulang ke pemanggil
  }
}

void validasiData() {
  throw Exception('Data tidak valid!');
}

// Contoh 7: Custom Exception
void validasiTransfer(double jumlah) {
  try {
    if (jumlah <= 0) {
      throw TransferException(
        'Jumlah transfer harus lebih dari 0',
        'INVALID_AMOUNT',
      );
    }
    if (jumlah > 10000) {
      throw TransferException('Jumlah melebihi limit harian', 'LIMIT_EXCEEDED');
    }
    print('✓ Transfer Rp$jumlah berhasil!');
  } on TransferException catch (e) {
    print('❌ Transfer gagal: ${e.message} (Code: ${e.errorCode})');
  }
}

// Custom Exception class
class TransferException implements Exception {
  final String message;
  final String errorCode;

  TransferException(this.message, this.errorCode);

  @override
  String toString() => 'TransferException: $message (Code: $errorCode)';
}

// Contoh 8: Stack trace
void fungsiA() {
  fungsiB();
}

void fungsiB() {
  fungsiC();
}

void fungsiC() {
  throw Exception('Error di fungsi C!');
}
