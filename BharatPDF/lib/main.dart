import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Import provider
import 'package:BharatPDF/theme_notifier.dart'; // Import ThemeNotifier
import 'package:BharatPDF/welcome_screen.dart';
import 'package:BharatPDF/app_drawer.dart'; // Ensure AppDrawer is imported if WelcomeScreen uses it directly or indirectly

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeNotifier(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Access the ThemeNotifier
    final themeNotifier = Provider.of<ThemeNotifier>(context);

    return MaterialApp(
      title: 'BharatPDF',
      themeMode: themeNotifier.themeMode, // Use themeMode from ThemeNotifier
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: Colors.deepPurple, // Updated seed color for consistency
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.deepPurple, // Same seed color for dark theme
      ),
      home: const WelcomeScreen(), // WelcomeScreen is the initial screen
      // If you plan to use named routes for drawer navigation, define them here
      // routes: {
      //   '/': (context) => const WelcomeScreen(),
      //   '/old_school_tools': (context) => const OldSchoolToolsPage(),
      //   '/new_school_tools': (context) => const NewSchoolToolsPage(),
      //   '/file_manager': (context) => const FileManagerPage(),
      //   '/settings': (context) => const SettingsPage(),
      // },
    );
  }
}
