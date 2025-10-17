# 🎯 Panduan Belajar Dart untuk Pemula hingga Expert

Selamat datang di panduan belajar Dart! Folder ini berisi latihan-latihan terstruktur dari level pemula hingga expert untuk membantu Anda menguasai pemrograman Dart.

## 📚 Struktur Pembelajaran

## 🟢 LEVEL PEMULA (Basic)

### 1️⃣ Dasar (01_dasar)
**File:** `hello_world.dart`
- Program pertama Anda
- Belajar sintaks dasar Dart
- Cara menggunakan `print()`
- Komentar dalam kode

**Cara menjalankan:**
```bash
dart run 01_dasar/hello_world.dart
```

---

### 2️⃣ Variabel dan Tipe Data (02_variabel)
**File 1:** `tipe_data.dart`
- String (teks)
- Integer (bilangan bulat)
- Double (bilangan desimal)
- Boolean (true/false)
- Dynamic & Var

**File 2:** `operasi_matematika.dart`
- Penjumlahan, pengurangan, perkalian, pembagian
- Increment & Decrement (++, --)
- Operasi gabungan (+=, -=, *=, /=)

**Cara menjalankan:**
```bash
dart run 02_variabel/tipe_data.dart
dart run 02_variabel/operasi_matematika.dart
```

---

### 3️⃣ Kontrol Alur (03_kontrol_alur)
**File 1:** `if_else.dart`
- If statement
- If-else
- If-else if-else
- Operator perbandingan (==, !=, >, <, >=, <=)
- Operator logika (&&, ||, !)

**File 2:** `switch_case.dart`
- Switch statement
- Case dan break
- Default case

**File 3:** `looping.dart`
- For loop
- While loop
- Do-while loop
- Break & Continue
- Nested loop

**Cara menjalankan:**
```bash
dart run 03_kontrol_alur/if_else.dart
dart run 03_kontrol_alur/switch_case.dart
dart run 03_kontrol_alur/looping.dart
```

---

### 4️⃣ Fungsi (04_fungsi)
**File 1:** `fungsi_dasar.dart`
- Membuat fungsi
- Parameter dan return value
- Optional parameter
- Named parameter
- Default parameter

**File 2:** `fungsi_lanjutan.dart`
- Arrow function (=>)
- Anonymous function
- Function sebagai variable
- Higher-order function
- Closure

**Cara menjalankan:**
```bash
dart run 04_fungsi/fungsi_dasar.dart
dart run 04_fungsi/fungsi_lanjutan.dart
```

---

### 5️⃣ Object-Oriented Programming (05_oop)
**File 1:** `class_object.dart`
- Membuat class
- Object dan instance
- Constructor
- Named constructor
- Getter dan Setter
- Private variable

**File 2:** `inheritance.dart`
- Pewarisan (inheritance)
- Parent dan child class
- Override method
- Super keyword
- Multilevel inheritance

**Cara menjalankan:**
```bash
dart run 05_oop/class_object.dart
dart run 05_oop/inheritance.dart
```

---

### 6️⃣ Collections (06_collections)
**File 1:** `list.dart`
- Membuat List
- Menambah, menghapus, mengubah elemen
- Loop pada List
- Method List (sort, contains, indexOf, dll)

**File 2:** `set.dart`
- Membuat Set (koleksi unik)
- Set operations (union, intersection, difference)
- Menghilangkan duplikat
- Loop pada Set

**File 3:** `map.dart`
- Membuat Map (key-value pairs)
- Menambah, mengubah, menghapus data
- Cek keberadaan key/value
- Loop pada Map
- Map dengan struktur kompleks

**Cara menjalankan:**
```bash
dart run 06_collections/list.dart
dart run 06_collections/set.dart
dart run 06_collections/map.dart
```

---

## � LEVEL EXPERT (Advanced)

### 7️⃣ Asynchronous Programming (07_async)
**File 1:** `future_async_await.dart`
- Future dasar
- Async/Await
- Future.then() dan catchError
- Parallel vs Sequential execution
- Future.wait()

**File 2:** `error_handling_async.dart`
- Try-Catch dalam async
- Future.catchError()
- onError parameter
- Timeout handling
- Multiple error types

**Cara menjalankan:**
```bash
dart run 07_async/future_async_await.dart
dart run 07_async/error_handling_async.dart
```

---

### 8️⃣ Error Handling (08_error_handling)
**File 1:** `exception_handling.dart`
- Try-Catch dasar
- Catch dengan tipe spesifik
- Try-Catch-Finally
- Throw exception
- Rethrow
- Stack trace

**File 2:** `custom_exceptions.dart`
- Membuat custom exception classes
- User validation exceptions
- Banking exceptions
- API response exceptions
- Product validation

**Cara menjalankan:**
```bash
dart run 08_error_handling/exception_handling.dart
dart run 08_error_handling/custom_exceptions.dart
```

---

### 9️⃣ Generics (09_generics)
**File 1:** `generics_dasar.dart`
- Generic class (Box<T>)
- Generic functions
- Generic dengan constraint (extends)
- Generic Stack dan Queue
- Pair class
- Repository pattern

**File 2:** `generics_advanced.dart`
- Multiple type parameters
- Generic Cache
- Generic Tree
- Generic dengan Comparable
- Either type (Success/Failure)
- Builder pattern
- Generic Queue

**Cara menjalankan:**
```bash
dart run 09_generics/generics_dasar.dart
dart run 09_generics/generics_advanced.dart
```

