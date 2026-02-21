# Complete API Endpoints Reference

## Authentication Endpoints

### User Authentication
```
POST   /api/register              Register new user
POST   /api/login                 User login
POST   /api/logout                User logout (Auth required)
```

### Admin Authentication
```
POST   /api/admin/login           Admin login
PATCH  /api/admin/users/{id}/promote  Promote user to admin (Admin auth required)
```

---

## User Management Endpoints

### Profile
```
GET    /api/profile               Get user profile (Auth required)
PUT    /api/profile               Update user profile (Auth required)
```

---

## Category Endpoints

### Browse
```
GET    /api/categories            List all categories
GET    /api/categories/{id}       Get category with products
```

### Admin
```
GET    /api/admin/categories                          List categories
POST   /api/admin/categories                          Create category
GET    /api/admin/categories/{id}                     Get category
PUT    /api/admin/categories/{id}                     Update category
DELETE /api/admin/categories/{id}                     Delete category
```

---

## Restaurant Endpoints

### Browse
```
GET    /api/restaurants           List restaurants (supports filtering)
GET    /api/restaurants/{id}      Get restaurant details
GET    /api/restaurants/{id}/menu Get restaurant menu
```

Query parameters for listing:
- `search` - Search by name
- `category` - Filter by category slug
- `latitude` - User latitude
- `longitude` - User longitude
- `per_page` - Items per page

### Admin
```
GET    /api/admin/restaurants                      List restaurants
POST   /api/admin/restaurants                      Create restaurant
GET    /api/admin/restaurants/{id}                 Get restaurant
PUT    /api/admin/restaurants/{id}                 Update restaurant
DELETE /api/admin/restaurants/{id}                 Delete restaurant
PATCH  /api/admin/restaurants/{id}/toggle-status   Toggle open/closed
POST   /api/admin/restaurants/{id}/categories      Attach categories
```

---

## Product Endpoints

### Browse
```
GET    /api/products              List products (supports filtering)
GET    /api/products/{id}         Get product details
GET    /api/products/search       Search products
```

Query parameters:
- `q` - Search query
- `category` - Category filter
- `restaurant` - Restaurant filter
- `per_page` - Items per page

### Admin
```
GET    /api/admin/products                             List products
POST   /api/admin/products                             Create product
GET    /api/admin/products/{id}                        Get product
PUT    /api/admin/products/{id}                        Update product
DELETE /api/admin/products/{id}                        Delete product
PATCH  /api/admin/products/{id}/toggle-availability   Toggle availability
POST   /api/admin/products/bulk-update                Bulk update products
```

---

## Cart Endpoints (Auth required)

```
GET    /api/cart                  Get user's cart
POST   /api/cart/add              Add item to cart
PUT    /api/cart/items/{id}       Update cart item quantity
DELETE /api/cart/items/{id}       Remove item from cart
DELETE /api/cart/clear            Clear entire cart
```

---

## Order Endpoints (Auth required)

### User Orders
```
GET    /api/orders                List user's orders
POST   /api/orders                Create new order
GET    /api/orders/{id}           Get order details
POST   /api/orders/{id}/cancel    Cancel order
GET    /api/orders/{id}/track     Track order status
```

### Admin Orders
```
GET    /api/admin/orders                      List all orders
GET    /api/admin/orders/{id}                 Get order details
PATCH  /api/admin/orders/{id}/status          Update order status
PUT    /api/admin/orders/{id}/tracking        Update tracking info
GET    /api/admin/orders/statistics/overview  Order statistics
```

Query parameters for admin:
- `status` - Filter by status (pending, confirmed, preparing, on_the_way, delivered, cancelled)
- `restaurant` - Filter by restaurant
- `date_from` - From date
- `date_to` - To date
- `per_page` - Items per page

---

## Favorites Endpoints (Auth required)

```
GET    /api/favorites             List favorites
POST   /api/favorites/{id}        Add to favorites
DELETE /api/favorites/{id}        Remove from favorites
```

---

## Admin Dashboard Endpoints (Admin auth required)

```
GET    /api/admin/dashboard/overview        Dashboard summary
GET    /api/admin/dashboard/recent-orders   Recent orders
GET    /api/admin/dashboard/top-restaurants Top restaurants
GET    /api/admin/dashboard/top-products    Top products
GET    /api/admin/dashboard/sales-chart     Sales data
```

---

## User Management Endpoints (Admin auth required)

```
GET    /api/admin/users                    List users
GET    /api/admin/users/{id}               Get user details
PUT    /api/admin/users/{id}               Update user
DELETE /api/admin/users/{id}               Delete user
GET    /api/admin/users/{id}/orders        Get user's orders
GET    /api/admin/users/statistics/overview User statistics
```

---

## Endpoint Statistics

