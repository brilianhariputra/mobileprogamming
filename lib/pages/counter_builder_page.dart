import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_builder_controller.dart';
import '../counter_buttons.dart';
import '../counter_display.dart';

class CounterBuilderPage extends StatelessWidget {
  const CounterBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(CounterBuilderController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter - GetBuilder'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Perbedaan dengan Obx:
            // - Obx: otomatis rebuild saat variabel .obs berubah
            // - GetBuilder: manual, hanya rebuild saat controller memanggil update()
            //   (lebih ringan karena tidak memakai stream/Rx)
            GetBuilder<CounterBuilderController>(
              builder: (ctrl) => CounterDisplay(value: ctrl.count),
            ),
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