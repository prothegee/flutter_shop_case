import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_shop_case/providers/cart_provider.dart';
import 'package:flutter_shop_case/models/models.dart';

void main() {
  group('CartProvider', () {
    late CartProvider cartProvider;
    late ProductModel testProduct;

    setUp(() {
      cartProvider = CartProvider();
      testProduct = ProductModel(
        id: '1',
        name: 'Test Product',
        description: 'Test description',
        price: 10.0,
        category: 'Home',
        imageUrl: 'https://example.com/test.jpg',
      );
    });

    test('initial state is empty', () {
      expect(cartProvider.items, isEmpty);
      expect(cartProvider.totalItems, 0);
      expect(cartProvider.totalPrice, 0.0);
    });

    test('addItem updates state', () {
      cartProvider.addItem(testProduct);

      expect(cartProvider.items.length, 1);
      expect(cartProvider.totalItems, 1);
      expect(cartProvider.totalPrice, 10.0);
    });

    test('addItem same product increases quantity', () {
      cartProvider.addItem(testProduct);
      cartProvider.addItem(testProduct);

      expect(cartProvider.items.length, 1);
      expect(cartProvider.totalItems, 2);
    });

    test('removeItem updates state', () {
      cartProvider.addItem(testProduct);
      final itemId = cartProvider.items.first.id;

      cartProvider.removeItem(itemId);

      expect(cartProvider.items, isEmpty);
    });

    test('incrementQuantity updates quantity', () {
      cartProvider.addItem(testProduct);
      final itemId = cartProvider.items.first.id;

      cartProvider.incrementQuantity(itemId);

      expect(cartProvider.totalItems, 2);
    });

    test('decrementQuantity updates quantity', () {
      cartProvider.addItem(testProduct, quantity: 3);
      final itemId = cartProvider.items.first.id;

      cartProvider.decrementQuantity(itemId);

      expect(cartProvider.totalItems, 2);
    });

    test('clear empties cart', () {
      cartProvider.addItem(testProduct);
      cartProvider.addItem(ProductModel(
        id: '2',
        name: 'Product 2',
        description: 'Desc 2',
        price: 20.0,
        category: 'Sports',
        imageUrl: 'https://example.com/2.jpg',
      ));

      cartProvider.clear();

      expect(cartProvider.items, isEmpty);
      expect(cartProvider.totalItems, 0);
      expect(cartProvider.totalPrice, 0.0);
    });

    test('isInCart returns correct value', () {
      expect(cartProvider.isInCart('1'), false);

      cartProvider.addItem(testProduct);

      expect(cartProvider.isInCart('1'), true);
      expect(cartProvider.isInCart('999'), false);
    });
  });
}
