// import 'package:chat_app/firebase_options.dart';
// import 'package:chat_app/screens/auth_screen.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: AuthScreen(),
//     );
//   }
// }
import 'package:chat_app/screens/auth_screen.dart';
import 'package:chat_app/screens/upload_image.dart';
import 'package:chat_app/thems/app_them.dart';
import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // تحميل الثيم قبل تشغيل التطبيق
  final prefs = await SharedPreferences.getInstance();
  final isDarkMode = prefs.getBool('isDarkMode') ?? false;
  await Supabase.initialize(
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Implc3pmaWllZ3hveWNsb25zc2V3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjAzMTU0MTQsImV4cCI6MjA3NTg5MTQxNH0.eTsGVnav9dsqFBNLc9_5F3gSd9B-7qgg1LwE0vyTZWI",
    url: "https://jeszfiiegxoyclonssew.supabase.co",
  );

  runApp(
    DevicePreview(
      enabled: true,
      tools: const [...DevicePreview.defaultTools],
      builder: (context) => MyApp(isDarkMode: isDarkMode),
    ),
  );
}

class MyApp extends StatefulWidget {
  final bool isDarkMode;

  const MyApp({super.key, required this.isDarkMode});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late bool _isDarkMode;

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.isDarkMode;
  }

  // هتستدعيها صفحة الإعدادات لما المستخدم يغيّر الثيم
  void _onThemeChanged(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', value);
    setState(() {
      _isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chat App',
      theme: _isDarkMode ? AppThemes.darkTheme : AppThemes.lightTheme,
      home: AuthScreen(
        onThemeChanged: _onThemeChanged,
        isDarkMode: _isDarkMode,
      ),
    );
  }
}
