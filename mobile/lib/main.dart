import 'package:flutter/material.dart';

import 'core/constants/app_colors.dart';

// Splash & Welcome
import 'screens/splash/Home_screen.dart'; // Contains SplashScreen
import 'screens/welcome/welcome_screen.dart';

// Auth Screens
import 'screens/auth/login_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/auth/otp_screen.dart';
import 'screens/auth/waiting_validator_screen.dart';

// Register Screens
import 'screens/auth/register/register_step1_screen.dart';
import 'screens/auth/register/register_step2_screen.dart';
import 'screens/auth/register/register_step3_screen.dart';
import 'screens/auth/register/register_step4_screen.dart';

// Member Screens
import 'screens/member/home_screen.dart';
import 'screens/member/donation_screen.dart';
import 'screens/member/announcement_screen.dart';
import 'screens/member/profile_screen.dart';

// Pasteur Screens
import 'screens/pasteur/home_screen.dart' as pasteur_screens;

// Treasurer Screens
import 'screens/treasurer/home__screen.dart' as treasurer_screens;

// Deacon Screens
import 'screens/deacon/home_screen.dart' as deacon_screens;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Plus tard nous initialiserons Firebase ici
  // await Firebase.initializeApp();

  runApp(const GodPuireApp());
}

class GodPuireApp extends StatelessWidget {
  const GodPuireApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GodPuiré',
      debugShowCheckedModeBanner: false,

      // ================= THEME =================

      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.secondary,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.secondary,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 60),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: Colors.grey.shade300,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.primary,
              width: 2,
            ),
          ),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
          headlineMedium: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            color: Colors.black87,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
      ),

      // ================= FIRST SCREEN =================

      home: const WelcomeScreen(),

      // ================= ROUTES =================

      routes: {
        // Welcome
        '/welcome': (context) => const WelcomeScreen(),

        // Authentication
        '/login': (context) => const LoginScreen(),

        '/forgot-password': (context) => const ForgotPasswordScreen(),

        '/otp': (context) => const OtpScreen(),

        '/waiting': (context) => const WaitingValidatorScreen(),

        // Register Steps
        '/register-step1': (context) => const RegisterStep1Screen(),

        '/register-step2': (context) => const RegisterStep2Screen(),

        '/register-step3': (context) => const RegisterStep3Screen(),

        '/register-step4': (context) => const RegisterStep4Screen(),

        // Member Area
        '/member-home': (context) => const MemberHomeScreen(),
        '/donation': (context) => const DonationScreen(),
        '/announcement': (context) => const AnnouncementScreen(),
        '/profile': (context) => const ProfileScreen(),

        // Pasteur Area
        '/pastor-home': (context) => const pasteur_screens.HomeScreen(),

        // Treasurer Area
        '/treasurer-home': (context) => const treasurer_screens.HomeScreen(),

        // Deacon Area
        '/deacon-home': (context) => const deacon_screens.HomeScreen(),
      },
    );
  }
}
