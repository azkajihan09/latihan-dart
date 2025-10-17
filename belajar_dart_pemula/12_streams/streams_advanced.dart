// LATIHAN 24: Streams Advanced
// Konsep stream yang lebih advanced

import 'dart:async';

void main() async {
  print('=== STREAMS ADVANCED ===\n');

  // Contoh 1: Custom Stream Generator
  print('--- CONTOH 1: CUSTOM STREAM GENERATOR ---');
  await contohCustomStreamGenerator();

  // Contoh 2: Stream dengan Error Handling
  print('\n--- CONTOH 2: ERROR HANDLING ---');
  await contohStreamErrorHandling();

  // Contoh 3: Stream dengan pause/resume
  print('\n--- CONTOH 3: PAUSE/RESUME ---');
  await contohPauseResume();

  // Contoh 4: Stream kombinasi (merge)
  print('\n--- CONTOH 4: STREAM COMBINATION ---');
  await contohStreamCombination();

  // Contoh 5: Real-world example - Chat Messages
  print('\n--- CONTOH 5: CHAT MESSAGES ---');
  await contohChatMessages();

  print('\n=== SELESAI ===');
}

// ===== CONTOH 1: Custom Stream Generator =====

Stream<int> countStream(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(Duration(milliseconds: 300));
    yield i; // Emit value
  }
}

Stream<String> greetingStream() async* {
  yield 'Hello';
  await Future.delayed(Duration(milliseconds: 500));
  yield 'How are you?';
  await Future.delayed(Duration(milliseconds: 500));
  yield 'Goodbye!';
}

Future<void> contohCustomStreamGenerator() async {
  print('Count stream:');
  await for (int number in countStream(5)) {
    print('  Number: $number');
  }

  print('\nGreeting stream:');
  await for (String greeting in greetingStream()) {
    print('  $greeting');
  }
}

// ===== CONTOH 2: Error Handling =====

Stream<int> riskyStream() async* {
  yield 1;
  await Future.delayed(Duration(milliseconds: 100));
  yield 2;
  await Future.delayed(Duration(milliseconds: 100));
  throw Exception('Something went wrong!');
}

Future<void> contohStreamErrorHandling() async {
  try {
    await for (int value in riskyStream()) {
      print('Value: $value');
    }
  } catch (e) {
    print('❌ Error caught: $e');
  }

  // Alternative: handleError
  print('\nUsing handleError:');
  Stream<int> stream = riskyStream();

  await for (int value in stream.handleError((error) {
    print('❌ Error handled: $error');
  })) {
    print('Value: $value');
  }
}

// ===== CONTOH 3: Pause/Resume =====

Future<void> contohPauseResume() async {
  StreamController<int> controller = StreamController<int>();

  late StreamSubscription subscription;

  subscription = controller.stream.listen((data) {
    print('Data: $data');

    // Pause setelah data ke-3
    if (data == 3) {
      print('⏸️  Pausing for 1 second...');
      subscription.pause();

      Future.delayed(Duration(seconds: 1), () {
        print('▶️  Resuming...');
        subscription.resume();
      });
    }
  }, onDone: () => print('✓ Done'));

  // Add data
  for (int i = 1; i <= 6; i++) {
    controller.add(i);
    await Future.delayed(Duration(milliseconds: 200));
  }

  await controller.close();
  await Future.delayed(Duration(seconds: 2)); // Wait for pause/resume
}

// ===== CONTOH 4: Stream Combination =====

Stream<String> streamA() async* {
  yield 'A1';
  await Future.delayed(Duration(milliseconds: 300));
  yield 'A2';
  await Future.delayed(Duration(milliseconds: 300));
  yield 'A3';
}

Stream<String> streamB() async* {
  yield 'B1';
  await Future.delayed(Duration(milliseconds: 200));
  yield 'B2';
  await Future.delayed(Duration(milliseconds: 200));
  yield 'B3';
}

Future<void> contohStreamCombination() async {
  // Menggunakan StreamController untuk merge
  StreamController<String> merged = StreamController<String>();

  streamA().listen((data) => merged.add(data));
  streamB().listen((data) => merged.add(data));

  // Listen to merged stream dengan timeout
  StreamSubscription subscription = merged.stream.listen(
    (data) => print('Merged: $data'),
  );

  // Wait and close
  await Future.delayed(Duration(seconds: 2));
  await subscription.cancel();
  await merged.close();
}

// ===== CONTOH 5: Real-world Example - Chat =====

class ChatMessage {
  final String sender;
  final String message;
  final DateTime timestamp;

  ChatMessage(this.sender, this.message) : timestamp = DateTime.now();

  @override
  String toString() {
    return '[$sender] $message (${timestamp.hour}:${timestamp.minute}:${timestamp.second})';
  }
}

class ChatRoom {
  final StreamController<ChatMessage> _controller =
      StreamController<ChatMessage>.broadcast();

  Stream<ChatMessage> get messages => _controller.stream;

  void sendMessage(String sender, String message) {
    _controller.add(ChatMessage(sender, message));
  }

  void close() {
    _controller.close();
  }
}

Future<void> contohChatMessages() async {
  ChatRoom chatRoom = ChatRoom();

  // User 1 listening
  chatRoom.messages.listen((msg) {
    print('👤 User1 melihat: $msg');
  });

  // User 2 listening
  chatRoom.messages.listen((msg) {
    print('👤 User2 melihat: $msg');
  });

  // Simulate chat
  await Future.delayed(Duration(milliseconds: 200));
  chatRoom.sendMessage('Budi', 'Halo semua!');

  await Future.delayed(Duration(milliseconds: 500));
  chatRoom.sendMessage('Ani', 'Hai Budi!');

  await Future.delayed(Duration(milliseconds: 500));
  chatRoom.sendMessage('Citra', 'Halo juga!');

  await Future.delayed(Duration(milliseconds: 500));
  chatRoom.sendMessage('Budi', 'Apa kabar?');

  await Future.delayed(Duration(milliseconds: 500));
  chatRoom.close();
}
