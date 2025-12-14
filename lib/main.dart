import 'package:flutter/material.dart';
import 'package:furniturapp/controller/cart_controller.dart';
import 'package:furniturapp/pages/home_page.dart';
import 'package:get/get.dart';

void main() {
  Get.put(CartController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}
