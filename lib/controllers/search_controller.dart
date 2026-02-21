import 'package:get/get.dart';
import '../core/api_service.dart';
import '../models/models.dart';

class SearchController extends GetxController {
  var searchResults = <Product>[].obs;
  var searchHistory = <String>[].obs;
  var isLoading = false.obs;
  var searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadSearchHistory();
  }

  void loadSearchHistory() {
    // In a real app, load from local storage
    searchHistory.value = ['Pizza', 'Burger', 'Biryani', 'Noodles'];
  }

  Future<void> search(String query) async {
    if (query.isEmpty) {
      searchResults.clear();
      return;
    }

    try {
      isLoading.value = true;
      searchQuery.value = query;
      addToSearchHistory(query);
      
      final response = await ApiService.searchProducts(query);
      final data = response['data'] ?? response;
      if (data is List) {
        searchResults.value = (data).map((e) => Product.fromJson(e)).toList();
      }
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Search failed');
    }
  }

  void addToSearchHistory(String query) {
    if (!searchHistory.contains(query)) {
      searchHistory.insert(0, query);
      if (searchHistory.length > 10) {
        searchHistory.removeLast();
      }
    }
  }

  void clearSearchHistory() {
    searchHistory.clear();
  }

  void removeFromHistory(String query) {
    searchHistory.remove(query);
  }
}
