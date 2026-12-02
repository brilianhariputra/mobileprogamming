import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

/// Versi Obx: nilai memakai .obs, UI update otomatis tanpa setState()/update()
class CounterController extends GetxController {
  final count = 0.obs;

  @override
  void onInit() {
    super.onInit();
    debugPrint('Counter dimulai');
  }

  @override
  void onClose() {
    debugPrint('Counter ditutup');
    super.onClose();
  }

  void add() {
    count.value++;
    if (count.value % 10 == 0) {
      Get.snackbar(
        'Selamat!',
        'Counter mencapai ${count.value}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void subtract() {
    if (count.value > 0) {
      count.value--;
    }
  }

  void confirmReset() {
    Get.defaultDialog(
      title: 'Konfirmasi',
      middleText: 'Yakin reset?',
      textConfirm: 'Ya',
      textCancel: 'Batal',
      onConfirm: () {
        count.value = 0;
        Get.back();
      },
    );
  }
}