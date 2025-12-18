import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'services/booking_service.dart';
import 'screens/auth/login.dart';
import 'screens/auth/register.dart';
import 'screens/admin/admin_dashboard_screen.dart';
import 'screens/customer/customer_dashboard.dart';
import 'screens/customer/booking_screen.dart';
import 'screens/customer/booking_confirm_screen.dart';
import 'screens/customer/live_timing_screen.dart';
import 'screens/customer/leaderboard_screen.dart';
import 'screens/customer/race_history_screen.dart';
import 'screens/admin/upload_timing_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Horizon GO',
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/dashboard': (context) => const CustomerDashboard(),
        '/booking': (context) => const BookingScreen(),
        '/booking-confirm': (context) => const BookingConfirmScreen(),
        '/liveTiming': (context) => const LiveTimingScreen(),
        '/leaderboard': (context) => const LeaderboardScreen(),
        '/raceHistory': (context) => const RaceHistoryScreen(),
        '/upload-timing': (context) => const UploadTimingScreen(),

      },
    );
  }
}

