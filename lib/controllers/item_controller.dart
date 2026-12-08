import 'package:get/get.dart';

import '../models/item_model.dart';
import '../routes/app_routes.dart';

class ItemController extends GetxController {
  final items = <Item>[].obs;

  @override
  void onInit() {
    super.onInit();
    items.assignAll(const [
      Item(
        id: 1,
        nama: 'Mobile Programming',
        deskripsi:
            'Mempelajari pengembangan aplikasi mobile dengan Flutter dan state management GetX.',
      ),
      Item(
        id: 2,
        nama: 'Data Warehouse',
        deskripsi:
            'Membahas konsep gudang data, proses ETL, dan pemodelan dimensional.',
      ),
      Item(
        id: 3,
        nama: 'Customer Relationship Management',
        deskripsi:
            'Strategi dan sistem untuk mengelola hubungan dengan pelanggan.',
      ),
      Item(
        id: 4,
        nama: 'Pemrograman Web',
        deskripsi:
            'Membangun aplikasi web dengan framework Laravel dan Tailwind CSS.',
      ),
      Item(
        id: 5,
        nama: 'Basis Data',
        deskripsi:
            'Perancangan database relasional, normalisasi, dan query SQL.',
      ),
    ]);
  }

  void openDetail(Item item) {
    Get.toNamed(AppRoutes.itemDetail, arguments: item.toMap());
  }
}