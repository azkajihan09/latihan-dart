# 🔥 Dart Expert Level - Ringkasan Konsep

Panduan ringkas untuk topik-topik advanced dalam Dart.

---

## 🎯 07. Asynchronous Programming

### Konsep Utama:

- **Future**: Representasi nilai yang akan tersedia di masa depan
- **async/await**: Sintaks untuk menulis kode asynchronous yang mudah dibaca
- **Parallel vs Sequential**: Eksekusi bersamaan vs berurutan

### Kapan Digunakan:

- HTTP requests / API calls
- File I/O operations
- Database queries
- Operasi yang membutuhkan waktu lama

### Best Practices:

```dart
// ✅ GOOD: Menggunakan await
Future<void> getData() async {
  final data = await fetchFromAPI();
  print(data);
}

// ✅ GOOD: Parallel execution
await Future.wait([
  fetchUser(),
  fetchPosts(),
  fetchComments(),
]);

// ❌ BAD: Blocking main thread
fetchFromAPI().then((data) => print(data)); // Tanpa await
```

---

## 🎯 08. Error Handling

### Konsep Utama:

- **try-catch**: Menangkap dan menangani exception
- **Custom Exception**: Membuat exception sendiri untuk kasus spesifik
- **Rethrow**: Melempar ulang exception ke level atas

### Kapan Digunakan:

- Validasi input user
- Network requests
- File operations
- Business logic validation

### Best Practices:

```dart
// ✅ GOOD: Spesifik exception type
try {
  riskyOperation();
} on FormatException catch (e) {
  print('Format error: $e');
} on StateError catch (e) {
  print('State error: $e');
} catch (e) {
  print('Unknown error: $e');
}

// ✅ GOOD: Custom exception
class InvalidAgeException implements Exception {
  final int age;
  InvalidAgeException(this.age);
  
  @override
  String toString() => 'Age $age is invalid';
}

// ❌ BAD: Catch semua tanpa handling
try {
  riskyOperation();
} catch (e) {
  // Tidak melakukan apa-apa
}
```

---

## 🎯 09. Generics

### Konsep Utama:

- **Generic Class**: Class yang bisa bekerja dengan berbagai tipe
- **Generic Function**: Function yang type-safe namun fleksibel
- **Constraints**: Membatasi tipe yang bisa digunakan

### Kapan Digunakan:

- Collection classes (List, Set, Map, Stack, Queue)
- Repository pattern
- Cache implementation
- Utility functions

### Best Practices:

```dart
// ✅ GOOD: Generic dengan constraint
class Calculator<T extends num> {
  T add(T a, T b) => a + b as T;
}

// ✅ GOOD: Generic repository
class Repository<T> {
  List<T> getAll() { ... }
  T? getById(int id) { ... }
}

// ❌ BAD: Terlalu generic tanpa constraint
class Container<T> {
  T add(T a, T b) => a + b; // Error: operator + tidak ada di semua tipe
}
```

---

## 🎯 10. Mixins

### Konsep Utama:

- **Mixin**: Cara berbagi kode antar class tanpa inheritance
- **Multiple Mixins**: Class bisa menggunakan banyak mixin
- **on keyword**: Mixin yang hanya bisa digunakan pada class tertentu

### Kapan Digunakan:

- Shared functionality (Logging, Validation, Timestampable)
- Horizontal inheritance
- Menghindari deep inheritance hierarchy

### Best Practices:

```dart
// ✅ GOOD: Mixin untuk functionality yang bisa dibagi
mixin Logging {
  void log(String message) {
    print('[LOG] $message');
  }
}

mixin Timestampable {
  DateTime? createdAt;
  DateTime? updatedAt;
}

class User with Logging, Timestampable {
  // Dapat menggunakan log() dan timestamp properties
}

// ✅ GOOD: Mixin dengan constraint
mixin Electric on Vehicle {
  void charge() { ... }
}

// ❌ BAD: Mixin untuk inheritance
mixin Animal { // Seharusnya class, bukan mixin
  String name;
}
```

