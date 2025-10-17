# 🎯 Latihan Praktik Dart Frog

Kumpulan latihan untuk menguasai Dart Frog dari dasar hingga advanced.

---

## 🟢 Level 1: Pemula (Basic)

### Latihan 1.1: Hello API
**Tujuan:** Membuat endpoint sederhana yang mengembalikan pesan

**File:** `routes/hello.dart`

**Task:**
- Buat endpoint yang return "Hello, Dart Frog!"
- Return sebagai JSON dengan format: `{"message": "Hello, Dart Frog!"}`

**Expected Output:**
```json
{
  "message": "Hello, Dart Frog!"
}
```

---

### Latihan 1.2: Waktu Sekarang
**Tujuan:** Mengembalikan informasi waktu

**File:** `routes/time.dart`

**Task:**
- Return waktu sekarang dalam format ISO8601
- Tambahkan timezone
- Tambahkan timestamp Unix

**Expected Output:**
```json
{
  "datetime": "2025-10-17T10:30:00.000Z",
  "timezone": "Asia/Jakarta",
  "timestamp": 1697539800
}
```

---

### Latihan 1.3: Data Mahasiswa
**Tujuan:** Return data static

**File:** `routes/students.dart`

**Task:**
- Buat list mahasiswa (minimal 3)
- Return sebagai JSON array
- Setiap mahasiswa punya: id, name, nim, major

**Expected Output:**
```json
{
  "students": [
    {"id": 1, "name": "Budi", "nim": "12345", "major": "Informatika"},
    {"id": 2, "name": "Ani", "nim": "12346", "major": "Sistem Informasi"}
  ],
  "count": 2
}
```

---

## 🟡 Level 2: Intermediate

### Latihan 2.1: Calculator API
**Tujuan:** Handle query parameters

**File:** `routes/calculator.dart`

**Task:**
- Support operations: add, subtract, multiply, divide
- Gunakan query parameters: `?operation=add&a=10&b=5`
- Validate input (must be numbers)
- Handle division by zero

**Test:**
```bash
curl "http://localhost:8080/calculator?operation=add&a=10&b=5"
curl "http://localhost:8080/calculator?operation=divide&a=10&b=0"
```

**Expected Output:**
```json
// Success
{
  "operation": "add",
  "a": 10,
  "b": 5,
  "result": 15
}

// Error (divide by zero)
{
  "error": "Cannot divide by zero"
}
```

---

### Latihan 2.2: TODO List API
**Tujuan:** CRUD operations

**Files:**
- `routes/todos/index.dart` - GET, POST
- `routes/todos/[id].dart` - GET, PUT, DELETE

**Task:**
- Implement full CRUD
- Use in-memory storage (List)
- Each todo has: id, title, completed, createdAt
- Validate input

**Test:**
```bash
# Create
curl -X POST http://localhost:8080/todos \
  -H "Content-Type: application/json" \
  -d '{"title":"Belajar Dart Frog"}'

# Get all
curl http://localhost:8080/todos

# Get by ID
curl http://localhost:8080/todos/1

# Update
curl -X PUT http://localhost:8080/todos/1 \
  -H "Content-Type: application/json" \
  -d '{"completed":true}'

# Delete
curl -X DELETE http://localhost:8080/todos/1
```

---

### Latihan 2.3: Search API
**Tujuan:** Filtering dan searching

**File:** `routes/books.dart`

**Task:**
- Buat data buku (minimal 10 buku)
- Implement search by title
- Filter by category
- Filter by year
- Combine multiple filters

**Test:**
```bash
# Search
curl "http://localhost:8080/books?search=harry"

# Filter by category
curl "http://localhost:8080/books?category=fiction"

# Filter by year
curl "http://localhost:8080/books?year=2020"

# Combined
curl "http://localhost:8080/books?category=fiction&year=2020"
```

---

## 🔴 Level 3: Advanced

### Latihan 3.1: Authentication Middleware
**Tujuan:** Membuat protected routes

**Files:**
- `routes/auth/login.dart` - Login endpoint
- `routes/protected/_middleware.dart` - Auth middleware
- `routes/protected/profile.dart` - Protected route

**Task:**
- Buat login endpoint (username + password)
- Generate simple token (bisa fake token dulu)
- Buat middleware untuk validate token
- Protect routes dengan middleware

**Test:**
```bash
# Login
curl -X POST http://localhost:8080/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin123"}'

# Access protected route (without token - should fail)
curl http://localhost:8080/protected/profile

# Access protected route (with token - should succeed)
curl http://localhost:8080/protected/profile \
  -H "Authorization: Bearer your-token-here"
```

---

### Latihan 3.2: File Upload API
**Tujuan:** Handle multipart form data

