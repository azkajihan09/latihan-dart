# 🐸 Dart Frog Cheat Sheet

Quick reference untuk Dart Frog commands dan patterns.

---

## 📦 Installation & Setup

```bash
# Install Dart Frog CLI
dart pub global activate dart_frog_cli

# Check version
dart_frog --version

# Create new project
dart_frog create my_project

# Update Dart Frog
dart pub global activate dart_frog_cli
```

---

## 🚀 Development Commands

```bash
# Start development server (with hot reload)
dart_frog dev

# Start on different port
dart_frog dev --port 3000

# Build for production
dart_frog build

# Run production build
dart run build/bin/server.dart

# Create new route
dart_frog new route /api/users
dart_frog new middleware /api
```

---

## 📁 File Structure

```
my_project/
├── routes/                    # All routes here
│   ├── _middleware.dart      # Global middleware
│   ├── index.dart            # GET /
│   ├── users.dart            # GET /users
│   ├── users/
│   │   ├── _middleware.dart  # Middleware for /users/*
│   │   ├── index.dart        # GET /users
│   │   └── [id].dart         # GET /users/:id
│   └── api/
│       └── v1/
│           └── products.dart # GET /api/v1/products
├── lib/                      # Shared code
├── main.dart
├── pubspec.yaml
└── test/
```

---

## 🛣️ Routing Patterns

### Static Route
```dart
// File: routes/hello.dart
// URL: GET /hello
import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
  return Response(body: 'Hello World!');
}
```

### Dynamic Route
```dart
// File: routes/users/[id].dart
// URL: GET /users/123
import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context, String id) {
  return Response.json(body: {'userId': id});
}
```

### Nested Dynamic Route
```dart
// File: routes/users/[userId]/posts/[postId].dart
// URL: GET /users/1/posts/100
import 'package:dart_frog/dart_frog.dart';

Response onRequest(
  RequestContext context,
  String userId,
  String postId,
) {
  return Response.json(body: {
    'userId': userId,
    'postId': postId,
  });
}
```

---

## 🔄 HTTP Methods

```dart
import 'package:dart_frog/dart_frog.dart';

Future<Response> onRequest(RequestContext context) async {
  final method = context.request.method;
  
  switch (method) {
    case HttpMethod.get:
      return Response.json(body: {'method': 'GET'});
    
    case HttpMethod.post:
      final body = await context.request.json();
      return Response.json(body: body, statusCode: 201);
    
    case HttpMethod.put:
      final body = await context.request.json();
      return Response.json(body: body);
    
    case HttpMethod.patch:
      final body = await context.request.json();
      return Response.json(body: body);
    
    case HttpMethod.delete:
      return Response.json(
        body: {'message': 'Deleted'},
        statusCode: 204,
      );
    
    case HttpMethod.head:
    case HttpMethod.options:
      return Response(statusCode: 200);
  }
}
```

---

## 📨 Request Handling

### Get Request Body (JSON)
```dart
final body = await context.request.json() as Map<String, dynamic>;
final name = body['name'] as String;
```

### Get Query Parameters
```dart
final queryParams = context.request.uri.queryParameters;
final search = queryParams['search']; // ?search=value
final page = int.tryParse(queryParams['page'] ?? '1');
```

### Get Headers
```dart
final headers = context.request.headers;
final authHeader = headers['authorization'];
final contentType = headers['content-type'];
```

### Get Form Data
```dart
final formData = await context.request.formData();
final name = formData.fields['name'];
final files = formData.files;
```

---

## 📤 Response Types

### Plain Text Response
```dart
Response onRequest(RequestContext context) {
  return Response(body: 'Hello World');
}
```

### JSON Response
```dart
Response onRequest(RequestContext context) {
  return Response.json(
    body: {
      'message': 'Success',
      'data': {'id': 1, 'name': 'Budi'},
    },
  );
}
```

### With Status Code
```dart
Response onRequest(RequestContext context) {
  return Response.json(
    body: {'error': 'Not Found'},
    statusCode: 404,
  );
}
```

### With Custom Headers
```dart
Response onRequest(RequestContext context) {
  return Response.json(
    body: {'message': 'Success'},
    headers: {
      'X-Custom-Header': 'value',
      'Access-Control-Allow-Origin': '*',
    },
  );
}
```

### Bytes Response
```dart
import 'dart:io';

Response onRequest(RequestContext context) {
  final file = File('image.png');
  final bytes = file.readAsBytesSync();
  
  return Response.bytes(
    body: bytes,
    headers: {'Content-Type': 'image/png'},
  );
}
```

---

## 🛡️ Middleware

### Global Middleware
```dart
// File: routes/_middleware.dart
import 'package:dart_frog/dart_frog.dart';

Handler middleware(Handler handler) {
  return (context) async {
    // Before request
    print('Request: ${context.request.method} ${context.request.uri}');
    
    // Process request
    final response = await handler(context);
    
    // After request
    print('Response: ${response.statusCode}');
    
    return response;
  };
}
```

### Route-Specific Middleware
```dart
// File: routes/api/_middleware.dart
import 'package:dart_frog/dart_frog.dart';

Handler middleware(Handler handler) {
  return (context) async {
    // Only applies to routes under /api/*
    final apiKey = context.request.headers['x-api-key'];
    
    if (apiKey != 'secret-key') {
      return Response.json(
        body: {'error': 'Invalid API key'},
        statusCode: 401,
      );
    }
    
    return handler(context);
  };
}
```

