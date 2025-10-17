// LATIHAN 21: Mixins Advanced
// Konsep mixin yang lebih advanced dengan 'on' keyword

void main() async {
  print('=== MIXINS ADVANCED ===\n');

  // Contoh 1: Mixin dengan 'on' keyword
  print('--- CONTOH 1: MIXIN WITH ON ---');
  ElectricCar tesla = ElectricCar('Tesla Model 3', 'Electric');
  tesla.info();
  tesla.start();
  tesla.charge();
  print('');

  // Contoh 2: Logging mixin
  print('--- CONTOH 2: LOGGING MIXIN ---');
  UserService userService = UserService();
  userService.createUser('Budi');
  userService.deleteUser('Ani');
  print('');

  // Contoh 3: Validation mixin
  print('--- CONTOH 3: VALIDATION MIXIN ---');
  UserForm form = UserForm();
  form.username = 'budi123';
  form.email = 'budi@email.com';
  form.age = 25;

  if (form.validate()) {
    print('✓ Form valid! Submit data...');
  }

  print('');
  UserForm invalidForm = UserForm();
  invalidForm.username = 'ab'; // Too short
  invalidForm.email = 'invalid'; // Invalid email
  invalidForm.age = 15; // Too young

  if (!invalidForm.validate()) {
    print('❌ Form tidak valid!');
  }
  print('');

  // Contoh 4: Timestampable mixin
  print('--- CONTOH 4: TIMESTAMPABLE ---');
  BlogPost post = BlogPost('Belajar Dart', 'Dart is awesome!');
  post.info();

  await Future.delayed(Duration(seconds: 1));
  post.update('Dart is super awesome!');
  post.info();
  print('');

  // Contoh 5: Serializable mixin
  print('--- CONTOH 5: SERIALIZABLE ---');
  Product product = Product(1, 'Laptop', 10000000);
  product.info();

  Map<String, dynamic> json = product.toJson();
  print('JSON: $json');

  Product fromJson = Product.fromJson(json);
  print('From JSON: ${fromJson.name}, Rp${fromJson.price}');
}

// ===== CONTOH 1: Mixin dengan 'on' keyword =====
// Mixin hanya bisa digunakan pada class yang extends Vehicle

class Vehicle {
  String name;
  String type;

  Vehicle(this.name, this.type);

  void start() {
    print('$name started');
  }

  void info() {
    print('Vehicle: $name ($type)');
  }
}

// Mixin ini hanya bisa digunakan pada class yang extends Vehicle
mixin Electric on Vehicle {
  int batteryLevel = 100;

  void charge() {
    batteryLevel = 100;
    print('🔋 $name fully charged!');
  }

  @override
  void start() {
    if (batteryLevel > 0) {
      print('⚡ $name started silently (Electric)');
    } else {
      print('❌ Battery empty! Charge first.');
    }
  }
}

class ElectricCar extends Vehicle with Electric {
  ElectricCar(String name, String type) : super(name, type);
}

// ===== CONTOH 2: Logging Mixin =====

mixin Logging {
  void log(String message) {
    print('[${DateTime.now()}] LOG: $message');
  }

  void logInfo(String message) {
    print('[${DateTime.now()}] ℹ️  INFO: $message');
  }

  void logError(String message) {
    print('[${DateTime.now()}] ❌ ERROR: $message');
  }
}

class UserService with Logging {
  void createUser(String name) {
    logInfo('Creating user: $name');
    // Simulate user creation
    log('User $name created successfully');
  }

  void deleteUser(String name) {
    logInfo('Deleting user: $name');
    // Simulate error
    logError('Failed to delete user $name - Permission denied');
  }
}

// ===== CONTOH 3: Validation Mixin =====

mixin Validatable {
  final List<String> _errors = [];

  List<String> get errors => _errors;
  bool get isValid => _errors.isEmpty;

  void clearErrors() {
    _errors.clear();
  }

  void addError(String error) {
    _errors.add(error);
  }

  bool validate() {
    clearErrors();
    performValidation();

    if (_errors.isNotEmpty) {
      print('Validation errors:');
      for (var error in _errors) {
        print('  - $error');
      }
      return false;
    }
    return true;
  }

  void performValidation(); // Must be implemented
}

class UserForm with Validatable {
  String username = '';
  String email = '';
  int age = 0;

  @override
  void performValidation() {
    if (username.length < 5) {
      addError('Username must be at least 5 characters');
    }
    if (!email.contains('@')) {
      addError('Email must contain @');
    }
    if (age < 18) {
      addError('Age must be at least 18');
    }
  }
}

// ===== CONTOH 4: Timestampable =====

mixin Timestampable {
  DateTime? createdAt;
  DateTime? updatedAt;

  void onCreate() {
    createdAt = DateTime.now();
    updatedAt = DateTime.now();
  }

  void onUpdate() {
    updatedAt = DateTime.now();
  }
}

class BlogPost with Timestampable {
  String title;
  String content;

  BlogPost(this.title, this.content) {
    onCreate();
  }

  void update(String newContent) {
    content = newContent;
    onUpdate();
  }

  void info() {
    print('Post: $title');
    print('Created: $createdAt');
    print('Updated: $updatedAt');
  }
}

// ===== CONTOH 5: Serializable =====

mixin Serializable {
  Map<String, dynamic> toJson();
}

class Product with Serializable {
  int id;
  String name;
  double price;

  Product(this.id, this.name, this.price);

  @override
  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'price': price};
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(json['id'], json['name'], json['price']);
  }

  void info() {
    print('Product: $name (ID: $id), Price: Rp$price');
  }
}
