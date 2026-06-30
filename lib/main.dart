import 'package:expense_app/expanses.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());

}
var mycolorscheme=ColorScheme.fromSeed(seedColor: const Color(0xFFA47DAB));

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'expense Tracker',
      home:  Expanses(),
      theme: ThemeData().copyWith(
        useMaterial3: true ,
        colorScheme: mycolorscheme
      ),
      
    );
  }
}

