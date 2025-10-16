import 'package:dating_app/modules/recipe/controllers/recipe_controller.dart';
import 'package:get/get.dart';


class RecipeDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RecipeDetailController>(() => RecipeDetailController());
  }
}