**File:** `routes/upload.dart`

**Task:**
- Accept file upload
- Validate file type (image only)
- Validate file size (max 5MB)
- Save file info to memory
- Return file URL

**Test:**
```bash
curl -X POST http://localhost:8080/upload \
  -F "file=@/path/to/image.jpg"
```

---

### Latihan 3.3: Rate Limiting
**Tujuan:** Implement rate limiting middleware

**Files:**
- `routes/api/_middleware.dart` - Rate limiter
- `routes/api/test.dart` - Test endpoint

**Task:**
- Limit: 10 requests per minute per IP
- Track requests in memory
- Return 429 Too Many Requests if exceeded
- Add headers: X-RateLimit-Limit, X-RateLimit-Remaining

**Test:**
```bash
# Call multiple times rapidly
for i in {1..15}; do
  curl http://localhost:8080/api/test
  echo ""
done
```

---

### Latihan 3.4: WebSocket Chat
**Tujuan:** Real-time communication

**File:** `routes/ws/chat.dart`

**Task:**
- Implement WebSocket endpoint
- Broadcast messages to all connected clients
- Track online users
- Handle connect/disconnect

---

### Latihan 3.5: Database Integration
**Tujuan:** Connect to real database

**File:** `routes/users/index.dart`

**Task:**
- Setup PostgreSQL/MySQL/MongoDB
- Implement connection pool
- CRUD operations dengan database
- Handle database errors

**Example using `postgres` package:**
```dart
import 'package:postgres/postgres.dart';

final connection = PostgreSQLConnection(
  'localhost', 5432, 'mydb',
  username: 'user', password: 'pass',
);
```

---

## 🎯 Project Ideas (Full Application)

### Project 1: E-Commerce API
**Features:**
- User authentication
- Product management
- Shopping cart
- Orders
- Payment integration (sandbox)
- Search & filter products
- Reviews & ratings

---

### Project 2: Social Media API
**Features:**
- User profiles
- Posts (text, images)
- Comments & likes
- Follow/unfollow
- Feed algorithm
- Notifications
- Search users/posts

---

### Project 3: Task Management API
**Features:**
- Projects & tasks
- Team collaboration
- Task assignment
- Comments
- File attachments
- Activity log
- Deadline reminders

---

### Project 4: Blog Platform API
**Features:**
- User registration & login
- Create/edit/delete posts
- Categories & tags
- Comments
- Search posts
- User profiles
- Draft system

---

## 📋 Checklist Untuk Setiap Latihan

- [ ] Endpoint bekerja dengan benar
- [ ] Validation input
- [ ] Error handling
- [ ] Response format konsisten
- [ ] HTTP status code yang tepat
- [ ] Documentation (comment)
- [ ] Test dengan curl/Postman
- [ ] Edge cases handled

---

## 🧪 Testing Tips

### 1. Gunakan Postman atau Thunder Client

Download collection untuk test API lebih mudah.

### 2. Gunakan `curl` commands

```bash
# GET
curl http://localhost:8080/api/endpoint

# POST with JSON
curl -X POST http://localhost:8080/api/endpoint \
  -H "Content-Type: application/json" \
  -d '{"key":"value"}'

# With headers
curl http://localhost:8080/api/endpoint \
  -H "Authorization: Bearer token"
```

### 3. Gunakan `http` package (Dart)

```dart
import 'package:http/http.dart' as http;

final response = await http.get(
  Uri.parse('http://localhost:8080/api/endpoint'),
);
print(response.body);
```

---

## 💡 Tips & Tricks

### 1. Error Response Format
Konsisten gunakan format ini:
```json
{
  "error": "Error message here",
  "code": "ERROR_CODE",
  "timestamp": "2025-10-17T10:30:00Z"
}
```

### 2. Success Response Format
```json
{
  "success": true,
  "message": "Operation successful",
  "data": { ... }
}
```

### 3. Pagination
```json
{
  "data": [...],
  "pagination": {
    "page": 1,
    "limit": 10,
    "total": 100,
    "totalPages": 10
  }
}
```

### 4. Always Validate
```dart
if (body['email'] == null || !(body['email'] as String).contains('@')) {
  return Response.json(
    body: {'error': 'Invalid email format'},
    statusCode: 400,
  );
}
```

---

## 🎓 Graduation Criteria

Anda dianggap menguasai Dart Frog jika bisa:

- ✅ Membuat REST API dengan semua HTTP methods
- ✅ Handle routing (static & dynamic)
- ✅ Implement middleware
- ✅ Error handling yang baik
- ✅ Validation input
- ✅ Authentication & authorization
- ✅ Database integration
- ✅ File upload
- ✅ Deploy ke production

---

**Selamat Berlatih! 🚀🐸**
