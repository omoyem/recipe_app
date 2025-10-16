import 'package:dating_app/data/repositories/recipe_repository.dart';
import 'package:dating_app/data/services/firebase_service.dart';
import 'package:dating_app/modules/home/controllers/home_controller.dart';
import 'package:get/get.dart';


class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FirebaseService>(() => FirebaseService());
    Get.lazyPut<RecipeRepository>(() => RecipeRepository());
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
