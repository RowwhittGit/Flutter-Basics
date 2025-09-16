import 'package:device_preview/device_preview.dart';
import 'package:fitness/dashboard.dart';
import 'package:fitness/dashboard2.dart';
import 'package:fitness/demoClass2.dart';
import 'package:fitness/loginPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(DevicePreview(builder: (context) => const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      builder: DevicePreview.appBuilder,
      // home: Dashboard(),
      home: Loginpage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
