import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // GetMaterialApp = MaterialApp versi GetX.
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Kuliner',
      initialRoute: Routes.login,
      getPages: Routes.myPages,
    );
  }
}