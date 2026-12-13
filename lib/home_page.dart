import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers.dart';

class MyHomePage extends ConsumerWidget {
  const MyHomePage({super.key});

  void onSubmit(WidgetRef ref, String value) {
    ref.read(userProvider.notifier).updateName(value);
  }

  void onSubmitAge(WidgetRef ref, String value) {
    final age = int.tryParse(value);

    if (age != null) {
      ref.read(userProvider.notifier).updateAge(age);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userName = ref.watch(userProvider.select((user) => user.name));

    final userAge = ref.watch(userProvider.select((user) => user.age));

    ref.listen<int>(userProvider.select((user) => user.age), (
      previousAge,
      currentAge,
    ) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Age changed: $previousAge → $currentAge')),
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(userName.isEmpty ? 'User Profile' : userName),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Enter your name'),
              onSubmitted: (value) => onSubmit(ref, value),
            ),
            const SizedBox(height: 16),
            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Enter your age'),
              onSubmitted: (value) => onSubmitAge(ref, value),
            ),
            const SizedBox(height: 20),
            Text('Age: $userAge', style: const TextStyle(fontSize: 22)),
          ],
        ),
      ),
    );
  }
}
