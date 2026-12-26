import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Tasbeeh());
  }
}

class Tasbeeh extends StatefulWidget {
  const Tasbeeh({super.key});
  @override
  State<Tasbeeh> createState() => _TasbeehState();
}

class _TasbeehState extends State<Tasbeeh> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasbeeh App')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('SubhanAllah', style: TextStyle(fontSize: 32)),
            Text('$count', style: const TextStyle(fontSize: 60)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => setState(() => count++),
              child: const Text('SubhanAllah'),
            ),
            TextButton(
              onPressed: () => setState(() => count = 0),
              child: const Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}
