import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

/// Versi GetBuilder: nilai int biasa, UI hanya rebuild saat update() dipanggil
class CounterBuilderController extends GetxController {
  int count = 0;

  @override
  void onInit() {
    super.onInit();
    debugPrint('Counter (GetBuilder) dimulai');
  }

  @override
  void onClose() {
    debugPrint('Counter (GetBuilder) ditutup');
    super.onClose();
  }

  void add() {
    count++;
    update(); // wajib dipanggil manual
    if (count % 10 == 0) {
      Get.snackbar(
        'Selamat!',
        'Counter mencapai $count',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void subtract() {
    if (count > 0) {
      count--;
      update();
    }
  }

  void confirmReset() {
    Get.defaultDialog(
      title: 'Konfirmasi',
      middleText: 'Yakin reset?',
      textConfirm: 'Ya',
      textCancel: 'Batal',
      onConfirm: () {
        count = 0;
        update();
        Get.back();
      },
    );
  }
}