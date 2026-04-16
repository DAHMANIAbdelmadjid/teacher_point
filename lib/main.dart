import 'package:flutter/material.dart';
import 'package:teacher_point/screen/download.dart';
import 'package:teacher_point/screen/home.dart';
import 'package:teacher_point/screen/refresh.dart';
import 'package:teacher_point/screen/upload.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;

  final List<Widget> pages = [
    HomeScreen(),
    UploadScreen(),
    RefreshScreen(),
    DownloadScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0052CC),
          primary: const Color(0xFF0052CC),
          onPrimary: Colors.white,
          primaryContainer: const Color(0xFFD6E4FF),
          onPrimaryContainer: const Color(0xFF001B3D),
          surface: const Color(0xFFF8FAFC),
          onSurface: const Color(0xFF0F172A),
          secondary: const Color(0xFF64748B),
          error: const Color(0xFFEF4444),
        ),
        textTheme: const TextTheme(
          displayMedium: TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.bold,
            color: Color(0xFF0F172A),
          ),
          bodyLarge: TextStyle(fontFamily: 'Manrope', color: Color(0xFF334155)),
        ),
        cardTheme: CardTheme(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey.shade200),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0052CC),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          ),
        ),
        appBarTheme: AppBarTheme(
          titleTextStyle: TextStyle(
            color: Color(0xFF0052CC),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      builder: (context, child) {
        return Directionality(textDirection: TextDirection.rtl, child: child!);
      },
      home: Scaffold(
        body: pages[currentIndex],

        bottomNavigationBar: Directionality(
          textDirection: TextDirection.rtl,
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: currentIndex,
            onTap: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'الرئيسية',
              ),
              BottomNavigationBarItem(icon: Icon(Icons.upload), label: 'رفع'),
              BottomNavigationBarItem(
                icon: Icon(Icons.refresh),
                label: 'الحالة',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.download),
                label: 'النتائج',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
