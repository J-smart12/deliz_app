import 'package:get/get.dart';
import '../core/api_service.dart';
import '../models/models.dart';

class OrderController extends GetxController {
  var orders = <Order>[].obs;
  Rx<Order?> currentOrder = Rx(null);
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadOrders();
  }

  Future<void> loadOrders() async {
    try {
      isLoading.value = true;
      final response = await ApiService.getOrders();
      final data = response['data'] ?? response;
      if (data is List) {
        orders.value = (data).map((e) => Order.fromJson(e)).toList();
      }
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
    }
  }

  Future<void> createOrder(Map<String, dynamic> orderData) async {
    try {
      isLoading.value = true;
      final response = await ApiService.createOrder(orderData);
      currentOrder.value = Order.fromJson(response);
      await loadOrders();
      isLoading.value = false;
      Get.snackbar('Success', 'Order placed successfully');
      Get.toNamed('/track-order', arguments: currentOrder.value);
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> getOrderDetails(int orderId) async {
    try {
      isLoading.value = true;
      final response = await ApiService.getOrder(orderId);
      currentOrder.value = Order.fromJson(response);
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Failed to load order details');
    }
  }

  Future<void> trackOrder(int orderId) async {
    try {
      final response = await ApiService.trackOrder(orderId);
      currentOrder.value = Order.fromJson(response);
      update();
    } catch (e) {
      Get.snackbar('Error', 'Failed to track order');
    }
  }

  Future<void> cancelOrder(int orderId) async {
    try {
      isLoading.value = true;
      await ApiService.cancelOrder(orderId);
      await loadOrders();
      isLoading.value = false;
      Get.snackbar('Success', 'Order cancelled');
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', e.toString());
    }
  }

  String getStatusDisplay(String status) {
    final statusMap = {
      'pending': 'Order Placed',
      'confirmed': 'Order Confirmed',
      'preparing': 'Preparing',
      'on_the_way': 'On The Way',
      'delivered': 'Delivered',
      'cancelled': 'Cancelled',
    };
    return statusMap[status] ?? status;
  }
}
