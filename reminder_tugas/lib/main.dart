import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ReminderTugasApp());
}

class ReminderTugasApp extends StatelessWidget {
  const ReminderTugasApp({super.key});

  Route _route(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, animation, secondaryAnimation) => page,
      transitionsBuilder: (_, animation, secondaryAnimation, child) {
        final tween = Tween(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOutCubic));

        return SlideTransition(
          position: animation.drive(tween),
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reminder Tugas',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F1115),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE5E7EB),
          onPrimary: Color(0xFF0F1115),
          surface: Color(0xFF171A21),
          onSurface: Color(0xFFF5F7FA),
          secondary: Color(0xFFA7B0BE),
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Color(0xFF0F1115),
          foregroundColor: Color(0xFFF5F7FA),
          surfaceTintColor: Color(0xFF0F1115),
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF171A21),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2A2F3A)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2A2F3A)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB), width: 1.2),
          ),
          hintStyle: const TextStyle(color: Color(0xFF778090)),
          labelStyle: const TextStyle(color: Color(0xFFA7B0BE)),
        ),
      ),
      home: const HomeScreen(),
      onGenerateRoute: (settings) {
        if (settings.name == '/home') return _route(const HomeScreen());
        return null;
      },
    );
  }
}
