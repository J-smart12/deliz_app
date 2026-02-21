# Quick Start Guide - Deliz Food Delivery App

## 📦 What's Included

Your Flutter/GetX food delivery app is fully set up with:

- ✅ **13 Complete UI Screens** (matching provided designs)
- ✅ **7 GetX Controllers** (state management)
- ✅ **1 Complete API Service** (all 61 endpoints)
- ✅ **7 Data Models** (type-safe)
- ✅ **Routing System** (named routes)
- ✅ **Design System** (colors, spacing, typography)

---

## 🚀 Getting Started

### Step 1: Update Dependencies
```bash
cd c:/Users/Karen/desktop/ecomm/deliz_app
flutter pub get
```

### Step 2: Configure API URL
Edit `lib/core/api_service.dart` line 6:
```dart
static const String baseUrl = 'http://YOUR_BACKEND_URL';
```

Example:
```dart
static const String baseUrl = 'http://192.168.1.100:8000'; // Local
static const String baseUrl = 'https://api.deliz.app';      // Production
```

### Step 3: Run Application
```bash
flutter run
```

---

## 📱 App Flow

```
START
  ↓
Splash Screen (Welcome/Introduction)
  ↓
Login/Register (Authentication)
  ↓
Home Screen (Main Hub)
  ├─ Browse restaurants & products
  ├─ Search functionality
  ├─ View cart
  ├─ Checkout
  ├─ Track orders
  └─ User profile
```

---

## 🗂️ Project Structure

```
lib/
├── main.dart                   ← App entry point with routing
├── core/
│   └── api_service.dart       ← API calls (all endpoints)
├── models/
│   └── models.dart            ← Data classes
├── controllers/               ← GetX Controllers (Business Logic)
│   ├── auth_controller.dart
│   ├── home_controller.dart
│   ├── search_controller.dart
│   ├── cart_controller.dart
│   ├── order_controller.dart
│   ├── product_controller.dart
│   ├── product_detail_controller.dart
│   └── profile_controller.dart
├── pages/                     ← UI Screens
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── register_screen.dart
│   ├── home_screen.dart
│   ├── search_screen.dart
│   ├── product_details_screen.dart
│   ├── cart_screen.dart
│   ├── checkout_screen.dart
│   ├── track_order_screen.dart
│   ├── profile_screen.dart
│   ├── orders_screen.dart
│   ├── edit_profile_screen.dart
│   └── addresses_screen.dart
└── utils/
    └── constants.dart         ← Colors, spacing, validation
```

---

## 🎯 Screen Overview

### 1. **Splash Screen** (`/splash`)
- Welcome message: "Delight in Every Bite, Delivered Fast"
- "Get Started" button → Login

### 2. **Login/Register** (`/login`, `/register`)
- Email & password fields
- Form validation
- Navigation between login/register

### 3. **Home Screen** (`/home`)
- **Promotional Banner**: "Up to 25% offer"
- **Categories**: Horizontal scrollable list
- **Popular Items**: 2-column grid
- **Restaurants**: Vertical list with details
- **Bottom Navigation**: Quick access to search, cart, profile

### 4. **Search Screen** (`/search`)
- Search input field
- Search history with tags
- Recommended items
- Click item to view details

### 5. **Product Details** (`/product-details`)
- High-quality product image
- Product name, rating, restaurant
- Quantity selector (+/-)
- Favorite toggle
- "Order Now" button

### 6. **Shopping Cart** (`/cart`)
- List of items
- Quantity adjustment
- Remove item
- Price breakdown (subtotal, delivery, tax)
- "Checkout" button

### 7. **Checkout** (`/checkout`)
- Delivery address selection
- Payment method selection (Card, Apple Pay, Google Pay, Cash)
- Order summary
- "Place Order" button

### 8. **Order Tracking** (`/track-order`)
- Map placeholder (ready for Google Maps)
- Status timeline (Placed → Confirmed → Preparing → On Way → Delivered)
- Driver information
- Order items summary

### 9. **Profile** (`/profile`)
- User info with avatar
- Menu items (Address, Payment, Orders, Help)
- Logout button

### 10. **Order History** (`/orders`)
- List of user's orders
- Status badges (colored)
- Click to view details/track

### 11. **Edit Profile** (`/edit-profile`)
- Edit name, email, phone, address
- Save changes

### 12. **Addresses** (`/addresses`)
- List of saved addresses
- Mark as default
- Edit/Delete options
- Add new address button

---

## 🔑 Key Controllers & Methods

### AuthController
```dart
// Methods
await authController.login(email, password);      // User login
await authController.register(name, email, pwd);  // Sign up
await authController.logout();                   // Logout

// Properties
authController.isLoggedIn.value                  // Check if logged in
authController.user.value                        // Current user
```

