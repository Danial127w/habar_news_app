import 'package:flutter/material.dart';
import 'ui/mainz.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    print('App started');
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Habar',
      theme: ThemeData(primarySwatch: Colors.deepOrange),
      home: const MainZ(),
    );
  }
}
