# 🐸 Dart Frog Server - Panduan Latihan

Panduan lengkap untuk membuat REST API menggunakan Dart Frog.

---

## 📖 Apa itu Dart Frog?

**Dart Frog** adalah framework minimalis dan cepat untuk membuat backend API dengan Dart. Cocok untuk:
- REST API
- Microservices
- Backend untuk aplikasi Flutter
- Serverless functions

### Keunggulan:
- ⚡ Fast & Lightweight
- 🔥 Hot Reload
- 🎯 Type-safe
- 🚀 Easy deployment
- 📦 Middleware support

---

## 🚀 Setup Dart Frog

### 1. Install Dart Frog CLI

```bash
# Install dart_frog CLI
dart pub global activate dart_frog_cli

# Verify installation
dart_frog --version
```

### 2. Buat Project Baru

```bash
# Buat project baru
dart_frog create my_api_server

# Masuk ke folder project
cd my_api_server

# Jalankan development server
dart_frog dev
```

Server akan berjalan di: `http://localhost:8080`

---

## 📁 Struktur Project

```
my_api_server/
├── routes/              # API endpoints
│   ├── index.dart      # GET /
│   ├── hello.dart      # GET /hello
│   └── users/
│       ├── index.dart  # GET /users
│       └── [id].dart   # GET /users/:id
├── main.dart           # Entry point
├── pubspec.yaml        # Dependencies
└── test/              # Tests
```

---

## 🎯 Latihan 1: Basic Routes

### File: `routes/index.dart`
```dart
import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
  return Response(body: 'Welcome to Dart Frog API!');
}
```

**Test:**
```bash
curl http://localhost:8080/
```

### File: `routes/hello.dart`
```dart
import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
  return Response.json(
    body: {
      'message': 'Hello from Dart Frog!',
      'timestamp': DateTime.now().toIso8601String(),
    },
  );
}
```

**Test:**
```bash
curl http://localhost:8080/hello
```

---

## 🎯 Latihan 2: HTTP Methods

### File: `routes/users/index.dart`
```dart
import 'package:dart_frog/dart_frog.dart';

// Data dummy
final List<Map<String, dynamic>> users = [
  {'id': 1, 'name': 'Budi', 'email': 'budi@email.com'},
  {'id': 2, 'name': 'Ani', 'email': 'ani@email.com'},
  {'id': 3, 'name': 'Citra', 'email': 'citra@email.com'},
];

Future<Response> onRequest(RequestContext context) async {
  // Handle different HTTP methods
  switch (context.request.method) {
    case HttpMethod.get:
      // GET /users - Get all users
      return Response.json(body: {'users': users});
    
    case HttpMethod.post:
      // POST /users - Create new user
      final body = await context.request.json() as Map<String, dynamic>;
      final newUser = {
        'id': users.length + 1,
        'name': body['name'],
        'email': body['email'],
      };
      users.add(newUser);
      
      return Response.json(
        body: {'message': 'User created', 'user': newUser},
        statusCode: 201,
      );
    
    case HttpMethod.delete:
    case HttpMethod.head:
    case HttpMethod.options:
    case HttpMethod.patch:
    case HttpMethod.put:
      return Response(statusCode: 405, body: 'Method not allowed');
  }
}
```

**Test:**
```bash
# GET all users
curl http://localhost:8080/users

# POST new user
curl -X POST http://localhost:8080/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Deni","email":"deni@email.com"}'
```

---

## 🎯 Latihan 3: Dynamic Routes

### File: `routes/users/[id].dart`
```dart
import 'package:dart_frog/dart_frog.dart';

// Data dummy (sama seperti di index.dart)
final List<Map<String, dynamic>> users = [
  {'id': 1, 'name': 'Budi', 'email': 'budi@email.com'},
  {'id': 2, 'name': 'Ani', 'email': 'ani@email.com'},
  {'id': 3, 'name': 'Citra', 'email': 'citra@email.com'},
];

Future<Response> onRequest(RequestContext context, String id) async {
  final userId = int.tryParse(id);
  
  if (userId == null) {
    return Response.json(
      body: {'error': 'Invalid user ID'},
      statusCode: 400,
    );
  }
  
  switch (context.request.method) {
    case HttpMethod.get:
      // GET /users/:id - Get user by ID
      final user = users.firstWhere(
        (u) => u['id'] == userId,
        orElse: () => {},
      );
      
      if (user.isEmpty) {
        return Response.json(
          body: {'error': 'User not found'},
          statusCode: 404,
        );
      }
      
      return Response.json(body: {'user': user});
    
    case HttpMethod.put:
      // PUT /users/:id - Update user
      final userIndex = users.indexWhere((u) => u['id'] == userId);
      
      if (userIndex == -1) {
        return Response.json(
          body: {'error': 'User not found'},
          statusCode: 404,
        );
      }
      
      final body = await context.request.json() as Map<String, dynamic>;
      users[userIndex] = {
        'id': userId,
        'name': body['name'] ?? users[userIndex]['name'],
        'email': body['email'] ?? users[userIndex]['email'],
      };
      
      return Response.json(
        body: {'message': 'User updated', 'user': users[userIndex]},
      );
    
    case HttpMethod.delete:
      // DELETE /users/:id - Delete user
      final removed = users.removeWhere((u) => u['id'] == userId);
      
      if (removed == 0) {
        return Response.json(
          body: {'error': 'User not found'},
          statusCode: 404,
        );
      }
      
      return Response.json(
        body: {'message': 'User deleted'},
      );
    
    case HttpMethod.head:
    case HttpMethod.options:
    case HttpMethod.patch:
    case HttpMethod.post:
      return Response(statusCode: 405, body: 'Method not allowed');
  }
}
```

