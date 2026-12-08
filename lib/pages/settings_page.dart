import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/settings_controller.dart';

class SettingsPage extends GetView<SettingsController> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        children: [
          Obx(
            () => SwitchListTile(
              secondary: Icon(
                controller.isDarkMode.value
                    ? Icons.dark_mode
                    : Icons.light_mode,
              ),
              title: const Text('Mode Gelap'),
              subtitle: Text(
                controller.isDarkMode.value ? 'Aktif' : 'Nonaktif',
              ),
              value: controller.isDarkMode.value,
              onChanged: controller.toggleDarkMode,
            ),
          ),
          const Divider(height: 1),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Preferensi disimpan dengan GetStorage, jadi tetap tersimpan '
              'meski aplikasi ditutup lalu dibuka lagi.',
            ),
          ),
        ],
      ),
    );
  }
}