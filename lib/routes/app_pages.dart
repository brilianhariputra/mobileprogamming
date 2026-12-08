import 'package:get/get.dart';

import '../bindings/item_binding.dart';
import '../bindings/settings_binding.dart';
import '../pages/home_page.dart';
import '../pages/item_detail_page.dart';
import '../pages/item_list_page.dart';
import '../pages/settings_page.dart';
import 'app_routes.dart';

class AppPages {
  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
    ),
    GetPage(
      name: AppRoutes.itemList,
      page: () => const ItemListPage(),
      binding: ItemBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 350),
    ),
    GetPage(
      name: AppRoutes.itemDetail,
      page: () => const ItemDetailPage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 400),
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsPage(),
      binding: SettingsBinding(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 350),
    ),
  ];
}