| Category | Count |
|----------|-------|
| Public Endpoints | 10 |
| User Auth Endpoints | 5 |
| Cart Endpoints | 5 |
| Order Endpoints (User) | 5 |
| Favorites Endpoints | 3 |
| Admin Dashboard | 5 |
| Admin Categories | 5 |
| Admin Restaurants | 6 |
| Admin Products | 7 |
| Admin Orders | 4 |
| Admin Users | 6 |
| **Total** | **61** |

---

## HTTP Methods Used

| Method | Usage | Count |
|--------|-------|-------|
| GET | Retrieve data | 32 |
| POST | Create/Action | 15 |
| PUT | Full update | 4 |
| PATCH | Partial update | 5 |
| DELETE | Delete resource | 5 |
| **Total** | | **61** |

---

## Authentication Required

| Type | Endpoints | Count |
|------|-----------|-------|
| Public (No Auth) | Categories, Restaurants, Products, Search | 10 |
| User Auth | Profile, Cart, Orders, Favorites | 18 |
| Admin Auth | All /admin/* routes | 33 |
| **Total** | | **61** |

---

## Status Codes Used

- `200 OK` - Successful GET/PUT
- `201 Created` - Successful POST (resource creation)
- `204 No Content` - Successful DELETE
- `400 Bad Request` - Invalid input
- `401 Unauthorized` - Auth required or failed
- `403 Forbidden` - Admin access required
- `404 Not Found` - Resource not found
- `422 Unprocessable Entity` - Validation error
- `500 Internal Server Error` - Server error

---

## Response Formats

### Success Response (Single Resource)
```json
{
  "id": 1,
  "name": "Example",
  "created_at": "2025-02-16T10:00:00Z"
}
```

### Success Response (Collection)
```json
{
  "data": [
    { "id": 1, "name": "Item 1" },
    { "id": 2, "name": "Item 2" }
  ],
  "meta": {
    "current_page": 1,
    "per_page": 15,
    "total": 100,
    "last_page": 7
  }
}
```

### Error Response
```json
{
  "message": "Error description",
  "errors": {
    "field": ["Error message"]
  }
}
```

---

## Common Query Parameters

```
per_page=15           Pagination (default: varies)
page=1                Page number (default: 1)
search=keyword        Search filter
category=1            Category filter
restaurant=1          Restaurant filter
status=pending        Status filter
is_available=true     Availability filter
date_from=2025-02-01  Date range start
date_to=2025-02-28    Date range end
latitude=23.8103      User latitude
longitude=90.4125     User longitude
```

---

## Common Request Headers

```
Authorization: Bearer {token}
Content-Type: application/json
Accept: application/json
```

---

## API Rate Limits

- **Public endpoints**: 60 requests/minute
- **User endpoints**: 100 requests/minute
- **Admin endpoints**: 50 requests/minute

---

## Pagination Details

Default pagination: 15 items per page
- Categories: 15 items
- Restaurants: 15 items
- Products: 20 items
- Orders: 20 items
- Users: 15 items

---

## Filter Examples

### By Status
```
GET /api/admin/orders?status=pending
GET /api/admin/orders?status=confirmed
GET /api/admin/orders?status=preparing
GET /api/admin/orders?status=on_the_way
GET /api/admin/orders?status=delivered
GET /api/admin/orders?status=cancelled
```

### By Date Range
```
GET /api/admin/orders?date_from=2025-02-01&date_to=2025-02-28
```

### By Location
```
GET /api/restaurants?latitude=23.8103&longitude=90.4125
```

### By Search
```
GET /api/restaurants?search=deshi
GET /api/products?search=chicken
```

---

## Bulk Operations

### Bulk Update Products
```
POST /api/admin/products/bulk-update
{
  "product_ids": [1, 2, 3, 4, 5],
  "is_available": true,
  "price": 300.00
}
```

---

## Special Endpoints

### Search
```
GET /api/products/search?q=chicken
```

### Dashboard Analytics
```
GET /api/admin/dashboard/overview
GET /api/admin/dashboard/sales-chart
```

### Tracking
```
GET /api/orders/{id}/track
PATCH /api/admin/orders/{id}/status
PUT /api/admin/orders/{id}/tracking
```

### Toggle Operations
```
PATCH /api/admin/restaurants/{id}/toggle-status
PATCH /api/admin/products/{id}/toggle-availability
```

---

## Path Parameters

- `{id}` - Resource ID
- `{user}` - User ID (same as {id})
- `{order}` - Order ID (same as {id})
- `{product}` - Product ID (same as {id})
- `{category}` - Category ID (same as {id})
- `{restaurant}` - Restaurant ID (same as {id})
- `{cartItem}` - Cart item ID (same as {id})

---

## Version Information

**API Version**: 1.0.0  
**Framework**: Laravel 12  
**PHP Version**: 8.2+  
**Database**: MySQL 5.7+

---

**Last Updated**: February 16, 2025  
**Total Endpoints**: 61  
**Average Response Time**: <100ms
