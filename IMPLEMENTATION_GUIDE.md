# Deliz - Food Delivery App Implementation Guide

## Project Structure

```
lib/
├── main.dart                          # App entry point with GetX routing
├── core/
│   └── api_service.dart              # API client for all endpoints
├── models/
│   └── models.dart                   # Data models (User, Restaurant, Product, etc.)
├── controllers/
│   ├── auth_controller.dart          # Authentication logic
│   ├── home_controller.dart          # Home screen data management
│   ├── search_controller.dart        # Search functionality
│   ├── cart_controller.dart          # Shopping cart logic
│   ├── order_controller.dart         # Order management
│   ├── profile_controller.dart       # User profile management
│   └── product_detail_controller.dart # Product details logic
└── pages/
    ├── splash_screen.dart            # Splash screen
    ├── login_screen.dart             # User login
    ├── register_screen.dart          # User registration
    ├── home_screen.dart              # Home with categories & restaurants
    ├── search_screen.dart            # Product search
    ├── product_details_screen.dart   # Product detail view
    ├── cart_screen.dart              # Shopping cart
    ├── checkout_screen.dart          # Checkout & payment
    ├── track_order_screen.dart       # Order tracking
    ├── profile_screen.dart           # User profile
    ├── edit_profile_screen.dart      # Edit profile
    ├── addresses_screen.dart         # Manage addresses
    └── orders_screen.dart            # Order history
```

## Features Implemented

### 1. Authentication
- **LoginScreen**: User login with email/password
- **RegisterScreen**: New user registration
- **AuthController**: Manages authentication state and API calls

### 2. Home Screen
- Promotional banner with "Up to 25% offer"
- Categories carousel (scrollable)
- Popular items grid (2 columns)
- Restaurants list with details
- Bottom navigation for quick access

### 3. Search
- Search input field with filter option
- Search history with tag display
- Recommended products list
- Search results with product details

### 4. Product Details
- Full product image
- Product name, rating, restaurant info
- Detailed description
- Quantity selector (+ and -)
- Total price calculation
- Add to cart button
- Favorite toggle

### 5. Shopping Cart
- Product list with images
- Quantity adjustment
- Remove item functionality
- Price breakdown (subtotal, delivery, tax)
- Checkout button

### 6. Checkout
- Delivery address selection
- Payment method selection (Card, Apple Pay, Google Pay, Cash)
- Order summary
- Total calculation
- Place order button

### 7. Order Tracking
- Map placeholder for delivery location
- Order status timeline
- Driver information display
- Order summary with items

### 8. User Profile
- User avatar and basic info
- Quick menu items (Address, Payment, Orders, Help)
- Logout button
- Edit profile option

### 9. Orders History
- List of user's orders
- Order status badges with color coding
- Order details (items count, total amount)
- Click to track order

### 10. Address Management
- Display existing addresses
- Mark default address
- Add new address
- Edit/Delete address options

## GetX State Management

### Controllers

#### AuthController
```dart
- isLoading: Bool
- isLoggedIn: Bool
- user: User?
- Methods: register(), login(), loadProfile(), logout()
```

#### HomeController
```dart
- categories: List<Category>
- restaurants: List<Restaurant>
- popularProducts: List<Product>
- selectedCategory: Category?
- Methods: loadInitialData(), loadCategories(), filterByCategory()
```

#### CartController
```dart
- cartItems: List<CartItem>
- Methods: loadCart(), addToCart(), updateQuantity(), removeFromCart(), clearCart()
- Computed: subtotal, deliveryFee, tax, total, itemCount
```

#### OrderController
```dart
- orders: List<Order>
- currentOrder: Order?
- Methods: loadOrders(), createOrder(), trackOrder(), cancelOrder()
```

#### ProfileController
```dart
- user: User?
- addresses: List<Address>
- Methods: loadProfile(), updateProfile(), addAddress(), logout()
```

## API Integration

### Endpoints Used (from Endpoint_reference.md)

**Authentication**
- POST `/api/register` - Register new user
- POST `/api/login` - User login

**User Management**
- GET `/api/profile` - Get user profile
- PUT `/api/profile` - Update user profile

**Categories**
- GET `/api/categories` - List all categories

**Restaurants**
- GET `/api/restaurants` - List restaurants (with filters)
- GET `/api/restaurants/{id}` - Get restaurant details
- GET `/api/restaurants/{id}/menu` - Get restaurant menu

**Products**
- GET `/api/products` - List products (with filters)
- GET `/api/products/{id}` - Get product details
- GET `/api/products/search?q={query}` - Search products

**Cart**
- GET `/api/cart` - Get user's cart
- POST `/api/cart/add` - Add item to cart
- PUT `/api/cart/items/{id}` - Update cart item quantity
- DELETE `/api/cart/items/{id}` - Remove item from cart
- DELETE `/api/cart/clear` - Clear entire cart

