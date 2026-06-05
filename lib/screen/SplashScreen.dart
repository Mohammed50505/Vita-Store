import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_store/screen/mainscrren.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAD0C9),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.checkroom, size: 100, color: Colors.white),
            const SizedBox(height: 20),
            Text(
              "Vita Store",
              style: GoogleFonts.tajawal(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              "أناقتكِ حياه",
              style: GoogleFonts.tajawal(fontSize: 16, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}