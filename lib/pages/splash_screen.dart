import 'dart:async';
import 'package:flutter/material.dart';
import 'login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 1400), () {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const LoginPage()));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF0B0F1A), Color(0xFF091027)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              height: 120, width: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(colors: [Color(0xFF374ABE), Color(0xFF6C5CE7)]),
                boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 12, offset: Offset(0,6))],
              ),
              child: const Center(child: Icon(Icons.car_rental, size:56, color: Colors.white)),
            ),
            const SizedBox(height:16),
            Text('RC RENTAL', style: Theme.of(context).textTheme.headlineSmall?.copyWith(letterSpacing: 1.2)),
          ]),
        ),
      ),
    );
  }
}