**Orders**
- GET `/api/orders` - List user's orders
- POST `/api/orders` - Create new order
- GET `/api/orders/{id}` - Get order details
- GET `/api/orders/{id}/track` - Track order status
- POST `/api/orders/{id}/cancel` - Cancel order

**Favorites**
- GET `/api/favorites` - List favorites
- POST `/api/favorites/{id}` - Add to favorites
- DELETE `/api/favorites/{id}` - Remove from favorites

## Color Scheme

- **Primary Pink**: `#E91E63` (0xFFE91E63)
- **Dark Text**: `#000000`
- **Grey Text**: `#9E9E9E`
- **Light Background**: `#F5F5F5`
- **White**: `#FFFFFF`

## UI Components

### Common Widgets
- `_CategoryCard`: Display category with icon
- `_ProductCard`: Product card in grid
- `_RestaurantCard`: Restaurant information card
- `_CartItemWidget`: Cart item with quantity controls
- `_PaymentMethodCard`: Payment method selection
- `_StatusTimeline`: Order status progress
- `_MenuSection`: Menu items list

## Route Navigation

```
/splash → Main entry point
/login → User login (or /register for signup)
/home → Main home screen (bottom nav hub)
/search → Search products
/product-details?id=X → Product detail page
/cart → Shopping cart
/checkout → Checkout & payment
/track-order → Order tracking
/profile → User profile
/orders → Order history
/edit-profile → Edit user profile
/addresses → Manage delivery addresses
```

## Installation & Setup

### 1. Dependencies
```yaml
dependencies:
  get: ^4.6.6
  http: ^1.1.0
  location: ^5.0.0
  google_maps_flutter: ^2.5.0
  cached_network_image: ^3.3.0
  image_picker: ^1.0.0
  intl: ^0.19.0
  uuid: ^4.0.0
```

### 2. API Configuration
Update `ApiService.baseUrl` in `lib/core/api_service.dart`:
```dart
static const String baseUrl = 'http://YOUR_API_BASE_URL';
```

### 3. Run App
```bash
flutter pub get
flutter run
```

## Design Specifications

### Screen Designs
All screens follow the provided Figma designs:
1. **Splash Screen**: Gradient background with food image and CTA
2. **Login/Register**: Clean form-based design
3. **Home Screen**: Categories carousel, popular items grid, restaurant list
4. **Search Screen**: History tags, recommended items
5. **Product Details**: Full-screen product info with quantity selector
6. **Cart Screen**: Item list with summary
7. **Checkout Screen**: Payment method selection
8. **Track Order**: Map placeholder with status timeline
9. **Profile Screen**: Menu-based navigation
10. **Orders History**: Order list with status badges

## Key Features by Screen

### Image 1 (5/6): Profile & Location
- User profile with tier badge
- Account menu items
- Logout button
- Location-based product display
- Product cards with details

### Image 2 (4/6): Search & Tracking
- Search history with chips
- Recommended items list
- Order tracking with map integration
- Driver information display
- Status updates

### Image 3 (3/6): Details & Restaurants
- Product detail with ratings
- Large product image
- Categories display
- Top restaurants showcase
- Restaurant explorer recommendations

### Image 4 (2/6): Splash & Onboarding
- Attractive food image
- "Delight in Every Bite" messaging
- Categories and popular items
- Up to 25% promotional banner

## Future Enhancements

1. **Location Services**: Integrate Google Maps for delivery tracking
2. **Payment Gateway**: Integrate Stripe/PayPal
3. **Push Notifications**: Order status updates
4. **Rating & Reviews**: Product ratings by users
5. **Wishlist**: Save favorite restaurants/products
6. **Referral System**: Discount codes for referrals
7. **Multiple Languages**: i18n support
8. **Dark Mode**: Theme switching
9. **Real-time Chat**: Customer support integration
10. **Analytics**: Track user behavior

## Troubleshooting

### Common Issues

1. **API Connection Errors**
   - Check `baseUrl` in `ApiService`
   - Ensure backend server is running
   - Check network connectivity

2. **Authentication Issues**
   - Token not persisting? Implement local storage (GetStorage/SharedPreferences)
   - Add token refresh logic

3. **Image Loading Issues**
   - Use `CachedNetworkImage` for better performance
   - Add default placeholder images

4. **GetX State Not Updating**
   - Ensure using `.obs` for reactive variables
   - Use `Obx()` or `GetBuilder` for UI updates
   - Check controllers are initialized properly

## Best Practices Implemented

✅ Separation of concerns (Controllers, Models, Services)
✅ GetX reactive state management
✅ Responsive design for different screen sizes
✅ Error handling with SnackBars
✅ Loading states with indicators
✅ Proper resource disposal
✅ Type-safe API calls
✅ Reusable UI components
✅ Color consistency
✅ Meaningful variable names

---

**Version**: 1.0.0
**Last Updated**: February 20, 2026
**Framework**: Flutter + GetX
**Target**: iOS & Android
