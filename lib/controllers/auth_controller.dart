import 'package:get/get.dart';
import '../core/api_service.dart';
import '../models/models.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var isLoggedIn = false.obs;
  Rx<User?> user = Rx(null);
  late String token;

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      final response = await ApiService.register(
        name: name,
        email: email,
        password: password,
      );
      // Handle registration response
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      final response = await ApiService.login(
        email: email,
        password: password,
      );
      token = response['token'];
      ApiService.setToken(token);
      isLoggedIn.value = true;
      // Load user profile
      await loadProfile();
      isLoading.value = false;
      Get.offAllNamed('/home');
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> loadProfile() async {
    try {
      final response = await ApiService.getProfile();
      user.value = User.fromJson(response);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile');
    }
  }

  void logout() {
    isLoggedIn.value = false;
    user.value = null;
    ApiService.setToken('');
    Get.offAllNamed('/login');
  }
}
