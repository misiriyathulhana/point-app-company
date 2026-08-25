import 'package:flutter/material.dart';
import 'package:voucher_company/screens/modules_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Voucher Company',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: ModulesScreen(),
    );
  }
}
