# Backend Data Fetch Guide

This document describes how to structure backend API responses so the Flutter app can properly consume them.

---

## Table of Contents

1. [Authentication](#authentication)
2. [Products](#products)
3. [Categories](#categories)
4. [Cart & Checkout](#cart--checkout)
5. [File Reference Map](#file-reference-map)

---

## Authentication

### Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/auth/login` | Sign in with credentials |
| POST | `/auth/register` | Create new account |
| POST | `/auth/logout` | Sign out / invalidate token |
| GET | `/auth/me` | Get current user profile |

### Request: POST `/auth/login`

```json
{
  "username": "demouser",
  "password": "demouser"
}
```

### Response: 200 OK

```json
{
  "id": "1",
  "username": "demouser",
  "email": "demouser@example.com",
  "full_name": "Demo User",
  "avatar": "https://example.com/avatar.jpg",
  "created_at": "2024-01-15T10:30:00Z"
}
```

### Request: POST `/auth/register`

```json
{
  "username": "newuser",
  "password": "password123",
  "email": "newuser@example.com",
  "full_name": "New User"
}
```

### Response: 201 Created

```json
{
  "id": "2",
  "username": "newuser",
  "email": "newuser@example.com",
  "full_name": "New User",
  "avatar": null,
  "created_at": "2024-01-16T08:00:00Z"
}
```

### Files to Update
- `lib/services/auth_service.dart` - Replace mock logic with `http.post()` calls
- `lib/providers/auth_provider.dart` - Already wired to AuthService

---

## Products

### Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/products` | Get all products |
| GET | `/products/popular` | Get popular/featured products |
| GET | `/products?category=Electronics` | Get products by category |
| GET | `/products/{id}` | Get single product detail |

### Response: GET `/products`

```json
[
  {
    "id": "1",
    "name": "Wireless Headphones",
    "description": "Premium noise-cancelling wireless headphones with 30-hour battery life",
    "price": 199.99,
    "category": "Electronics",
    "image_url": "https://example.com/images/headphones.jpg",
    "is_popular": true,
    "stock": 50,
    "rating": 4.5,
    "review_count": 128
  }
]
```

### Response: GET `/products/popular`

```json
[
  {
    "id": "1",
    "name": "Wireless Headphones",
    "description": "Premium noise-cancelling wireless headphones",
    "price": 199.99,
    "category": "Electronics",
    "image_url": "https://example.com/images/headphones.jpg",
    "is_popular": true,
    "stock": 50,
    "rating": 4.5,
    "review_count": 128
  }
]
```

### Files to Update
- `lib/services/product_service.dart` - Replace `_getMockProducts()` with `http.get()` calls
- `lib/providers/product_provider.dart` - Already wired to ProductService

---

## Categories

### Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/categories` | Get all available categories |

### Response: GET `/categories`

```json
[
  "Electronics",
  "Sports",
  "Home",
  "Accessories"
]
```

### Files to Update
- `lib/services/product_service.dart` - `getCategories()` method
- `lib/providers/product_provider.dart` - `loadCategories()` method

---

## Cart & Checkout

### Endpoints (Future Implementation)

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/cart` | Add item to cart |
| DELETE | `/cart/{item_id}` | Remove item from cart |
| PUT | `/cart/{item_id}` | Update item quantity |
| GET | `/cart` | Get cart items |
| POST | `/checkout` | Process checkout |

### Request: POST `/checkout`

```json
{
  "items": [
    {
      "product_id": "1",
      "quantity": 2
    }
  ],
  "shipping_address": {
    "street": "123 Main St",
    "city": "Springfield",
    "state": "IL",
    "zip": "62701"
  },
  "payment_method": {
    "type": "card",
    "token": "tok_visa"
  }
}
```

### Response: POST `/checkout`

```json
{
  "order_id": "ORD-2024-001",
  "status": "confirmed",
  "total": 439.98,
  "created_at": "2024-01-20T14:30:00Z"
}
```

### Files to Update
- `lib/services/cart_service.dart` - Currently local-only, add API sync
- `lib/pages/checkout/checkout_page.dart` - Call `/checkout` endpoint

---

## File Reference Map

### What data is fetched where?

| Feature | File | Method to Update |
|---------|------|-----------------|
| Sign in | `lib/services/auth_service.dart` | `signIn()` |
| Sign up | `lib/services/auth_service.dart` | `signUp()` |
| Session cache | `lib/services/auth_service.dart` | `saveSession()`, `getCachedSession()` |
| All products | `lib/services/product_service.dart` | `getProducts()` |
| Popular products | `lib/services/product_service.dart` | `getPopularProducts()` |
| Products by category | `lib/services/product_service.dart` | `getProductsByCategory()` |
| Categories list | `lib/services/product_service.dart` | `getCategories()` |
| Add to cart | `lib/services/cart_service.dart` | `addItem()` |
| Remove from cart | `lib/services/cart_service.dart` | `removeItem()` |
| Process checkout | `lib/pages/checkout/checkout_page.dart` | `_processCheckout()` |

### Model Files (JSON structure reference)

| Model | File |
|-------|------|
| User | `lib/models/user.dart` |
| Product | `lib/models/product.dart` |
| Cart Item | `lib/models/cart_item.dart` |

---

## Implementation Checklist

- [ ] Replace `signIn()` mock with actual `http.post()` to `/auth/login`
- [ ] Replace `signUp()` mock with actual `http.post()` to `/auth/register`
- [ ] Replace `_getMockProducts()` with `http.get()` to `/products`
- [ ] Replace category mock with `http.get()` to `/categories`
- [ ] Add HTTP headers for authentication token (e.g., `Authorization: Bearer <token>`)
- [ ] Add error handling for network failures and HTTP error codes
- [ ] Add loading states and retry logic
- [ ] Implement cart sync with backend (optional)

---

## Notes

- All prices should be sent as numbers (not strings)
- Dates should be ISO 8601 format
- The `is_popular` field determines which items show on the landing page "Popular Products" section
- Image URLs should be absolute URLs (not relative paths)
- Empty values should be `null`, not empty strings (except where noted)
