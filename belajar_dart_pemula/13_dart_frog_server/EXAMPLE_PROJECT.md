# 📝 Contoh Project: Simple Blog API

Tutorial step-by-step membuat Blog API dengan Dart Frog.

---

## 🎯 Fitur yang Akan Dibuat

- ✅ CRUD Posts (Create, Read, Update, Delete)
- ✅ CRUD Comments
- ✅ Authentication sederhana
- ✅ Validation
- ✅ Error handling

---

## 📁 Struktur Project

```
blog_api/
├── routes/
│   ├── _middleware.dart        # Global logging
│   ├── index.dart              # Welcome page
│   ├── posts/
│   │   ├── index.dart          # GET, POST /posts
│   │   ├── [id].dart           # GET, PUT, DELETE /posts/:id
│   │   └── [id]/
│   │       └── comments.dart   # GET, POST /posts/:id/comments
│   └── auth/
│       ├── login.dart          # POST /auth/login
│       └── register.dart       # POST /auth/register
└── lib/
    ├── models/
    │   ├── post.dart
    │   ├── comment.dart
    │   └── user.dart
    └── utils/
        ├── validators.dart
        └── jwt_helper.dart
```

---

## 🚀 Step 1: Setup Project

```bash
# Buat project
dart_frog create blog_api
cd blog_api

# Jalankan server
dart_frog dev
```

---

## 📝 Step 2: Models

### `lib/models/post.dart`

```dart
class Post {
  final int id;
  final String title;
  final String content;
  final String author;
  final DateTime createdAt;
  
  Post({
    required this.id,
    required this.title,
    required this.content,
    required this.author,
    required this.createdAt,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'author': author,
      'createdAt': createdAt.toIso8601String(),
    };
  }
  
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] as int,
      title: json['title'] as String,
      content: json['content'] as String,
      author: json['author'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
```

### `lib/models/user.dart`

```dart
class User {
  final int id;
  final String username;
  final String email;
  final String password; // In real app, hash this!
  
  User({
    required this.id,
    required this.username,
    required this.email,
    required this.password,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      // Never return password in JSON!
    };
  }
}
```

---

## 📝 Step 3: Data Storage (In-Memory)

### `lib/storage/database.dart`

```dart
import '../models/post.dart';
import '../models/user.dart';

// Simulasi database in-memory
class Database {
  static final Database _instance = Database._internal();
  factory Database() => _instance;
  Database._internal();
  
  // Storage
  final List<User> users = [
    User(id: 1, username: 'budi', email: 'budi@email.com', password: 'pass123'),
    User(id: 2, username: 'ani', email: 'ani@email.com', password: 'pass123'),
  ];
  
  final List<Post> posts = [
    Post(
      id: 1,
      title: 'Hello Dart Frog',
      content: 'Belajar membuat API dengan Dart Frog',
      author: 'budi',
      createdAt: DateTime.now(),
    ),
  ];
  
  // User methods
  User? findUserByUsername(String username) {
    try {
      return users.firstWhere((u) => u.username == username);
    } catch (e) {
      return null;
    }
  }
  
  User? findUserByEmail(String email) {
    try {
      return users.firstWhere((u) => u.email == email);
    } catch (e) {
      return null;
    }
  }
  
  void addUser(User user) {
    users.add(user);
  }
  
  // Post methods
  List<Post> getAllPosts() => posts;
  
  Post? getPostById(int id) {
    try {
      return posts.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
  
  void addPost(Post post) {
    posts.add(post);
  }
  
  bool updatePost(int id, Post updatedPost) {
    final index = posts.indexWhere((p) => p.id == id);
    if (index != -1) {
      posts[index] = updatedPost;
      return true;
    }
    return false;
  }
  
  bool deletePost(int id) {
    final length = posts.length;
    posts.removeWhere((p) => p.id == id);
    return posts.length < length;
  }
  
  int get nextPostId => posts.isEmpty ? 1 : posts.last.id + 1;
  int get nextUserId => users.isEmpty ? 1 : users.last.id + 1;
}
```

