import 'package:eugy_cv/ConnexionPage.dart';
import 'package:flutter/material.dart';

import 'theme.dart';

void main() => runApp(const MonCvApp());

class MonCvApp extends StatelessWidget {
  const MonCvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mon CV',
      debugShowCheckedModeBanner: false,
      theme: construireTheme(),
      home: const ConnexionPage(),
    );
  }
}
