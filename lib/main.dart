import 'package:flutter/material.dart';
import 'data/db.dart';
import 'theme_data.dart';
import 'screens/home.dart';
import 'navigator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //Cancella il DB
  await DatabaseHelper().delete();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gym Log',
      theme: ThemeColors.darkTheme(),
      onGenerateRoute: RouteGenerator.generateRoute,
      home: const HomePage(),
    );
  }
}