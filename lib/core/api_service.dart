import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static const String baseUrl = 'http://YOUR_API_BASE_URL';
  static String? _token;

  static void setToken(String token) {
    _token = token;
  }

  static Map<String, String> _getHeaders({bool requireAuth = false}) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (requireAuth && _token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  // Auth Endpoints
  static Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/register'),
      headers: _getHeaders(),
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/login'),
      headers: _getHeaders(),
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );
    return _handleResponse(response);
  }

  // Profile Endpoints
  static Future<Map<String, dynamic>> getProfile() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/profile'),
      headers: _getHeaders(requireAuth: true),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> updateProfile({
    required Map<String, dynamic> data,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/api/profile'),
      headers: _getHeaders(requireAuth: true),
      body: jsonEncode(data),
    );
    return _handleResponse(response);
  }

  // Category Endpoints
  static Future<Map<String, dynamic>> getCategories() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/categories'),
      headers: _getHeaders(),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> getCategory(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/categories/$id'),
      headers: _getHeaders(),
    );
    return _handleResponse(response);
  }

  // Restaurant Endpoints
  static Future<Map<String, dynamic>> getRestaurants({
    String? search,
    String? category,
    double? latitude,
    double? longitude,
    int perPage = 15,
  }) async {
    final queryParams = <String, String>{
      'per_page': perPage.toString(),
    };
    if (search != null) queryParams['search'] = search;
    if (category != null) queryParams['category'] = category;
    if (latitude != null) queryParams['latitude'] = latitude.toString();
    if (longitude != null) queryParams['longitude'] = longitude.toString();

    final uri = Uri.parse('$baseUrl/api/restaurants').replace(queryParameters: queryParams);
    final response = await http.get(uri, headers: _getHeaders());
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> getRestaurant(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/restaurants/$id'),
      headers: _getHeaders(),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> getRestaurantMenu(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/restaurants/$id/menu'),
      headers: _getHeaders(),
    );
    return _handleResponse(response);
  }

  // Product Endpoints
  static Future<Map<String, dynamic>> getProducts({
    String? q,
    String? category,
    String? restaurant,
    int perPage = 20,
  }) async {
    final queryParams = <String, String>{
      'per_page': perPage.toString(),
    };
    if (q != null) queryParams['q'] = q;
    if (category != null) queryParams['category'] = category;
    if (restaurant != null) queryParams['restaurant'] = restaurant;

    final uri = Uri.parse('$baseUrl/api/products').replace(queryParameters: queryParams);
    final response = await http.get(uri, headers: _getHeaders());
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> getProduct(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/products/$id'),
      headers: _getHeaders(),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> searchProducts(String query) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/products/search?q=$query'),
      headers: _getHeaders(),
    );
    return _handleResponse(response);
  }

  // Cart Endpoints
  static Future<Map<String, dynamic>> getCart() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/cart'),
      headers: _getHeaders(requireAuth: true),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> addToCart({
    required int productId,
    required int quantity,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/cart/add'),
      headers: _getHeaders(requireAuth: true),
      body: jsonEncode({
        'product_id': productId,
        'quantity': quantity,
      }),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> updateCartItem(int itemId, int quantity) async {
    final response = await http.put(
      Uri.parse('$baseUrl/api/cart/items/$itemId'),
      headers: _getHeaders(requireAuth: true),
      body: jsonEncode({'quantity': quantity}),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> removeFromCart(int itemId) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/cart/items/$itemId'),
      headers: _getHeaders(requireAuth: true),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> clearCart() async {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/cart/clear'),
      headers: _getHeaders(requireAuth: true),
    );
    return _handleResponse(response);
  }

  // Order Endpoints
  static Future<Map<String, dynamic>> getOrders() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/orders'),
      headers: _getHeaders(requireAuth: true),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> createOrder(Map<String, dynamic> orderData) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/orders'),
      headers: _getHeaders(requireAuth: true),
      body: jsonEncode(orderData),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> getOrder(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/orders/$id'),
      headers: _getHeaders(requireAuth: true),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> trackOrder(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/orders/$id/track'),
      headers: _getHeaders(requireAuth: true),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> cancelOrder(int id) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/orders/$id/cancel'),
      headers: _getHeaders(requireAuth: true),
    );
    return _handleResponse(response);
  }

  // Favorites Endpoints
  static Future<Map<String, dynamic>> getFavorites() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/favorites'),
      headers: _getHeaders(requireAuth: true),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> addToFavorites(int itemId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/favorites/$itemId'),
      headers: _getHeaders(requireAuth: true),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> removeFromFavorites(int itemId) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/favorites/$itemId'),
      headers: _getHeaders(requireAuth: true),
    );
    return _handleResponse(response);
  }

  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Request failed with status ${response.statusCode}');
    }
  }
}
