import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:latihan_filestorage/provider/file_provider.dart';
import 'package:latihan_filestorage/service/file_service.dart';

import 'package:latihan_filestorage/screen/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider(create: (context) => FileService()),
        ChangeNotifierProvider(
          create: (context) => FileProvider(context.read<FileService>()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }


}
