import 'package:get/get.dart';
import '../core/api_service.dart';
import '../models/models.dart';

class CartController extends GetxController {
  var cartItems = <CartItem>[].obs;
  var isLoading = false.obs;

  double get subtotal => cartItems.fold(0, (sum, item) => sum + item.total);
  double get deliveryFee => 50.0;
  double get tax => subtotal * 0.05;
  double get total => subtotal + deliveryFee + tax;
  int get itemCount => cartItems.fold(0, (sum, item) => sum + item.quantity);

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  Future<void> loadCart() async {
    try {
      isLoading.value = true;
      final response = await ApiService.getCart();
      final data = response['data'] ?? response;
      if (data is List) {
        cartItems.value = (data).map((e) => CartItem.fromJson(e)).toList();
      } else if (data is Map && data.containsKey('items')) {
        cartItems.value = (data['items'] as List).map((e) => CartItem.fromJson(e)).toList();
      }
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
    }
  }

  Future<void> addToCart(int productId, int quantity) async {
    try {
      isLoading.value = true;
      await ApiService.addToCart(productId: productId, quantity: quantity);
      await loadCart();
      Get.snackbar('Success', 'Added to cart');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateQuantity(int itemId, int quantity) async {
    try {
      if (quantity <= 0) {
        await removeFromCart(itemId);
        return;
      }
      isLoading.value = true;
      await ApiService.updateCartItem(itemId, quantity);
      await loadCart();
    } catch (e) {
      Get.snackbar('Error', 'Failed to update cart');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> removeFromCart(int itemId) async {
    try {
      isLoading.value = true;
      await ApiService.removeFromCart(itemId);
      await loadCart();
    } catch (e) {
      Get.snackbar('Error', 'Failed to remove from cart');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> clearCart() async {
    try {
      isLoading.value = true;
      await ApiService.clearCart();
      await loadCart();
    } catch (e) {
      Get.snackbar('Error', 'Failed to clear cart');
    } finally {
      isLoading.value = false;
    }
  }
}