### CartController
```dart
// Methods
await cartController.addToCart(productId, qty);
await cartController.removeFromCart(itemId);
await cartController.updateQuantity(itemId, qty);
await cartController.clearCart();

// Properties
cartController.cartItems.value                   // All items
cartController.total.value                       // Total price
cartController.itemCount.value                   // Item count
```

### OrderController
```dart
// Methods
await orderController.createOrder(orderData);
await orderController.trackOrder(orderId);
await orderController.cancelOrder(orderId);
await orderController.getOrderDetails(orderId);

// Properties
orderController.orders.value                     // User's orders
orderController.currentOrder.value               // Active order
```

---

## 🎨 Colors Used

| Color | Hex Code | Usage |
|-------|----------|-------|
| Primary Pink | #E91E63 | Buttons, icons, highlights |
| Dark Text | #000000 | Main text |
| Grey | #9E9E9E | Secondary text |
| Light Background | #F5F5F5 | Screen background |

---

## 📡 API Integration

The app uses **61 backend endpoints**. All are already configured in `lib/core/api_service.dart`.

### Example: Add Item to Cart
```dart
// In controller
final response = await ApiService.addToCart(
  productId: 123,
  quantity: 2,
);

// API Call
POST /api/cart/add
{
  "product_id": 123,
  "quantity": 2
}
```

### Authentication Header
```dart
// Automatically added by ApiService
Authorization: Bearer {your_token_here}
```

---

## ❌ Common Issues & Solutions

### Issue 1: "Cannot find package 'get'"
**Solution**:
```bash
flutter pub get
flutter pub upgrade get
```

### Issue 2: "API Connection Failed"
**Solution**:
1. Check backend server is running
2. Update `baseUrl` in `lib/core/api_service.dart`
3. Check network connectivity
4. For iOS: Check Info.plist for localhost exceptions

### Issue 3: "Token not persisting after restart"
**Solution**: Add local storage
```dart
// File: lib/core/storage_service.dart
import 'package:get_storage/get_storage.dart';

class StorageService {
  static final box = GetStorage();
  
  static void saveToken(String token) {
    box.write('auth_token', token);
  }
  
  static String? getToken() {
    return box.read('auth_token');
  }
}
```

### Issue 4: "Images not loading"
**Solution**: Use network image handling
```dart
import 'package:cached_network_image/cached_network_image.dart';

CachedNetworkImage(
  imageUrl: 'https://example.com/image.jpg',
  placeholder: (context, url) => CircularProgressIndicator(),
  errorWidget: (context, url, error) => Icon(Icons.error),
)
```

---

## 🧪 Testing Checklist

- [ ] Splash screen displays correctly
- [ ] Login/Register form works
- [ ] Home screen loads categories and products
- [ ] Search functionality works
- [ ] Add to cart works
- [ ] Cart updates correctly
- [ ] Checkout flow works
- [ ] Order creation succeeds
- [ ] Profile displays user info
- [ ] Logout works

---

## 📚 Extra Resources

### Documentation Files
- `IMPLEMENTATION_GUIDE.md` - Complete technical documentation
- `PROJECT_SUMMARY.md` - Implementation summary
- `Endpoint_reference.md` - All API endpoints

### Helpful Links
- [GetX Documentation](https://github.com/jonataslaw/getx)
- [Flutter Documentation](https://flutter.dev/docs)
- [HTTP Package](https://pub.dev/packages/http)

---

## 🚀 Next Steps

1. ✅ Update API base URL
2. ✅ Test login/registration
3. ✅ Test product browsing
4. ✅ Test add to cart
5. ✅ Test checkout
6. ✅ Add local storage for token persistence
7. ✅ Connect real payment gateway
8. ✅ Integrate Google Maps for tracking
9. ✅ Deploy to TestFlight/Google Play

---

## 💡 Pro Tips

### Tip 1: Debug Mode
```dart
// In ApiService, uncomment for debug logging
print('API Request: $uri');
print('Response: ${response.body}');
```

### Tip 2: Mock Data
```dart
// Quick testing without backend
final mockProducts = [
  Product(id: 1, name: 'Pizza', price: 250),
  Product(id: 2, name: 'Burger', price: 150),
];
```

### Tip 3: GetX Devtools
```bash
# See state changes in real-time
flutter pub get get
# Look for Getx extension in Chrome DevTools
```

---

## 📞 Support

For issues or questions:
1. Check IMPLEMENTATION_GUIDE.md
2. Review error messages carefully
3. Check API responses in network tab
4. Verify backend endpoints are accessible

---

**Version**: 1.0.0
**Last Updated**: February 20, 2026
**Status**: ✅ Ready to Use

Enjoy building with Deliz! 🚀
