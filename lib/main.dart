import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/login_screen.dart';
import 'utils/app_colors.dart';

void main() {
  runApp(const ARPYApp());
}

class ARPYApp extends StatelessWidget {
  const ARPYApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ARPY',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: GoogleFonts.poppinsTextTheme(),
        scaffoldBackgroundColor: AppColors.backgroundWhite,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: IconThemeData(color: AppColors.primaryDarkBlue),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
