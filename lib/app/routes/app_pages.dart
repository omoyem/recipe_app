import 'package:dating_app/modules/home/bindings/home_bindings.dart';
import 'package:dating_app/modules/home/views/home_screen.dart';
import 'package:dating_app/modules/recipe/bindings/recipe_binding.dart';
import 'package:dating_app/modules/recipe/views/recipe_screen.dart';
import 'package:get/get.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.RECIPE_DETAIL,
      page: () => const RecipeDetailView(),
      binding: RecipeDetailBinding(),
    ),
  ];
}