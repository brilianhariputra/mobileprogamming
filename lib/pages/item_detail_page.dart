import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/item_model.dart';

class ItemDetailPage extends StatelessWidget {
  const ItemDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>?;
    final item = args != null ? Item.fromMap(args) : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Item')),
      body: item == null
          ? const Center(child: Text('Data item tidak ditemukan.'))
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 28,
                        child: Text(
                          '${item.id}',
                          style: const TextStyle(fontSize: 22),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        item.nama,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        item.deskripsi,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 24),
                      Align(
                        alignment: Alignment.centerRight,
                        child: FilledButton.icon(
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Kembali'),
                          onPressed: () => Get.back(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}