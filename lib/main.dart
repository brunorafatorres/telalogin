import 'package:flutter/material.dart';
import 'package:telalogin/telaprincipal.dart';

void main() {
  runApp( MainApp());
}

class MainApp extends StatelessWidget {
   MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Telaprincipal() 
    );
  }
}