---

## 📝 Step 4: Routes

### `routes/index.dart`

```dart
import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
  return Response.json(
    body: {
      'message': 'Welcome to Blog API',
      'version': '1.0.0',
      'endpoints': {
        'posts': '/posts',
        'auth': '/auth/login, /auth/register',
      },
    },
  );
}
```

### `routes/posts/index.dart`

```dart
import 'package:dart_frog/dart_frog.dart';
import '../../lib/storage/database.dart';
import '../../lib/models/post.dart';

Future<Response> onRequest(RequestContext context) async {
  final db = Database();
  final method = context.request.method;
  
  // GET /posts - Get all posts
  if (method == HttpMethod.get) {
    final posts = db.getAllPosts();
    return Response.json(
      body: {
        'posts': posts.map((p) => p.toJson()).toList(),
        'count': posts.length,
      },
    );
  }
  
  // POST /posts - Create new post
  if (method == HttpMethod.post) {
    try {
      final body = await context.request.json() as Map<String, dynamic>;
      
      // Validation
      if (!body.containsKey('title') || !body.containsKey('content')) {
        return Response.json(
          body: {'error': 'Title and content are required'},
          statusCode: 400,
        );
      }
      
      final newPost = Post(
        id: db.nextPostId,
        title: body['title'] as String,
        content: body['content'] as String,
        author: body['author'] as String? ?? 'Anonymous',
        createdAt: DateTime.now(),
      );
      
      db.addPost(newPost);
      
      return Response.json(
        body: {
          'message': 'Post created successfully',
          'post': newPost.toJson(),
        },
        statusCode: 201,
      );
    } catch (e) {
      return Response.json(
        body: {'error': 'Invalid request: ${e.toString()}'},
        statusCode: 400,
      );
    }
  }
  
  return Response(statusCode: 405, body: 'Method not allowed');
}
```

### `routes/posts/[id].dart`

```dart
import 'package:dart_frog/dart_frog.dart';
import '../../lib/storage/database.dart';
import '../../lib/models/post.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  final db = Database();
  final postId = int.tryParse(id);
  
  if (postId == null) {
    return Response.json(
      body: {'error': 'Invalid post ID'},
      statusCode: 400,
    );
  }
  
  final method = context.request.method;
  
  // GET /posts/:id - Get post by ID
  if (method == HttpMethod.get) {
    final post = db.getPostById(postId);
    
    if (post == null) {
      return Response.json(
        body: {'error': 'Post not found'},
        statusCode: 404,
      );
    }
    
    return Response.json(body: {'post': post.toJson()});
  }
  
  // PUT /posts/:id - Update post
  if (method == HttpMethod.put) {
    final post = db.getPostById(postId);
    
    if (post == null) {
      return Response.json(
        body: {'error': 'Post not found'},
        statusCode: 404,
      );
    }
    
    final body = await context.request.json() as Map<String, dynamic>;
    
    final updatedPost = Post(
      id: postId,
      title: body['title'] as String? ?? post.title,
      content: body['content'] as String? ?? post.content,
      author: post.author,
      createdAt: post.createdAt,
    );
    
    db.updatePost(postId, updatedPost);
    
    return Response.json(
      body: {
        'message': 'Post updated successfully',
        'post': updatedPost.toJson(),
      },
    );
  }
  
  // DELETE /posts/:id - Delete post
  if (method == HttpMethod.delete) {
    final deleted = db.deletePost(postId);
    
    if (!deleted) {
      return Response.json(
        body: {'error': 'Post not found'},
        statusCode: 404,
      );
    }
    
    return Response.json(
      body: {'message': 'Post deleted successfully'},
    );
  }
  
  return Response(statusCode: 405, body: 'Method not allowed');
}
```

### `routes/auth/register.dart`

