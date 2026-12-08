import 'package:flutter/material.dart';
import 'package:islamiapp/common/app_theme.dart';
import 'package:islamiapp/screens/home_screen.dart';
import 'package:islamiapp/tabs/quran_tabs/sura_details_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Islami App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.appTheme,
      routes: {SuraDetailsScreen.routeName: (_) => const SuraDetailsScreen()},
      home: const HomeScreen(),
    );
  }
}
