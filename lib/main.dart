import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/auth/auth_screen.dart';
import 'screens/fisher/fisher_dashboard_screen.dart';
import 'screens/fisher/upload_catch_screen.dart';
import 'screens/consumer/consumer_marketplace_screen.dart';
import 'screens/consumer/consumer_product_detail_screen.dart';
import 'screens/fisher/safety_alert_screen.dart';

void main() {
  runApp(const JalakuApp());
}

class JalakuApp extends StatelessWidget {
  const JalakuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jalaku',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        textTheme: GoogleFonts.workSansTextTheme(),
        scaffoldBackgroundColor: const Color(0xFFF5F7F8),
      ),
      // MULAI DARI AUTH / AUNT SCREEN
      home: const AuthScreen(),
      routes: {
        '/fisher-dashboard': (_) => const FisherDashboardScreen(),
        '/upload-catch':   (_) => const UploadCatchScreen(),
        '/marketplace':    (_) => const ConsumerMarketplaceScreen(),
        '/safety-alert':   (_) => const SafetyAlertScreen(),
      },
    );
  }
}