---

### 🔟 Mixins (10_mixins)
**File 1:** `mixins_dasar.dart`
- Mixin dasar
- Multiple mixins
- Mixin dengan properties
- Order of mixins
- Mixin sebagai template

**File 2:** `mixins_advanced.dart`
- Mixin dengan 'on' keyword
- Logging mixin
- Validation mixin
- Timestampable mixin
- Serializable mixin

**Cara menjalankan:**
```bash
dart run 10_mixins/mixins_dasar.dart
dart run 10_mixins/mixins_advanced.dart
```

---

### 1️⃣1️⃣ Extension Methods (11_extension)
**File:** `extension_methods.dart`
- Extension pada String (capitalize, reverse, isEmail)
- Extension pada int (factorial, squared, isPrime)
- Extension pada List (sum, average, joinWith)
- Extension pada DateTime (formatted, isToday, isWeekend)
- Extension dengan generic
- Extension pada double (toCurrency, roundToDecimals)
- Extension getters
- Extension pada Map

**Cara menjalankan:**
```bash
dart run 11_extension/extension_methods.dart
```

---

### 1️⃣2️⃣ Streams (12_streams)
**File 1:** `streams_dasar.dart`
- Stream sederhana
- Stream.listen()
- StreamController
- Broadcast Stream
- Stream transformations (map, where, take)
- Stream dari List/Iterable

**File 2:** `streams_advanced.dart`
- Custom stream generator (async*)
- Error handling dalam stream
- Pause/Resume stream
- Stream combination (merge)
- Real-world example (Chat Room)

**Cara menjalankan:**
```bash
dart run 12_streams/streams_dasar.dart
dart run 12_streams/streams_advanced.dart
```

---

### 1️⃣3️⃣ Dart Frog Server (13_dart_frog_server) 🐸
**Belajar membuat REST API dengan Dart Frog**

**File Panduan:**
- `README.md` - Dokumentasi lengkap dengan contoh
- `QUICK_START.md` - Panduan cepat untuk memulai
- `EXAMPLE_PROJECT.md` - Contoh project Blog API lengkap
- `LATIHAN.md` - Latihan dari pemula sampai advanced

**Topik yang Dipelajari:**
- Setup Dart Frog project
- Basic routing
- HTTP methods (GET, POST, PUT, DELETE)
- Dynamic routes dengan parameter
- Query parameters
- Middleware (logging, authentication)
- Error handling
- JSON response
- File upload
- Database integration
- Deployment

**Cara memulai:**
```bash
# Install Dart Frog CLI
dart pub global activate dart_frog_cli

# Buat project baru
dart_frog create my_server

# Jalankan development server
cd my_server
dart_frog dev
```

**Akses server:** http://localhost:8080

---

## �🚀 Cara Menggunakan

### Untuk Pemula:
1. **Mulai dari folder 01_dasar** dan pelajari secara berurutan hingga folder 06
2. **Baca kode dan komentar** di setiap file dengan teliti
3. **Jalankan kode** menggunakan command `dart run nama_file.dart`
4. **Eksperimen!** Ubah-ubah kode dan lihat hasilnya
5. **Praktik** dengan membuat program sederhana sendiri

### Untuk Level Expert:
1. **Pastikan sudah menguasai** konsep-konsep dasar (folder 01-06)
2. **Pelajari folder 07-12** untuk konsep advanced
3. **Fokus pada praktik** - buat project nyata menggunakan konsep yang dipelajari
4. **Kombinasikan konsep** - gunakan async, generics, mixins bersamaan
5. **Debug dan optimize** - pelajari cara menangani error dengan baik

## 💡 Tips Belajar

### Level Pemula:
- ✅ Jangan terburu-buru, pahami setiap konsep
- ✅ Ketik ulang kode, jangan copy-paste
- ✅ Coba modifikasi kode untuk eksperimen
- ✅ Buat catatan untuk konsep yang sulit
- ✅ Praktik membuat program sederhana sendiri

### Level Expert:
- ✅ Fokus pada pattern dan best practices
- ✅ Pelajari kapan menggunakan konsep tertentu
- ✅ Buat project kompleks untuk praktik
- ✅ Pelajari error handling dengan baik
- ✅ Optimalkan kode untuk performa dan readability

## 📊 Progress Tracking

### Basic (Pemula)
- [ ] ✅ Dasar (01_dasar)
- [ ] ✅ Variabel (02_variabel)
- [ ] ✅ Kontrol Alur (03_kontrol_alur)
- [ ] ✅ Fungsi (04_fungsi)
- [ ] ✅ OOP (05_oop)
- [ ] ✅ Collections (06_collections)

### Advanced (Expert)
- [ ] 🔥 Async Programming (07_async)
- [ ] 🔥 Error Handling (08_error_handling)
- [ ] 🔥 Generics (09_generics)
- [ ] 🔥 Mixins (10_mixins)
- [ ] 🔥 Extension Methods (11_extension)
- [ ] 🔥 Streams (12_streams)

### Backend Development
- [ ] 🐸 Dart Frog Server (13_dart_frog_server)

## 🔗 Resource Tambahan

- [Dokumentasi Dart Resmi](https://dart.dev/guides)
- [DartPad - Online Editor](https://dartpad.dev)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)

---

**Selamat Belajar! 🎉**

Jika ada pertanyaan atau kesulitan, jangan ragu untuk mencoba berbagai eksperimen dengan kode. Trial and error adalah cara terbaik untuk belajar!
