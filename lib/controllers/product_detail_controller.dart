import 'package:get/get.dart';
import '../core/api_service.dart';
import '../models/models.dart';

class ProductDetailController extends GetxController {
  Rx<Product?> product = Rx(null);
  Rx<Restaurant?> restaurant = Rx(null);
  var isLoading = false.obs;
  var quantity = 1.obs;
  var isFavorite = false.obs;

  Future<void> loadProduct(int productId) async {
    try {
      isLoading.value = true;
      final response = await ApiService.getProduct(productId);
      product.value = Product.fromJson(response);
      if (product.value != null) {
        await loadRestaurant(product.value!.restaurantId);
      }
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Failed to load product');
    }
  }

  Future<void> loadRestaurant(int restaurantId) async {
    try {
      final response = await ApiService.getRestaurant(restaurantId);
      restaurant.value = Restaurant.fromJson(response);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load restaurant');
    }
  }

  void incrementQuantity() {
    quantity.value++;
  }

  void decrementQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }

  Future<void> addToCart() async {
    try {
      if (product.value != null) {
        final cartController = Get.find();
        await cartController.addToCart(product.value!.id, quantity.value);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to add to cart');
    }
  }

  Future<void> toggleFavorite() async {
    try {
      if (product.value != null) {
        if (isFavorite.value) {
          await ApiService.removeFromFavorites(product.value!.id);
        } else {
          await ApiService.addToFavorites(product.value!.id);
        }
        isFavorite.toggle();
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to update favorite');
    }
  }
}