```dart
import 'package:dart_frog/dart_frog.dart';
import '../../lib/storage/database.dart';
import '../../lib/models/user.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return Response(statusCode: 405, body: 'Method not allowed');
  }
  
  try {
    final db = Database();
    final body = await context.request.json() as Map<String, dynamic>;
    
    // Validation
    final username = body['username'] as String?;
    final email = body['email'] as String?;
    final password = body['password'] as String?;
    
    if (username == null || email == null || password == null) {
      return Response.json(
        body: {'error': 'Username, email, and password are required'},
        statusCode: 400,
      );
    }
    
    // Check if user exists
    if (db.findUserByUsername(username) != null) {
      return Response.json(
        body: {'error': 'Username already exists'},
        statusCode: 409,
      );
    }
    
    if (db.findUserByEmail(email) != null) {
      return Response.json(
        body: {'error': 'Email already exists'},
        statusCode: 409,
      );
    }
    
    // Create user
    final newUser = User(
      id: db.nextUserId,
      username: username,
      email: email,
      password: password, // In real app, hash this!
    );
    
    db.addUser(newUser);
    
    return Response.json(
      body: {
        'message': 'User registered successfully',
        'user': newUser.toJson(),
      },
      statusCode: 201,
    );
  } catch (e) {
    return Response.json(
      body: {'error': 'Invalid request: ${e.toString()}'},
      statusCode: 400,
    );
  }
}
```

### `routes/auth/login.dart`

```dart
import 'package:dart_frog/dart_frog.dart';
import '../../lib/storage/database.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return Response(statusCode: 405, body: 'Method not allowed');
  }
  
  try {
    final db = Database();
    final body = await context.request.json() as Map<String, dynamic>;
    
    final username = body['username'] as String?;
    final password = body['password'] as String?;
    
    if (username == null || password == null) {
      return Response.json(
        body: {'error': 'Username and password are required'},
        statusCode: 400,
      );
    }
    
    // Find user
    final user = db.findUserByUsername(username);
    
    if (user == null || user.password != password) {
      return Response.json(
        body: {'error': 'Invalid username or password'},
        statusCode: 401,
      );
    }
    
    // In real app, generate JWT token
    final token = 'fake-jwt-token-${user.id}';
    
    return Response.json(
      body: {
        'message': 'Login successful',
        'token': token,
        'user': user.toJson(),
      },
    );
  } catch (e) {
    return Response.json(
      body: {'error': 'Invalid request: ${e.toString()}'},
      statusCode: 400,
    );
  }
}
```

---

## 🧪 Testing API

### 1. Welcome Page
```bash
curl http://localhost:8080/
```

### 2. Register User
```bash
curl -X POST http://localhost:8080/auth/register \
  -H "Content-Type: application/json" \
  -d '{"username":"deni","email":"deni@email.com","password":"pass123"}'
```

### 3. Login
```bash
curl -X POST http://localhost:8080/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"budi","password":"pass123"}'
```

### 4. Get All Posts
```bash
curl http://localhost:8080/posts
```

### 5. Create Post
```bash
curl -X POST http://localhost:8080/posts \
  -H "Content-Type: application/json" \
  -d '{"title":"My First Post","content":"This is my first blog post!","author":"budi"}'
```

### 6. Get Post by ID
```bash
curl http://localhost:8080/posts/1
```

### 7. Update Post
```bash
curl -X PUT http://localhost:8080/posts/1 \
  -H "Content-Type: application/json" \
  -d '{"title":"Updated Title","content":"Updated content"}'
```

### 8. Delete Post
```bash
curl -X DELETE http://localhost:8080/posts/1
```

---

## 🎯 Next Improvements

1. ✅ Tambahkan JWT authentication yang real
2. ✅ Implement database (PostgreSQL, MongoDB)
3. ✅ Add comments feature
4. ✅ Add pagination
5. ✅ Add search & filter
6. ✅ Add file upload
7. ✅ Add rate limiting
8. ✅ Add CORS middleware

---

**Selamat! Anda telah membuat Blog API sederhana! 🎉**
