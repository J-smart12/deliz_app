import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pages/splash_screen.dart';
import 'pages/login_screen.dart';
import 'pages/register_screen.dart';
import 'pages/home_screen.dart';
import 'pages/search_screen.dart';
import 'pages/product_details_screen.dart';
import 'pages/cart_screen.dart';
import 'pages/checkout_screen.dart';
import 'pages/track_order_screen.dart';
import 'pages/profile_screen.dart';
import 'pages/orders_screen.dart';
import 'pages/edit_profile_screen.dart';
import 'pages/addresses_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Deliz - Food Delivery',
      
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFFE91E63)),
        useMaterial3: true,
      ),
      initialRoute: '/splash',
      getPages: [
        GetPage(name: '/splash', page: () => const SplashScreen()),
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/register', page: () => const RegisterScreen()),
        GetPage(name: '/home', page: () => const HomeScreen()),
        GetPage(name: '/search', page: () => const SearchScreen()),
        GetPage(name: '/product-details', page: () => ProductDetailsScreen()),
        GetPage(name: '/cart', page: () => const CartScreen()),
        GetPage(name: '/checkout', page: () => const CheckoutScreen()),
        GetPage(name: '/track-order', page: () => const TrackOrderScreen()),
        GetPage(name: '/profile', page: () => const ProfileScreen()),
        GetPage(name: '/orders', page: () => const OrdersScreen()),
        GetPage(name: '/edit-profile', page: () => const EditProfileScreen()),
        GetPage(name: '/addresses', page: () => const AddressesScreen()),
      ],
    );
  }
}
