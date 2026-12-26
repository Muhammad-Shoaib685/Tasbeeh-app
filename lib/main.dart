import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tasbeeh',
      theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true),
      home: const Tasbeeh(),
    );
  }
}

class Tasbeeh extends StatefulWidget {
  const Tasbeeh({super.key});
  @override
  State<Tasbeeh> createState() => _TasbeehState();
}

class _TasbeehState extends State<Tasbeeh> {
  int count = 0;
  int index = 0;
  final List<String> zikr = ['SubhanAllah', 'Alhamdulillah', 'Allahu Akbar'];

  void tap() {
    setState(() {
      count++;
      if (count >= 33) {
        HapticFeedback.vibrate();
        count = 0;
        index = (index + 1) % zikr.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasbeeh'), backgroundColor: Colors.green, foregroundColor: Colors.white),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(zikr[index], style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.green)),
            Text('$count / 33', style: const TextStyle(fontSize: 60)),
            const SizedBox(height: 30),
            SizedBox(
              width: 180, height: 180,
              child: ElevatedButton(
                onPressed: tap,
                style: ElevatedButton.styleFrom(shape: const CircleBorder(), backgroundColor: Colors.green, foregroundColor: Colors.white),
                child: const Text('Tap', style: TextStyle(fontSize: 28)),
              ),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () => setState(() { count = 0; index = 0; }),
              child: const Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}
