import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_controller.dart';
import '../counter_buttons.dart';
import '../counter_display.dart';

class CounterObxPage extends StatelessWidget {
  const CounterObxPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(CounterController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter - Obx'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Obx: reaktif otomatis, memantau variabel .obs (c.count)
            Obx(() => CounterDisplay(value: c.count.value)),
            const SizedBox(height: 32),
            CounterButtons(
              onAdd: c.add,
              onSubtract: c.subtract,
              onReset: c.confirmReset,
            ),
          ],
        ),
      ),
    );
  }
}