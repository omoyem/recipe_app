class RecipeModel {
  final String id;
  final String title;
  final String imageUrl;
  final int duration;
  final int calories;
  final String category;
  final int steps;
  final int servings;
  final List<String> directions;
  final List<String> ingredients;
  bool isFavorite;

  RecipeModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.duration,
    required this.calories,
    required this.category,
    required this.steps,
    required this.servings,
    required this.directions,
    required this.ingredients,
    this.isFavorite = false,
  });

  factory RecipeModel.fromFirestore(Map<String, dynamic> data, String id) {
    return RecipeModel(
      id: id,
      title: data['title'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      duration: data['duration'] ?? 0,
      calories: data['calories'] ?? 0,
      category: data['category'] ?? '',
      steps: data['steps'] ?? 0,
      servings: data['servings'] ?? 1,
      directions: List<String>.from(data['directions'] ?? []),
      ingredients: List<String>.from(data['ingredients'] ?? []),
      isFavorite: data['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'imageUrl': imageUrl,
      'duration': duration,
      'calories': calories,
      'category': category,
      'steps': steps,
      'servings': servings,
      'directions': directions,
      'ingredients': ingredients,
      'isFavorite': isFavorite,
    };
  }
}