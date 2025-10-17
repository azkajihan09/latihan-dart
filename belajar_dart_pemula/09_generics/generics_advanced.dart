// LATIHAN 19: Generic Advanced
// Konsep generic yang lebih advanced

void main() {
  print('=== GENERIC ADVANCED ===\n');

  // Contoh 1: Multiple Type Parameters
  print('--- CONTOH 1: MULTIPLE TYPE PARAMETERS ---');
  Result<String, int> result1 = Result.success('Berhasil!', 200);
  print('Success: ${result1.data}, Code: ${result1.code}');

  Result<String, String> result2 = Result.error('Gagal!', 'ERROR_404');
  print('Error: ${result2.data}, Code: ${result2.code}');

  // Contoh 2: Generic Cache
  print('\n--- CONTOH 2: GENERIC CACHE ---');
  Cache<String> stringCache = Cache();
  stringCache.put('user_1', 'Budi Santoso');
  stringCache.put('user_2', 'Ani Wijaya');

  print('Get user_1: ${stringCache.get('user_1')}');
  print('Contains user_3: ${stringCache.contains('user_3')}');
  print('Cache size: ${stringCache.size}');

  Cache<int> intCache = Cache();
  intCache.put('score', 100);
  print('\nScore: ${intCache.get('score')}');

  // Contoh 3: Generic Tree
  print('\n--- CONTOH 3: GENERIC TREE NODE ---');
  TreeNode<int> root = TreeNode(10);
  root.addChild(TreeNode(5));
  root.addChild(TreeNode(15));
  root.children[0].addChild(TreeNode(3));
  root.children[0].addChild(TreeNode(7));

  print('Root: ${root.value}');
  print('Children: ${root.children.map((c) => c.value).toList()}');
  print(
    'Grandchildren of first child: ${root.children[0].children.map((c) => c.value).toList()}',
  );

  // Contoh 4: Generic with Comparable
  print('\n--- CONTOH 4: GENERIC COMPARABLE ---');
  print('Max dari 10 dan 20: ${findMax(10, 20)}');
  print('Max dari 3.14 dan 2.71: ${findMax(3.14, 2.71)}');
  print('Max dari "apple" dan "banana": ${findMax("apple", "banana")}');

  // Contoh 5: Generic Either (Success/Failure)
  print('\n--- CONTOH 5: EITHER TYPE ---');
  Either<String, int> success = Either.right(42);
  success.fold(
    (error) => print('Error: $error'),
    (value) => print('Success: $value'),
  );

  Either<String, int> failure = Either.left('Something went wrong');
  failure.fold(
    (error) => print('Error: $error'),
    (value) => print('Success: $value'),
  );

  // Contoh 6: Generic Builder Pattern
  print('\n--- CONTOH 6: BUILDER PATTERN ---');
  PersonBuilder builder = PersonBuilder()
    ..name = 'Budi'
    ..age = 25
    ..city = 'Jakarta';

  Person person = builder.build();
  print('Person: ${person.name}, ${person.age}, ${person.city}');

  // Contoh 7: Generic Queue
  print('\n--- CONTOH 7: GENERIC QUEUE ---');
  Queue<String> queue = Queue();
  queue.enqueue('First');
  queue.enqueue('Second');
  queue.enqueue('Third');

  print('Queue: ${queue.items}');
  print('Dequeue: ${queue.dequeue()}');
  print('Front: ${queue.front()}');
  print('Queue now: ${queue.items}');
}

// ===== CONTOH 1: Multiple Type Parameters =====

class Result<T, C> {
  final T data;
  final C code;
  final bool isSuccess;

  Result.success(this.data, this.code) : isSuccess = true;
  Result.error(this.data, this.code) : isSuccess = false;
}

// ===== CONTOH 2: Generic Cache =====

class Cache<T> {
  final Map<String, T> _cache = {};

  void put(String key, T value) {
    _cache[key] = value;
  }

  T? get(String key) {
    return _cache[key];
  }

  bool contains(String key) {
    return _cache.containsKey(key);
  }

  void remove(String key) {
    _cache.remove(key);
  }

  void clear() {
    _cache.clear();
  }

  int get size => _cache.length;
}

// ===== CONTOH 3: Generic Tree =====

class TreeNode<T> {
  T value;
  List<TreeNode<T>> children = [];

  TreeNode(this.value);

  void addChild(TreeNode<T> child) {
    children.add(child);
  }

  bool get isLeaf => children.isEmpty;
}

// ===== CONTOH 4: Generic with Comparable =====

T findMax<T extends Comparable>(T a, T b) {
  return a.compareTo(b) > 0 ? a : b;
}

// ===== CONTOH 5: Either Type =====

class Either<L, R> {
  final L? _left;
  final R? _right;
  final bool isLeft;

  Either.left(L value) : _left = value, _right = null, isLeft = true;

  Either.right(R value) : _left = null, _right = value, isLeft = false;

  void fold(Function(L) onLeft, Function(R) onRight) {
    if (isLeft) {
      onLeft(_left as L);
    } else {
      onRight(_right as R);
    }
  }
}

// ===== CONTOH 6: Builder Pattern =====

class Person {
  String name;
  int age;
  String city;

  Person(this.name, this.age, this.city);
}

class PersonBuilder {
  String? name;
  int? age;
  String? city;

  Person build() {
    return Person(name ?? '', age ?? 0, city ?? '');
  }
}

// ===== CONTOH 7: Generic Queue =====

class Queue<T> {
  final List<T> _items = [];

  void enqueue(T item) {
    _items.add(item);
  }

  T? dequeue() {
    if (_items.isEmpty) return null;
    return _items.removeAt(0);
  }

  T? front() {
    if (_items.isEmpty) return null;
    return _items.first;
  }

  bool get isEmpty => _items.isEmpty;
  int get length => _items.length;
  List<T> get items => _items;
}
