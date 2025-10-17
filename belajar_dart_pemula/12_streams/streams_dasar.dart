// LATIHAN 23: Streams
// Belajar tentang Stream - sequence of asynchronous events

import 'dart:async';

void main() async {
  print('=== STREAMS ===\n');

  // Contoh 1: Stream sederhana
  print('--- CONTOH 1: STREAM SEDERHANA ---');
  await contohStreamSederhana();

  // Contoh 2: Stream dengan listen
  print('\n--- CONTOH 2: STREAM LISTEN ---');
  await contohStreamListen();

  // Contoh 3: StreamController
  print('\n--- CONTOH 3: STREAM CONTROLLER ---');
  await contohStreamController();

  // Contoh 4: Broadcast Stream
  print('\n--- CONTOH 4: BROADCAST STREAM ---');
  await contohBroadcastStream();

  // Contoh 5: Stream transformations
  print('\n--- CONTOH 5: STREAM TRANSFORMATIONS ---');
  await contohStreamTransformations();

  // Contoh 6: Stream dari List
  print('\n--- CONTOH 6: STREAM DARI LIST ---');
  await contohStreamDariList();

  print('\n=== SELESAI ===');
}

// ===== CONTOH 1: Stream Sederhana =====

Future<void> contohStreamSederhana() async {
  Stream<int> counterStream = Stream.periodic(
    Duration(milliseconds: 500),
    (count) => count + 1,
  ).take(5); // Ambil 5 event pertama

  await for (int count in counterStream) {
    print('Count: $count');
  }
}

// ===== CONTOH 2: Stream dengan Listen =====

Future<void> contohStreamListen() async {
  Stream<String> messageStream = Stream.periodic(
    Duration(milliseconds: 300),
    (index) => 'Message ${index + 1}',
  ).take(4);

  StreamSubscription subscription = messageStream.listen(
    (message) {
      print('📨 Received: $message');
    },
    onError: (error) {
      print('❌ Error: $error');
    },
    onDone: () {
      print('✓ Stream completed!');
    },
  );

  // Tunggu sampai stream selesai
  await subscription.asFuture();
}

// ===== CONTOH 3: StreamController =====

Future<void> contohStreamController() async {
  // Create StreamController
  StreamController<String> controller = StreamController<String>();

  // Listen to stream
  controller.stream.listen(
    (data) => print('Data: $data'),
    onDone: () => print('Stream closed'),
  );

  // Add data to stream
  controller.add('Hello');
  await Future.delayed(Duration(milliseconds: 100));

  controller.add('Dart');
  await Future.delayed(Duration(milliseconds: 100));

  controller.add('Streams');
  await Future.delayed(Duration(milliseconds: 100));

  // Close stream
  await controller.close();
}

// ===== CONTOH 4: Broadcast Stream =====

Future<void> contohBroadcastStream() async {
  // Broadcast stream bisa punya multiple listeners
  StreamController<int> controller = StreamController<int>.broadcast();

  // Listener 1
  controller.stream.listen((data) => print('Listener 1: $data'));

  // Listener 2
  controller.stream.listen((data) => print('Listener 2: $data'));

  // Add data
  controller.add(1);
  await Future.delayed(Duration(milliseconds: 100));

  controller.add(2);
  await Future.delayed(Duration(milliseconds: 100));

  controller.add(3);
  await Future.delayed(Duration(milliseconds: 100));

  await controller.close();
}

// ===== CONTOH 5: Stream Transformations =====

Future<void> contohStreamTransformations() async {
  Stream<int> numbers = Stream.fromIterable([1, 2, 3, 4, 5]);

  // Map transformation
  print('Map (x * 2):');
  await for (int doubled in numbers.map((n) => n * 2)) {
    print('  $doubled');
  }

  // Where (filter)
  print('\nWhere (even numbers):');
  Stream<int> numbers2 = Stream.fromIterable([1, 2, 3, 4, 5, 6]);
  await for (int even in numbers2.where((n) => n % 2 == 0)) {
    print('  $even');
  }

  // Take
  print('\nTake (first 3):');
  Stream<int> numbers3 = Stream.fromIterable([1, 2, 3, 4, 5]);
  await for (int n in numbers3.take(3)) {
    print('  $n');
  }
}

// ===== CONTOH 6: Stream dari List =====

Future<void> contohStreamDariList() async {
  List<String> fruits = ['Apple', 'Banana', 'Cherry', 'Durian'];

  Stream<String> fruitStream = Stream.fromIterable(fruits);

  await for (String fruit in fruitStream) {
    print('🍎 $fruit');
    await Future.delayed(Duration(milliseconds: 200));
  }
}
