import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Профиль пользователя',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)),
      home: const MyHomePage(),
    );
  }
}

// --- user.dart (модель и ChangeNotifier) ---

class User {
  final String name;
  final int age;

  const User({required this.name, required this.age});

  User copyWith({String? name, int? age}) {
    return User(
      name: name ?? this.name,
      age: age ?? this.age,
    );
  }
}

class UserChangeNotifier extends ChangeNotifier {
  User _user = const User(name: 'Mark', age: 33);

  User get user => _user;

  void updateName(String name) {
    if (name.trim().isEmpty) return;
    _user = _user.copyWith(name: name.trim());
    notifyListeners();
  }

  void updateAge(int age) {
    _user = _user.copyWith(age: age);
    notifyListeners();
  }
}

final userChangeNotifierProvider = ChangeNotifierProvider<UserChangeNotifier>(
  (ref) => UserChangeNotifier(),
);

// --- home_page.dart ---

class MyHomePage extends ConsumerWidget {
  const MyHomePage({super.key});

  void onSubmit(WidgetRef ref, String value) {
    ref.read(userChangeNotifierProvider).updateName(value);
  }

  void onSubmitAge(WidgetRef ref, String value) {
    final parsedAge = int.tryParse(value);
    if (parsedAge != null) {
      ref.read(userChangeNotifierProvider).updateAge(parsedAge);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userChangeNotifierProvider).user;

    return Scaffold(
      appBar: AppBar(
        title: Text(user.name),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text('Возраст: ${user.age}'),
          ),
          TextField(
            decoration: const InputDecoration(
              labelText: 'Имя',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (value) => onSubmit(ref, value),
          ),
          TextField(
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Возраст',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (value) => onSubmitAge(ref, value),
          ),
        ],
      ),
    );
  }
}
