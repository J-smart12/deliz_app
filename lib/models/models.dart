class User {
  int id;
  String name;
  String email;
  String? phone;
  String? address;
  double? latitude;
  double? longitude;
  String? profileImage;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.address,
    this.latitude,
    this.longitude,
    this.profileImage,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      address: json['address'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      profileImage: json['profile_image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'profile_image': profileImage,
    };
  }
}

class Category {
  int id;
  String name;
  String slug;
  String? image;

  Category({
    required this.id,
    required this.name,
    required this.slug,
    this.image,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      image: json['image'],
    );
  }
}

class Restaurant {
  int id;
  String name;
  String? description;
  String? image;
  double rating;
  int deliveryTime;
  double deliveryFee;
  bool isOpen;
  double? latitude;
  double? longitude;
  String? address;

  Restaurant({
    required this.id,
    required this.name,
    this.description,
    this.image,
    this.rating = 4.5,
    this.deliveryTime = 30,
    this.deliveryFee = 50,
    this.isOpen = true,
    this.latitude,
    this.longitude,
    this.address,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      image: json['image'],
      rating: (json['rating'] ?? 4.5).toDouble(),
      deliveryTime: json['delivery_time'] ?? 30,
      deliveryFee: (json['delivery_fee'] ?? 50).toDouble(),
      isOpen: json['is_open'] ?? true,
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      address: json['address'],
    );
  }
}

class Product {
  int id;
  String name;
  String? description;
  String? image;
  double price;
  double rating;
  bool isAvailable;
  int restaurantId;
  int? categoryId;

  Product({
    required this.id,
    required this.name,
    this.description,
    this.image,
    required this.price,
    this.rating = 4.5,
    this.isAvailable = true,
    required this.restaurantId,
    this.categoryId,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      image: json['image'],
      price: (json['price'] ?? 0).toDouble(),
      rating: (json['rating'] ?? 4.5).toDouble(),
      isAvailable: json['is_available'] ?? true,
      restaurantId: json['restaurant_id'] ?? 0,
      categoryId: json['category_id'],
    );
  }
}

class CartItem {
  int id;
  int productId;
  String productName;
  String? productImage;
  double price;
  int quantity;

  CartItem({
    required this.id,
    required this.productId,
    required this.productName,
    this.productImage,
    required this.price,
    required this.quantity,
  });

  double get total => price * quantity;

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      productId: json['product_id'],
      productName: json['product_name'],
      productImage: json['product_image'],
      price: (json['price'] ?? 0).toDouble(),
      quantity: json['quantity'] ?? 1,
    );
  }
}

class Order {
  int id;
  String status;
  double totalAmount;
  DateTime createdAt;
  DateTime? deliveredAt;
  String? deliveryAddress;
  List<OrderItem> items;
  String? driverName;
  String? driverPhone;
  double? driverLatitude;
  double? driverLongitude;

  Order({
    required this.id,
    required this.status,
    required this.totalAmount,
    required this.createdAt,
    this.deliveredAt,
    this.deliveryAddress,
    this.items = const [],
    this.driverName,
    this.driverPhone,
    this.driverLatitude,
    this.driverLongitude,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      status: json['status'],
      totalAmount: (json['total_amount'] ?? 0).toDouble(),
      createdAt: DateTime.parse(json['created_at']),
      deliveredAt: json['delivered_at'] != null ? DateTime.parse(json['delivered_at']) : null,
      deliveryAddress: json['delivery_address'],
      items: (json['items'] as List?)?.map((e) => OrderItem.fromJson(e)).toList() ?? [],
      driverName: json['driver_name'],
      driverPhone: json['driver_phone'],
      driverLatitude: json['driver_latitude']?.toDouble(),
      driverLongitude: json['driver_longitude']?.toDouble(),
    );
  }
}

class OrderItem {
  int id;
  String productName;
  int quantity;
  double price;

  OrderItem({
    required this.id,
    required this.productName,
    required this.quantity,
    required this.price,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'],
      productName: json['product_name'],
      quantity: json['quantity'],
      price: (json['price'] ?? 0).toDouble(),
    );
  }
}
