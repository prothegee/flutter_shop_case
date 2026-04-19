import '../models/models.dart';

/// Cart Service
/// 
/// Manages shopping cart operations using provider pattern for state management.
class CartService {
  final List<CartItemModel> _items = [];

  List<CartItemModel> get items => List.unmodifiable(_items);

  /// Get total number of items in cart
  int get totalItems {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  /// Get total price of all items in cart
  double get totalPrice {
    return _items.fold(0, (sum, item) => sum + item.totalPrice);
  }

  /// Add item to cart
  void addItem(ProductModel product, {int quantity = 1}) {
    final existingIndex = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingIndex != -1) {
      // Update quantity if item already exists
      _items[existingIndex].quantity += quantity;
    } else {
      // Add new item
      _items.add(CartItemModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        product: product,
        quantity: quantity,
      ));
    }
  }

  /// Remove item from cart
  void removeItem(String itemId) {
    _items.removeWhere((item) => item.id == itemId);
  }

  /// Update item quantity
  void updateQuantity(String itemId, int quantity) {
    final index = _items.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index].quantity = quantity;
      }
    }
  }

  /// Increment item quantity
  void incrementQuantity(String itemId) {
    final index = _items.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      _items[index].quantity++;
    }
  }

  /// Decrement item quantity
  void decrementQuantity(String itemId) {
    final index = _items.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      if (_items[index].quantity <= 1) {
        _items.removeAt(index);
      } else {
        _items[index].quantity--;
      }
    }
  }

  /// Clear all items from cart
  void clear() {
    _items.clear();
  }

  /// Check if product is in cart
  bool isInCart(String productId) {
    return _items.any((item) => item.product.id == productId);
  }

  /// Get cart item for specific product
  CartItemModel? getItemByProduct(String productId) {
    try {
      return _items.firstWhere((item) => item.product.id == productId);
    } catch (e) {
      return null;
    }
  }
}
