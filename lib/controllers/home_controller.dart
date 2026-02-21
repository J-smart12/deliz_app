import 'package:get/get.dart';
import '../core/api_service.dart';
import '../models/models.dart';

class HomeController extends GetxController {
  var categories = <Category>[].obs;
  var restaurants = <Restaurant>[].obs;
  var popularProducts = <Product>[].obs;
  var isLoading = false.obs;
  var selectedCategory = Rx<Category?>(null);

  @override
  void onInit() {
    super.onInit();
    loadInitialData();
  }

  Future<void> loadInitialData() async {
    try {
      isLoading.value = true;
      await loadCategories();
      await loadRestaurants();
      await loadPopularProducts();
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Failed to load data');
    }
  }

  Future<void> loadCategories() async {
    try {
      final response = await ApiService.getCategories();
      final data = response['data'] ?? response;
      if (data is List) {
        categories.value = (data).map((e) => Category.fromJson(e)).toList();
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load categories');
    }
  }

  Future<void> loadRestaurants() async {
    try {
      final response = await ApiService.getRestaurants();
      final data = response['data'] ?? response;
      if (data is List) {
        restaurants.value = (data).map((e) => Restaurant.fromJson(e)).toList();
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load restaurants');
    }
  }

  Future<void> loadPopularProducts() async {
    try {
      final response = await ApiService.getProducts();
      final data = response['data'] ?? response;
      if (data is List) {
        popularProducts.value = (data).take(6).toList().map((e) => Product.fromJson(e)).toList();
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load products');
    }
  }

  void selectCategory(Category category) {
    selectedCategory.value = category;
  }

  Future<void> filterByCategory(String slug) async {
    try {
      isLoading.value = true;
      final response = await ApiService.getRestaurants(category: slug);
      final data = response['data'] ?? response;
      if (data is List) {
        restaurants.value = (data).map((e) => Restaurant.fromJson(e)).toList();
      }
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Failed to filter restaurants');
    }
  }
}
