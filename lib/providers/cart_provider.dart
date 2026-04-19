import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../services/services.dart';

/// Cart Provider - Manages shopping cart state
class CartProvider extends ChangeNotifier {
  final CartService _cartService = CartService();

  List<CartItemModel> get items => _cartService.items;
  int get totalItems => _cartService.totalItems;
  double get totalPrice => _cartService.totalPrice;

  /// Add item to cart
  void addItem(ProductModel product, {int quantity = 1}) {
    _cartService.addItem(product, quantity: quantity);
    notifyListeners();
  }

  /// Remove item from cart
  void removeItem(String itemId) {
    _cartService.removeItem(itemId);
    notifyListeners();
  }

  /// Update item quantity
  void updateQuantity(String itemId, int quantity) {
    _cartService.updateQuantity(itemId, quantity);
    notifyListeners();
  }

  /// Increment item quantity
  void incrementQuantity(String itemId) {
    _cartService.incrementQuantity(itemId);
    notifyListeners();
  }

  /// Decrement item quantity
  void decrementQuantity(String itemId) {
    _cartService.decrementQuantity(itemId);
    notifyListeners();
  }

  /// Clear cart
  void clear() {
    _cartService.clear();
    notifyListeners();
  }

  /// Check if product is in cart
  bool isInCart(String productId) {
    return _cartService.isInCart(productId);
  }

  /// Get cart item for specific product
  CartItemModel? getItemByProduct(String productId) {
    return _cartService.getItemByProduct(productId);
  }
}