---

## 🎯 11. Extension Methods

### Konsep Utama:

- **Extension**: Menambah method ke class yang sudah ada tanpa memodifikasi
- **Extension Getter**: Property tambahan untuk existing class
- **Generic Extension**: Extension yang bekerja dengan berbagai tipe

### Kapan Digunakan:

- Menambah utility methods ke built-in types (String, int, List)
- Sintaks yang lebih readable
- Menghindari utility class

### Best Practices:

```dart
// ✅ GOOD: Extension untuk utility
extension StringExtension on String {
  String capitalize() {
    return this[0].toUpperCase() + substring(1);
  }
  
  bool get isEmail => contains('@') && contains('.');
}

// Penggunaan:
'hello'.capitalize(); // 'Hello'
'test@email.com'.isEmail; // true

// ✅ GOOD: Generic extension
extension ComparableExtension<T extends Comparable> on T {
  bool isBetween(T min, T max) {
    return compareTo(min) >= 0 && compareTo(max) <= 0;
  }
}

// ❌ BAD: Extension untuk complex logic
extension on String {
  Future<User> fetchUserFromDatabase() { ... } // Terlalu kompleks
}
```

---

## 🎯 12. Streams

### Konsep Utama:

- **Stream**: Sequence of asynchronous events
- **StreamController**: Mengelola stream manually
- **Broadcast Stream**: Stream dengan multiple listeners
- **Stream Transformations**: map, where, take, dll

### Kapan Digunakan:

- Real-time updates (chat, notifications)
- Event handling
- Data yang datang bertahap
- WebSocket connections

### Best Practices:

```dart
// ✅ GOOD: Single subscription stream
Stream<int> countStream() async* {
  for (int i = 0; i < 10; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}

// ✅ GOOD: Broadcast stream untuk multiple listeners
final controller = StreamController<String>.broadcast();
controller.stream.listen((data) => print('Listener 1: $data'));
controller.stream.listen((data) => print('Listener 2: $data'));

// ✅ GOOD: Stream transformation
stream
  .where((data) => data.isValid)
  .map((data) => data.toUpperCase())
  .listen((data) => print(data));

// ❌ BAD: Tidak close stream
final controller = StreamController();
// ... menggunakan stream
// Lupa: await controller.close();

// ❌ BAD: Multiple listeners pada single subscription
final stream = Stream.fromIterable([1, 2, 3]);
stream.listen(...); 
stream.listen(...); // Error!
```

---

## 📚 Kombinasi Konsep

Dalam aplikasi nyata, konsep-konsep ini sering digunakan bersamaan:

```dart
// Repository dengan Generic + Error Handling + Async
class Repository<T> {
  Future<List<T>> getAll() async {
    try {
      final response = await api.fetch();
      return response.map((json) => fromJson<T>(json)).toList();
    } on NetworkException catch (e) {
      throw RepositoryException('Failed to fetch data: ${e.message}');
    }
  }
}

// Service dengan Mixin + Stream
class ChatService with Logging {
  final StreamController<Message> _controller = 
      StreamController<Message>.broadcast();
  
  Stream<Message> get messages => _controller.stream;
  
  Future<void> sendMessage(String text) async {
    log('Sending message: $text');
    final message = Message(text, DateTime.now());
    _controller.add(message);
  }
}

// Extension untuk helper methods
extension ListExtension<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
  
  List<T> whereNotNull() => where((e) => e != null).toList();
}
```

---

## 🎓 Next Steps

Setelah menguasai konsep-konsep expert:

1. **Pelajari Flutter** - Framework UI untuk mobile/web/desktop
2. **State Management** - Provider, Riverpod, BLoC
3. **Architecture Patterns** - Clean Architecture, MVVM, MVC
4. **Testing** - Unit testing, Widget testing, Integration testing
5. **Performance** - Profiling, Optimization, Best practices

---

**Happy Coding! 🚀** 