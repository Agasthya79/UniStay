import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart'; //
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:student_accommodation/LandingPage.dart';
import 'package:student_accommodation/LoginPage.dart';

Future<void> main() async {
  // 1. Ensure Flutter bindings are ready
  WidgetsFlutterBinding.ensureInitialized();

  // 2. LOAD YOUR .ENV FILE FIRST
  await dotenv.load(fileName: ".env");

  // 3. Initialize Supabase using the loaded keys
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );

  runApp(const MyApp());
}

// Global variable to access Supabase anywhere in your app
final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniStay',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Auth Check: If session exists, go to LandingPage
      home: supabase.auth.currentSession != null
          ? const LandingPage()
          : const LoginPage(),
    );
  }
}
//flutter run -d web-server --web-port=8080 --web-hostname=0.0.0.0