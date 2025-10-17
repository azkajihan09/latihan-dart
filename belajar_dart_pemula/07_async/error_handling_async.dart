// LATIHAN 15: Error Handling dalam Async
// Belajar menangani error dalam operasi asynchronous

void main() async {
  print('=== ERROR HANDLING ASYNC ===\n');

  // Contoh 1: Try-Catch dalam async
  print('--- CONTOH 1: TRY-CATCH ASYNC ---');
  await contohTryCatchAsync();

  // Contoh 2: Future.catchError()
  print('\n--- CONTOH 2: FUTURE.CATCHERROR ---');
  await contohCatchError();

  // Contoh 3: onError parameter
  print('\n--- CONTOH 3: ONERROR PARAMETER ---');
  await contohOnError();

  // Contoh 4: Multiple error handling
  print('\n--- CONTOH 4: MULTIPLE ERROR HANDLING ---');
  await contohMultipleError();

  // Contoh 5: Timeout handling
  print('\n--- CONTOH 5: TIMEOUT HANDLING ---');
  await contohTimeout();

  print('\n=== SELESAI ===');
}

// Contoh 1: Try-Catch dalam async function
Future<void> contohTryCatchAsync() async {
  try {
    print('Mencoba mengambil data...');
    String data = await fetchDataYangGagal();
    print('Data: $data');
  } catch (e) {
    print('❌ Error tertangkap: $e');
  } finally {
    print('✓ Blok finally selalu dijalankan');
  }
}

Future<String> fetchDataYangGagal() async {
  await Future.delayed(Duration(seconds: 1));
  throw Exception('Koneksi ke server gagal!');
}

// Contoh 2: catchError
Future<void> contohCatchError() async {
  ambilDataDariAPI()
      .then((data) {
        print('✓ Data berhasil: $data');
      })
      .catchError((error) {
        print('❌ Error: $error');
      })
      .whenComplete(() {
        print('✓ Operasi selesai');
      });

  await Future.delayed(Duration(seconds: 2));
}

Future<String> ambilDataDariAPI() async {
  await Future.delayed(Duration(seconds: 1));
  throw 'Server tidak merespon';
}

// Contoh 3: onError parameter
Future<void> contohOnError() async {
  await prosesData().then(
    (result) => print('✓ Berhasil: $result'),
    onError: (error) => print('❌ Error: $error'),
  );
}

Future<String> prosesData() async {
  await Future.delayed(Duration(seconds: 1));
  throw 'Data tidak valid';
}

// Contoh 4: Multiple error types
Future<void> contohMultipleError() async {
  try {
    await operasiBerisiko(1); // Sukses
    await operasiBerisiko(2); // Format error
    await operasiBerisiko(3); // State error
  } on FormatException catch (e) {
    print('❌ Format Error: ${e.message}');
  } on StateError catch (e) {
    print('❌ State Error: ${e.message}');
  } catch (e) {
    print('❌ Unknown Error: $e');
  }
}

Future<void> operasiBerisiko(int tipe) async {
  await Future.delayed(Duration(milliseconds: 500));

  if (tipe == 1) {
    print('✓ Operasi berhasil');
  } else if (tipe == 2) {
    throw FormatException('Format data tidak sesuai');
  } else {
    throw StateError('State aplikasi tidak valid');
  }
}

// Contoh 5: Timeout
Future<void> contohTimeout() async {
  try {
    print('Mencoba dengan timeout 2 detik...');
    String result = await fetchDataLambat().timeout(
      Duration(seconds: 2),
      onTimeout: () {
        throw TimeoutException('Operasi timeout!');
      },
    );
    print('✓ Berhasil: $result');
  } on TimeoutException catch (e) {
    print('❌ Timeout: ${e.message}');
  } catch (e) {
    print('❌ Error: $e');
  }

  // Contoh dengan data yang cepat
  try {
    print('\nMencoba operasi cepat...');
    String result = await fetchDataCepat().timeout(Duration(seconds: 2));
    print('✓ Berhasil: $result');
  } catch (e) {
    print('❌ Error: $e');
  }
}

Future<String> fetchDataLambat() async {
  await Future.delayed(Duration(seconds: 5)); // Lebih lama dari timeout
  return 'Data lambat';
}

Future<String> fetchDataCepat() async {
  await Future.delayed(Duration(milliseconds: 500));
  return 'Data cepat';
}

class TimeoutException implements Exception {
  final String message;
  TimeoutException(this.message);

  @override
  String toString() => message;
}
