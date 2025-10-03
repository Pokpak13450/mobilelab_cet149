import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'screen/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('th', null); // โหลด locale ภาษาไทย

  runApp(const RMUTRApp());
}

class RMUTRApp extends StatelessWidget {
  const RMUTRApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RMUTR Activities',
      theme: ThemeData(
        // ✅ โทนฟ้า
        primaryColor: const Color(0xFF42A5F5), // ฟ้าหลัก
        scaffoldBackgroundColor: const Color(0xFFE3F2FD), // ฟ้าอ่อนพื้นหลัง
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2196F3), // ฟ้าเข้ม AppBar
          foregroundColor: Colors.white,       // ตัวหนังสือ AppBar
          elevation: 2,
          centerTitle: true,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF64B5F6), // ปุ่มลอย
        ),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: const Color(0xFF90CAF9), // accent
        ),
      ),
      home: const HomePage(),
    );
  }
}
