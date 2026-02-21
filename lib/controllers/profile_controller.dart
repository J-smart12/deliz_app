import 'package:get/get.dart';
import '../core/api_service.dart';
import '../models/models.dart';

class ProfileScreenController extends GetxController {
  Rx<User?> user = Rx(null);
  var isLoading = false.obs;
  var addresses = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      isLoading.value = true;
      final response = await ApiService.getProfile();
      user.value = User.fromJson(response);
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Failed to load profile');
    }
  }

  Future<void> updateProfile(Map<String, dynamic> data) async {
    try {
      isLoading.value = true;
      await ApiService.updateProfile(data: data);
      await loadProfile();
      isLoading.value = false;
      Get.snackbar('Success', 'Profile updated');
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Failed to update profile');
    }
  }

  Future<void> addAddress(Map<String, dynamic> address) async {
    try {
      addresses.add(address);
      Get.snackbar('Success', 'Address added');
    } catch (e) {
      Get.snackbar('Error', 'Failed to add address');
    }
  }

  void removeAddress(int index) {
    addresses.removeAt(index);
  }

  void logout() {
    ApiService.setToken('');
    Get.offAllNamed('/login');
  }
}