**Test:**
```bash
# GET user by ID
curl http://localhost:8080/users/1

# UPDATE user
curl -X PUT http://localhost:8080/users/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"Budi Updated","email":"budi.new@email.com"}'

# DELETE user
curl -X DELETE http://localhost:8080/users/2
```

---

## 🎯 Latihan 4: Middleware

### File: `routes/_middleware.dart`
```dart
import 'package:dart_frog/dart_frog.dart';

// Middleware untuk logging
Handler middleware(Handler handler) {
  return (context) async {
    // Before request
    print('[${DateTime.now()}] ${context.request.method} ${context.request.uri}');
    
    // Process request
    final response = await handler(context);
    
    // After request
    print('[${DateTime.now()}] Response: ${response.statusCode}');
    
    return response;
  };
}
```

### File: `routes/protected/_middleware.dart`
```dart
import 'package:dart_frog/dart_frog.dart';

// Middleware untuk authentication
Handler middleware(Handler handler) {
  return (context) async {
    // Check authorization header
    final authHeader = context.request.headers['authorization'];
    
    if (authHeader == null || !authHeader.startsWith('Bearer ')) {
      return Response.json(
        body: {'error': 'Unauthorized - Token required'},
        statusCode: 401,
      );
    }
    
    final token = authHeader.substring(7);
    
    // Validate token (simplified)
    if (token != 'secret-token-123') {
      return Response.json(
        body: {'error': 'Unauthorized - Invalid token'},
        statusCode: 401,
      );
    }
    
    // Token valid, proceed
    return handler(context);
  };
}
```

### File: `routes/protected/dashboard.dart`
```dart
import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
  return Response.json(
    body: {
      'message': 'Welcome to protected dashboard!',
      'data': {
        'stats': {'users': 150, 'posts': 320},
      },
    },
  );
}
```

**Test:**
```bash
# Tanpa token (401 Unauthorized)
curl http://localhost:8080/protected/dashboard

# Dengan token yang salah (401 Unauthorized)
curl http://localhost:8080/protected/dashboard \
  -H "Authorization: Bearer wrong-token"

# Dengan token yang benar (200 OK)
curl http://localhost:8080/protected/dashboard \
  -H "Authorization: Bearer secret-token-123"
```

---

## 🎯 Latihan 5: Query Parameters

### File: `routes/products/index.dart`
```dart
import 'package:dart_frog/dart_frog.dart';

final products = [
  {'id': 1, 'name': 'Laptop', 'price': 10000000, 'category': 'electronics'},
  {'id': 2, 'name': 'Mouse', 'price': 150000, 'category': 'electronics'},
  {'id': 3, 'name': 'Buku', 'price': 50000, 'category': 'books'},
  {'id': 4, 'name': 'Meja', 'price': 500000, 'category': 'furniture'},
];

Response onRequest(RequestContext context) {
  final request = context.request;
  final queryParams = request.uri.queryParameters;
  
  // Filter by category
  var filtered = products;
  
  if (queryParams.containsKey('category')) {
    final category = queryParams['category'];
    filtered = filtered.where((p) => p['category'] == category).toList();
  }
  
  // Filter by max price
  if (queryParams.containsKey('maxPrice')) {
    final maxPrice = int.tryParse(queryParams['maxPrice']!);
    if (maxPrice != null) {
      filtered = filtered.where((p) => (p['price'] as int) <= maxPrice).toList();
    }
  }
  
  // Search by name
  if (queryParams.containsKey('search')) {
    final search = queryParams['search']!.toLowerCase();
    filtered = filtered.where(
      (p) => (p['name'] as String).toLowerCase().contains(search),
    ).toList();
  }
  
  return Response.json(
    body: {
      'products': filtered,
      'count': filtered.length,
    },
  );
}
```

**Test:**
```bash
# Get all products
curl http://localhost:8080/products

# Filter by category
curl "http://localhost:8080/products?category=electronics"

# Filter by max price
curl "http://localhost:8080/products?maxPrice=200000"

# Search by name
curl "http://localhost:8080/products?search=laptop"

# Combine filters
curl "http://localhost:8080/products?category=electronics&maxPrice=500000"
```

---

## 📚 Tips & Best Practices

### 1. Error Handling
```dart
try {
  // Your code
  return Response.json(body: {'success': true});
} catch (e) {
  return Response.json(
    body: {'error': e.toString()},
    statusCode: 500,
  );
}
```

### 2. CORS Headers
```dart
Response onRequest(RequestContext context) {
  return Response.json(
    body: {'message': 'Hello'},
    headers: {
      'Access-Control-Allow-Origin': '*',
      'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE',
    },
  );
}
```

### 3. Environment Variables
```dart
import 'dart:io';

final apiKey = Platform.environment['API_KEY'];
final dbUrl = Platform.environment['DATABASE_URL'];
```

---

## 🚀 Deployment

### Vercel
```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel
```

### Docker
```dockerfile
FROM dart:stable AS build
WORKDIR /app
COPY . .
RUN dart pub get
RUN dart compile exe main.dart -o server

FROM scratch
COPY --from=build /app/server /app/server
EXPOSE 8080
CMD ["/app/server"]
```

---

## 📖 Resource Tambahan

- [Dart Frog Documentation](https://dartfrog.vgv.dev)
- [Dart Frog GitHub](https://github.com/VeryGoodOpenSource/dart_frog)
- [Examples](https://github.com/VeryGoodOpenSource/dart_frog/tree/main/examples)

---

**Happy Coding! 🐸🚀**
