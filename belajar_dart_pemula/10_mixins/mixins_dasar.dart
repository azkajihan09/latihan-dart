// LATIHAN 20: Mixins
// Belajar tentang Mixins - cara berbagi kode antar class tanpa inheritance

void main() {
  print('=== MIXINS ===\n');

  // Contoh 1: Mixin dasar
  print('--- CONTOH 1: MIXIN DASAR ---');
  Duck duck = Duck();
  duck.swim();
  duck.fly();
  print('');

  // Contoh 2: Multiple mixins
  print('--- CONTOH 2: MULTIPLE MIXINS ---');
  SuperHero hero = SuperHero('Superman');
  hero.introduce();
  hero.walk();
  hero.fly();
  hero.shoot();
  print('');

  // Contoh 3: Mixin dengan properties
  print('--- CONTOH 3: MIXIN DENGAN PROPERTIES ---');
  SmartPhone phone = SmartPhone('Samsung Galaxy', 5000);
  phone.info();
  phone.charge(20);
  phone.charge(50);
  phone.useBattery(30);
  print('');

  // Contoh 4: Order of mixins
  print('--- CONTOH 4: ORDER OF MIXINS ---');
  Dog dog = Dog('Buddy');
  dog.introduce();
  dog.makeSound(); // Method dari Animal, override di mixin
  print('');

  Cat cat = Cat('Whiskers');
  cat.introduce();
  cat.makeSound();
  print('');

  // Contoh 5: Mixin dengan abstract
  print('--- CONTOH 5: MIXIN SEBAGAI TEMPLATE ---');
  Rectangle rect = Rectangle(10, 5);
  rect.displayInfo();
  print('');

  Circle circle = Circle(7);
  circle.displayInfo();
  print('');
}

// ===== CONTOH 1: Mixin Dasar =====

mixin Swimmer {
  void swim() {
    print('🏊 Sedang berenang...');
  }
}

mixin Flyer {
  void fly() {
    print('🦅 Sedang terbang...');
  }
}

class Duck with Swimmer, Flyer {
  // Duck bisa berenang dan terbang berkat mixin
}

// ===== CONTOH 2: Multiple Mixins =====

mixin Walker {
  void walk() {
    print('🚶 Berjalan dengan kaki');
  }
}

mixin Shooter {
  void shoot() {
    print('🔫 Menembak laser!');
  }
}

class SuperHero with Walker, Flyer, Shooter {
  String name;

  SuperHero(this.name);

  void introduce() {
    print('Saya adalah $name!');
  }
}

// ===== CONTOH 3: Mixin dengan Properties =====

mixin Battery {
  int _batteryLevel = 100;

  int get batteryLevel => _batteryLevel;

  void charge(int amount) {
    _batteryLevel += amount;
    if (_batteryLevel > 100) _batteryLevel = 100;
    print('🔋 Charging... Battery: $_batteryLevel%');
  }

  void useBattery(int amount) {
    _batteryLevel -= amount;
    if (_batteryLevel < 0) _batteryLevel = 0;
    print('📱 Using battery... Battery: $_batteryLevel%');
  }
}

class SmartPhone with Battery {
  String model;

  SmartPhone(this.model, int initialBattery) {
    _batteryLevel = initialBattery;
  }

  void info() {
    print('Smartphone: $model, Battery: $batteryLevel%');
  }
}

// ===== CONTOH 4: Order of Mixins =====

class Animal {
  String name;

  Animal(this.name);

  void makeSound() {
    print('Some animal sound...');
  }
}

mixin Barking {
  void makeSound() {
    print('🐕 Woof woof!');
  }
}

mixin Meowing {
  void makeSound() {
    print('🐱 Meow meow!');
  }
}

// Mixin paling kanan yang digunakan (Barking)
class Dog extends Animal with Barking {
  Dog(String name) : super(name);

  void introduce() {
    print('Saya anjing bernama $name');
  }
}

// Mixin paling kanan yang digunakan (Meowing)
class Cat extends Animal with Meowing {
  Cat(String name) : super(name);

  void introduce() {
    print('Saya kucing bernama $name');
  }
}

// ===== CONTOH 5: Mixin sebagai Template =====

mixin Shape {
  double getArea();
  double getPerimeter();

  void displayInfo() {
    print('Area: ${getArea()}');
    print('Perimeter: ${getPerimeter()}');
  }
}

class Rectangle with Shape {
  double width;
  double height;

  Rectangle(this.width, this.height);

  @override
  double getArea() {
    return width * height;
  }

  @override
  double getPerimeter() {
    return 2 * (width + height);
  }
}

class Circle with Shape {
  double radius;

  Circle(this.radius);

  @override
  double getArea() {
    return 3.14159 * radius * radius;
  }

  @override
  double getPerimeter() {
    return 2 * 3.14159 * radius;
  }
}
