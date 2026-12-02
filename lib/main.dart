import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pages/counter_builder_page.dart';
import 'pages/counter_obx_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // GetMaterialApp wajib agar Get.snackbar & Get.defaultDialog jalan tanpa BuildContext
    return GetMaterialApp(
      title: 'Aplikasi Counter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Refactor Counter ke GetX'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Get.to(() => const CounterObxPage()),
              child: const Text('Versi Obx'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Get.to(() => const CounterBuilderPage()),
              child: const Text('Versi GetBuilder'),
            ),
          ],
        ),
      ),
    );
  }
}