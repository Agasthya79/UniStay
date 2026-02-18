import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:student_accommodation/LandingPage.dart';
import 'package:student_accommodation/LoginPage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Check if we are using production/web keys
  bool isWebProduction = const String.fromEnvironment('SUPABASE_URL').isNotEmpty;

  // 2. Load .env only for local development
  // We use a try-catch to prevent a 404 crash on GitHub Pages
  if (!isWebProduction) {
    try {
      await dotenv.load(fileName: ".env");
    } catch (e) {
      debugPrint("Warning: .env file not found, using Environment variables.");
    }
  }

  // 3. Initialize Supabase
  await Supabase.initialize(
    url: isWebProduction
        ? const String.fromEnvironment('SUPABASE_URL')
        : dotenv.env['SUPABASE_URL']!,
    anonKey: isWebProduction
        ? const String.fromEnvironment('SUPABASE_ANON_KEY')
        : dotenv.env['SUPABASE_ANON_KEY']!,
  );

  runApp(const MyApp());
}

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
      home: supabase.auth.currentSession != null
          ? const LandingPage()
          : const LoginPage(),
    );
  }
}
//flutter run -d web-server --web-port=8080 --web-hostname=0.0.0.0