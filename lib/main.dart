import 'package:flutter/material.dart';
import 'package:face_app/config/theme.dart';
import 'package:face_app/screens/menu_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      bottom: true,
      child: MaterialApp(
        title: 'Face Recognition',
        theme: AppTheme.lightTheme,
        home: const MenuScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
