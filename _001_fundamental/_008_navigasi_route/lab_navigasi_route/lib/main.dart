import 'package:flutter/material.dart';
import 'package:lab_navigasi_route/screens/b_second_screen.dart';
import 'package:lab_navigasi_route/screens/c_second_screen_with_data.dart';
import 'package:lab_navigasi_route/screens/d_return_data_screen.dart';
import 'package:lab_navigasi_route/screens/e_replacement_screen.dart';
import 'package:lab_navigasi_route/screens/f_another_screen.dart';
import 'screens/a_first_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => const FirstScreen(),
        '/second': (context) => const SecondScreen(),
        '/second-with-data': (context) => SecondScreenWithData(data: ModalRoute.of(context)?.settings.arguments as String),
        '/return-data': (context) => const ReturnDataScreen(),
        '/replacement': (context) => const ReplacementScreen(),
        '/another': (context) => const AnotherScreen(),
      },
    );
  }
}
