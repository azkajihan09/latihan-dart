# 🐸 Quick Start Guide - Dart Frog Server

Panduan cepat untuk memulai membuat server dengan Dart Frog.

---

## 🚀 Instalasi & Setup

### Step 1: Install Dart Frog CLI

Buka terminal dan jalankan:

```bash
dart pub global activate dart_frog_cli
```

Verifikasi instalasi:
```bash
dart_frog --version
```

### Step 2: Buat Project Baru

```bash
# Buat project
dart_frog create my_first_server

# Masuk ke folder
cd my_first_server

# Jalankan server
dart_frog dev
```

Server akan berjalan di: **http://localhost:8080**

---

## 📁 Struktur File

```
my_first_server/
├── routes/              # Semua API endpoints di sini
│   ├── index.dart      # GET http://localhost:8080/
│   └── hello.dart      # GET http://localhost:8080/hello
├── main.dart           
├── pubspec.yaml        
└── test/
```

**Penting:** Setiap file `.dart` di folder `routes/` = 1 endpoint API!

---

## 🎯 Contoh API Sederhana

### 1. Hello World API

**File:** `routes/hello.dart`

```dart
import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
  return Response(body: 'Hello World!');
}
```

**Test di browser:**
- Buka: http://localhost:8080/hello
- Atau di terminal: `curl http://localhost:8080/hello`

---

### 2. JSON Response

**File:** `routes/api/user.dart`

```dart
import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
  return Response.json(
    body: {
      'name': 'Budi',
      'age': 25,
      'email': 'budi@email.com',
    },
  );
}
```

**Test:**
```bash
curl http://localhost:8080/api/user
```

---

### 3. Handle Multiple HTTP Methods

**File:** `routes/products.dart`

```dart
import 'package:dart_frog/dart_frog.dart';

Future<Response> onRequest(RequestContext context) async {
  final method = context.request.method;
  
  if (method == HttpMethod.get) {
    // GET request
    return Response.json(
      body: {'products': ['Laptop', 'Mouse', 'Keyboard']},
    );
  }
  
  if (method == HttpMethod.post) {
    // POST request
    final body = await context.request.json() as Map<String, dynamic>;
    return Response.json(
      body: {'message': 'Product created', 'data': body},
      statusCode: 201,
    );
  }
  
  return Response(statusCode: 405, body: 'Method not allowed');
}
```

**Test GET:**
```bash
curl http://localhost:8080/products
```

**Test POST:**
```bash
curl -X POST http://localhost:8080/products \
  -H "Content-Type: application/json" \
  -d '{"name":"Monitor","price":2000000}'
```

---

### 4. Dynamic Route (dengan Parameter)

**File:** `routes/users/[id].dart`

```dart
import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context, String id) {
  return Response.json(
    body: {
      'userId': id,
      'name': 'User $id',
      'timestamp': DateTime.now().toIso8601String(),
    },
  );
}
```

**Test:**
```bash
curl http://localhost:8080/users/123
curl http://localhost:8080/users/abc
```

---

## 🔥 Hot Reload

Dart Frog mendukung **hot reload**! 

Setiap kali Anda simpan file, server otomatis reload tanpa perlu restart manual.

1. Jalankan: `dart_frog dev`
2. Edit file di `routes/`
3. Save file
4. ✅ Perubahan langsung terlihat!

---

## 🛠️ Commands Penting

```bash
# Buat project baru
dart_frog create my_project

# Jalankan development server (dengan hot reload)
dart_frog dev

# Build production
dart_frog build

# Jalankan production build
dart run build/bin/server.dart

# Generate routes baru
dart_frog new route /api/v1/products
```

---

## 📚 Latihan Praktik

### Latihan 1: Buat TODO API

Buat endpoint berikut:
- `GET /todos` - Ambil semua todos
- `POST /todos` - Tambah todo baru
- `GET /todos/[id]` - Ambil todo by ID
- `PUT /todos/[id]` - Update todo
- `DELETE /todos/[id]` - Hapus todo

### Latihan 2: Calculator API

Buat endpoint:
- `GET /calculate/add?a=10&b=5` → `{"result": 15}`
- `GET /calculate/subtract?a=10&b=5` → `{"result": 5}`
- `GET /calculate/multiply?a=10&b=5` → `{"result": 50}`
- `GET /calculate/divide?a=10&b=5` → `{"result": 2}`

### Latihan 3: Auth API

Buat endpoint:
- `POST /auth/register` - Daftar user baru
- `POST /auth/login` - Login dan dapat token
- `GET /auth/profile` - Ambil profile (butuh token)

---

## 🐛 Troubleshooting

### Server tidak jalan?

```bash
# Pastikan port 8080 tidak dipakai
# Windows:
netstat -ano | findstr :8080

# Mac/Linux:
lsof -i :8080

# Atau gunakan port lain:
dart_frog dev --port 3000
```

### Hot reload tidak jalan?

```bash
# Restart server:
# Tekan Ctrl+C, lalu
dart_frog dev
```

### Import error?

```bash
# Update dependencies:
dart pub get
```

---

## 📖 Next Steps

Setelah memahami dasar-dasar:

1. ✅ Pelajari **Middleware** untuk authentication
2. ✅ Belajar **Database integration** (PostgreSQL, MongoDB)
3. ✅ Implementasi **Error Handling** yang baik
4. ✅ Buat **Documentation** dengan Swagger
5. ✅ **Deploy** ke production (Vercel, Railway, dll)

---

## 🔗 Resources

- 📚 [Dart Frog Docs](https://dartfrog.vgv.dev)
- 🎥 [Video Tutorials](https://www.youtube.com/results?search_query=dart+frog+tutorial)
- 💬 [Discord Community](https://discord.gg/vgv)

---

**Selamat Belajar! 🚀**
