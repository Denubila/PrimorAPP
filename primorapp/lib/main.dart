import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'screens/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // Android/iOS leen la config de google-services.*
  runApp(const PrimorApp());
}


class PrimorApp extends StatelessWidget {
  
  const PrimorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Primorosa',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE91E63)),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}