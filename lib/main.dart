import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'splash.dart';
import 'route.dart';
import 'package:cropmentor/view/learn/learnhome.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: '/',
      debugShowCheckedModeBanner: false,
      getPages: [

        GetPage(name: '/', page: () => splash()),
        GetPage(name: '/route', page: () => routing()),
        GetPage(name: '/krisibid', page: () => Learnhome()),

        // GetPage(name: '/home', page: () => Home()),
        // GetPage(name: '/privacy', page: () => Privacypolicy()),
      ],
    );
  }
}
