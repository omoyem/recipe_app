import 'package:get/get.dart';
import '../../../data/models/recipe_model.dart';
import '../../../data/repositories/recipe_repository.dart';

class RecipeDetailController extends GetxController {
  final RecipeRepository _repository = Get.find<RecipeRepository>();
  late Rx<RecipeModel> recipe;
  final RxBool isReady = false.obs;

  @override
  void onInit() {
    super.onInit();
    recipe = (Get.arguments as RecipeModel).obs;
    isReady.value = true;
  }

  void toggleFavorite() {
    recipe.value.isFavorite = !recipe.value.isFavorite;
    _repository.toggleFavorite(recipe.value.id, recipe.value.isFavorite);
    recipe.refresh();
  }
}