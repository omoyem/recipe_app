import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/recipe_model.dart';
import '../services/firebase_service.dart';
import 'package:get/get.dart';

class RecipeRepository {
  final FirebaseService _firebaseService = Get.find<FirebaseService>();

  CollectionReference get _recipesCollection =>
      _firebaseService.firestore.collection('recipes');

  Stream<List<RecipeModel>> getRecipes() {
    return _recipesCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return RecipeModel.fromFirestore(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );
      }).toList();
    });
  }

  Stream<List<RecipeModel>> getRecipesByCategory(String category) {
    return _recipesCollection
        .where('category', isEqualTo: category)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return RecipeModel.fromFirestore(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );
      }).toList();
    });
  }

  Future<void> updateRecipe(RecipeModel recipe) async {
    await _recipesCollection.doc(recipe.id).update(recipe.toFirestore());
  }

  Future<void> toggleFavorite(String recipeId, bool isFavorite) async {
    await _recipesCollection.doc(recipeId).update({'isFavorite': isFavorite});
  }
}
