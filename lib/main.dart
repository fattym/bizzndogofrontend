import 'package:flutter/material.dart';
import './presentation/pages/welcome_page.dart'; // We will create this next

void main() {
  runApp(const RetailApp());
}

class RetailApp extends StatelessWidget {
  const RetailApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Luxe Retail',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // Modern Android/iOS look
        fontFamily: 'Inter', // Optional: if you add a custom font later
      ),
      home: const WelcomePage(), // The first screen the user sees
    );
  }
}