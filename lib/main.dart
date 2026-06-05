import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_store/screen/LoginScreen.dart';

void main() {
  runApp(const VitaStoreApp());
}

class VitaStoreApp extends StatelessWidget {
  const VitaStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vita Store',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
      
        fontFamily: GoogleFonts.tajawal().fontFamily,
      
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFAD0C9), // Pinkish
          primary: const Color(0xFFFAD0C9),
          secondary: const Color(0xFFF5E6D3), // Beige
          surface: const Color(0xFFFAFAFA), // Off White
          onSurface: const Color(0xFF333333),
        ),
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
        appBarTheme: const AppBarTheme(
            centerTitle: true, backgroundColor: Colors.white, elevation: 0),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