### Authentication Middleware
```dart
// File: routes/protected/_middleware.dart
import 'package:dart_frog/dart_frog.dart';

Handler middleware(Handler handler) {
  return (context) async {
    final authHeader = context.request.headers['authorization'];
    
    if (authHeader == null || !authHeader.startsWith('Bearer ')) {
      return Response.json(
        body: {'error': 'Unauthorized'},
        statusCode: 401,
      );
    }
    
    final token = authHeader.substring(7);
    
    // Validate token
    if (!isValidToken(token)) {
      return Response.json(
        body: {'error': 'Invalid token'},
        statusCode: 401,
      );
    }
    
    return handler(context);
  };
}

bool isValidToken(String token) {
  // Implement your token validation
  return token == 'valid-token';
}
```

### CORS Middleware
```dart
Handler middleware(Handler handler) {
  return (context) async {
    final response = await handler(context);
    
    return response.copyWith(
      headers: {
        ...response.headers,
        'Access-Control-Allow-Origin': '*',
        'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
        'Access-Control-Allow-Headers': 'Content-Type, Authorization',
      },
    );
  };
}
```

---

## 🎯 Common Patterns

### Error Handling
```dart
Future<Response> onRequest(RequestContext context) async {
  try {
    final result = await riskyOperation();
    return Response.json(body: result);
  } catch (e) {
    return Response.json(
      body: {
        'error': e.toString(),
        'timestamp': DateTime.now().toIso8601String(),
      },
      statusCode: 500,
    );
  }
}
```

### Validation
```dart
Future<Response> onRequest(RequestContext context) async {
  final body = await context.request.json() as Map<String, dynamic>;
  
  // Validate required fields
  if (!body.containsKey('email') || !body.containsKey('password')) {
    return Response.json(
      body: {'error': 'Email and password are required'},
      statusCode: 400,
    );
  }
  
  // Validate email format
  final email = body['email'] as String;
  if (!email.contains('@')) {
    return Response.json(
      body: {'error': 'Invalid email format'},
      statusCode: 400,
    );
  }
  
  // Process valid data
  return Response.json(body: {'success': true});
}
```

### Pagination
```dart
Response onRequest(RequestContext context) {
  final queryParams = context.request.uri.queryParameters;
  final page = int.tryParse(queryParams['page'] ?? '1') ?? 1;
  final limit = int.tryParse(queryParams['limit'] ?? '10') ?? 10;
  
  final offset = (page - 1) * limit;
  final items = allItems.skip(offset).take(limit).toList();
  
  return Response.json(body: {
    'data': items,
    'pagination': {
      'page': page,
      'limit': limit,
      'total': allItems.length,
      'totalPages': (allItems.length / limit).ceil(),
    },
  });
}
```

---

## 🔧 Status Codes

```dart
// Success
Response.json(body: data, statusCode: 200);  // OK
Response.json(body: data, statusCode: 201);  // Created
Response.json(body: data, statusCode: 204);  // No Content

// Client Errors
Response.json(body: error, statusCode: 400); // Bad Request
Response.json(body: error, statusCode: 401); // Unauthorized
Response.json(body: error, statusCode: 403); // Forbidden
Response.json(body: error, statusCode: 404); // Not Found
Response.json(body: error, statusCode: 409); // Conflict
Response.json(body: error, statusCode: 422); // Unprocessable Entity
Response.json(body: error, statusCode: 429); // Too Many Requests

// Server Errors
Response.json(body: error, statusCode: 500); // Internal Server Error
Response.json(body: error, statusCode: 503); // Service Unavailable
```

---

## 🧪 Testing with curl

```bash
# GET request
curl http://localhost:8080/api/users

# POST with JSON
curl -X POST http://localhost:8080/api/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Budi","email":"budi@email.com"}'

# PUT with JSON
curl -X PUT http://localhost:8080/api/users/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"Budi Updated"}'

# DELETE
curl -X DELETE http://localhost:8080/api/users/1

# With Authorization header
curl http://localhost:8080/api/protected \
  -H "Authorization: Bearer your-token"

# With query parameters
curl "http://localhost:8080/api/users?page=1&limit=10"

# Show response headers
curl -i http://localhost:8080/api/users

# Verbose output
curl -v http://localhost:8080/api/users
```

---

## 📦 Useful Packages

```yaml
# pubspec.yaml
dependencies:
  dart_frog: ^1.0.0
  
  # Database
  postgres: ^3.0.0
  mongo_dart: ^0.9.0
  
  # Authentication
  dart_jsonwebtoken: ^2.0.0
  
  # Validation
  validators: ^3.0.0
  
  # HTTP client
  http: ^1.0.0
  
  # Environment
  dotenv: ^4.0.0
```

---

## 🚀 Deployment

### Environment Variables
```dart
import 'dart:io';

final port = int.parse(Platform.environment['PORT'] ?? '8080');
final dbUrl = Platform.environment['DATABASE_URL'];
```

### Dockerfile
```dockerfile
FROM dart:stable AS build
WORKDIR /app
COPY . .
RUN dart pub get
RUN dart_frog build

FROM dart:stable-runtime
COPY --from=build /app/build /app
EXPOSE 8080
CMD ["/app/bin/server"]
```

---

## 🎓 Best Practices

1. ✅ Use middleware for cross-cutting concerns
2. ✅ Validate all inputs
3. ✅ Handle errors gracefully
4. ✅ Use proper HTTP status codes
5. ✅ Implement rate limiting for production
6. ✅ Use environment variables for secrets
7. ✅ Log requests and errors
8. ✅ Document your API endpoints
9. ✅ Write tests
10. ✅ Keep routes focused and simple

---

**Happy Coding! 🐸🚀**
