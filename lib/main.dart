import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Tasbeeh', home: Tasbeeh());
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
  int total = 0;
  bool big = false;
  final List<String> zikr = ['SubhanAllah', 'Alhamdulillah', 'Allahu Akbar'];
  final List<String> arabic = ['سُبْحَانَ ٱللَّٰهِ', 'ٱلْحَمْدُ لِلَّٰهِ', 'ٱللَّٰهُ أَكْبَرُ'];

  void tap() {
    HapticFeedback.lightImpact();
    setState(() {
      big = true;
      count++;
      total++;
      if (count >= 33) {
        HapticFeedback.vibrate();
        count = 0;
        index = (index + 1) % zikr.length;
      }
    });
    Future.delayed(const Duration(milliseconds: 120), () {
      if (mounted) setState(() => big = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF06281D), Color(0xFF000000)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('☪', style: TextStyle(fontSize: 44, color: Color(0xFFD4AF37))),
                const Text('Tasbeeh', style: TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.bold)),
                Text('Total: $total', style: const TextStyle(fontSize: 16, color: Color(0xFFD4AF37))),
                const SizedBox(height: 24),
                Text(arabic[index], style: const TextStyle(fontSize: 42, color: Color(0xFFD4AF37), fontWeight: FontWeight.bold)),
                Text(zikr[index], style: const TextStyle(fontSize: 24, color: Colors.white)),
                const SizedBox(height: 28),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 240, height: 240,
                      child: CircularProgressIndicator(
                        value: count / 33,
                        strokeWidth: 10,
                        backgroundColor: Colors.white12,
                        color: const Color(0xFFD4AF37),
                      ),
                    ),
                    AnimatedScale(
                      scale: big ? 1.08 : 1.0,
                      duration: const Duration(milliseconds: 120),
                      child: GestureDetector(
                        onTap: tap,
                        child: Container(
                          width: 200, height: 200,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const RadialGradient(colors: [Color(0xFF1B7A4D), Color(0xFF06281D)]),
                            border: Border.all(color: const Color(0xFFD4AF37), width: 3),
                            boxShadow: const [BoxShadow(color: Color(0xFFD4AF37), blurRadius: 25)],
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('$count', style: const TextStyle(fontSize: 64, color: Colors.white, fontWeight: FontWeight.bold)),
                                const Text('/ 33', style: TextStyle(fontSize: 18, color: Color(0xFFD4AF37))),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                TextButton(
                  onPressed: () => setState(() { count = 0; index = 0; total = 0; }),
                  child: const Text('Reset', style: TextStyle(color: Colors.white70, fontSize: 18)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
