
import 'package:flutter/material.dart';
import 'package:flutter_earth_globe/sphere_style.dart';

import 'package:orbit360/ui/screens/home_screen.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';




void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Earth Globe',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
      ),
      home:  Home(),
    );
  }
}






