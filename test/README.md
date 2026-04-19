# Tests

## Structure

```
test/
├── widget_test.dart          # Widget integration tests
└── unit/                     # Unit tests
    ├── user_model_test.dart       # UserModel serialization
    ├── product_model_test.dart    # ProductModel serialization
    ├── cart_item_model_test.dart  # CartItemModel calculations
    ├── cart_service_test.dart     # Cart operations
    ├── cart_provider_test.dart    # Cart state management
    ├── auth_service_test.dart     # Authentication service
    ├── auth_provider_test.dart    # Auth state management
    └── theme_service_test.dart    # Theme persistence
```

## Running Tests

```bash
# All tests
flutter test

# Unit tests only
flutter test test/unit/

# Widget tests only
flutter test test/widget_test.dart

# With coverage
flutter test --coverage
```

## Test Results

| Category | Count | Status |
|----------|-------|--------|
| Unit tests | 54 | ✓ Passing |
| Widget tests | 3 | ✓ Passing |
| **Total** | **57** | **✓ All Passing** |
