import 'package:flutter/material.dart';
import 'package:flutter_application_11/core/binding/AppBinding.dart';

import 'package:flutter_application_11/view/secreens/main_screen.dart';
import 'package:get/get.dart';
// استيراد الملفات (تأكدي من المسارات حسب ترتيبك الجديد)

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: AppBinding(),
      initialRoute: '/',
      getPages: [GetPage(name: '/', page: () => const MainScreen())],
    );
  }
}
