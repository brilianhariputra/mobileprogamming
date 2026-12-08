import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/item_controller.dart';

class ItemListPage extends GetView<ItemController> {
  const ItemListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Item')),
      body: Obx(
        () => ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: controller.items.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final item = controller.items[index];
            return ListTile(
              leading: CircleAvatar(child: Text('${item.id}')),
              title: Text(item.nama),
              subtitle: Text(
                item.deskripsi,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => controller.openDetail(item),
            );
          },
        ),
      ),
    );
  }
}