import 'package:counter_getx/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
     
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
