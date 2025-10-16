import 'package:get/get.dart';
import '../../../data/models/recipe_model.dart';
import '../../../data/repositories/recipe_repository.dart';

class HomeController extends GetxController {
  final RecipeRepository _repository = Get.find<RecipeRepository>();

  final RxList<RecipeModel> recipes = <RecipeModel>[].obs;
  final RxList<RecipeModel> filteredRecipes = <RecipeModel>[].obs;
  final RxString selectedCategory = 'All'.obs;
  final RxString searchQuery = ''.obs;
  final RxBool isLoading = true.obs;

  final List<String> categories = ['All', 'Breakfast', 'Salad', 'Cake'];

  @override
  void onInit() {
    super.onInit();
    fetchRecipes();
  }

  void fetchRecipes() {
    isLoading.value = true;
    _repository.getRecipes().listen((recipeList) {
      recipes.value = recipeList;
      filterRecipes();
      isLoading.value = false;
    });
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
    filterRecipes();
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
    filterRecipes();
  }

  void filterRecipes() {
    var filtered = recipes.toList();

    if (selectedCategory.value != 'All') {
      filtered = filtered
          .where((recipe) => recipe.category == selectedCategory.value)
          .toList();
    }

    if (searchQuery.value.isNotEmpty) {
      filtered = filtered
          .where((recipe) => recipe.title
              .toLowerCase()
              .contains(searchQuery.value.toLowerCase()))
          .toList();
    }

    filteredRecipes.value = filtered;
  }

  void toggleFavorite(RecipeModel recipe) {
    recipe.isFavorite = !recipe.isFavorite;
    _repository.toggleFavorite(recipe.id, recipe.isFavorite);
    recipes.refresh();
    filteredRecipes.refresh();
  }
}
