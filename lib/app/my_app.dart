import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_serenata/routes/app_routes.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFFF5E6F3)),
        useMaterial3: true,
      ),
      getPages: routes,
      initialRoute: AppRoutes.SPLASHSCREEN,
    );
  }
}