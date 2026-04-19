import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_shop_case/models/models.dart';
import 'package:flutter_shop_case/services/cart_service.dart';

void main() {
  group('CartService', () {
    late CartService cartService;
    late ProductModel testProduct;

    setUp(() {
      cartService = CartService();
      testProduct = ProductModel(
        id: '1',
        name: 'Test Product',
        description: 'Test description',
        price: 10.0,
        category: 'Home',
        imageUrl: 'https://example.com/test.jpg',
      );
    });

    test('initial cart is empty', () {
      expect(cartService.items, isEmpty);
      expect(cartService.totalItems, 0);
      expect(cartService.totalPrice, 0.0);
    });

    test('addItem adds product to cart', () {
      cartService.addItem(testProduct);

      expect(cartService.items.length, 1);
      expect(cartService.totalItems, 1);
      expect(cartService.totalPrice, 10.0);
    });

    test('addItem with quantity adds correct amount', () {
      cartService.addItem(testProduct, quantity: 3);

      expect(cartService.items.length, 1);
      expect(cartService.totalItems, 3);
      expect(cartService.totalPrice, 30.0);
    });

    test('addItem same product increases quantity', () {
      cartService.addItem(testProduct);
      cartService.addItem(testProduct);

      expect(cartService.items.length, 1);
      expect(cartService.totalItems, 2);
    });

    test('removeItem removes from cart', () {
      cartService.addItem(testProduct);
      final itemId = cartService.items.first.id;

      cartService.removeItem(itemId);

      expect(cartService.items, isEmpty);
    });

    test('updateQuantity updates item quantity', () {
      cartService.addItem(testProduct);
      final itemId = cartService.items.first.id;

      cartService.updateQuantity(itemId, 5);

      expect(cartService.totalItems, 5);
      expect(cartService.totalPrice, 50.0);
    });

    test('updateQuantity with 0 or negative removes item', () {
      cartService.addItem(testProduct);
      final itemId = cartService.items.first.id;

      cartService.updateQuantity(itemId, 0);

      expect(cartService.items, isEmpty);
    });

    test('incrementQuantity increases by 1', () {
      cartService.addItem(testProduct);
      final itemId = cartService.items.first.id;

      cartService.incrementQuantity(itemId);

      expect(cartService.totalItems, 2);
    });

    test('decrementQuantity decreases by 1', () {
      cartService.addItem(testProduct, quantity: 3);
      final itemId = cartService.items.first.id;

      cartService.decrementQuantity(itemId);

      expect(cartService.totalItems, 2);
    });

    test('decrementQuantity removes item when quantity reaches 0', () {
      cartService.addItem(testProduct);
      final itemId = cartService.items.first.id;

      cartService.decrementQuantity(itemId);

      expect(cartService.items, isEmpty);
    });

    test('clear removes all items', () {
      cartService.addItem(testProduct);
      cartService.addItem(ProductModel(
        id: '2',
        name: 'Product 2',
        description: 'Desc 2',
        price: 20.0,
        category: 'Sports',
        imageUrl: 'https://example.com/2.jpg',
      ));

      cartService.clear();

      expect(cartService.items, isEmpty);
    });

    test('isInCart returns correct value', () {
      expect(cartService.isInCart('1'), false);

      cartService.addItem(testProduct);

      expect(cartService.isInCart('1'), true);
      expect(cartService.isInCart('999'), false);
    });

    test('getItemByProduct returns correct item', () {
      cartService.addItem(testProduct);

      final item = cartService.getItemByProduct('1');

      expect(item, isNotNull);
      expect(item?.product.name, 'Test Product');
    });

    test('getItemByProduct returns null for non-existent product', () {
      final item = cartService.getItemByProduct('999');

      expect(item, isNull);
    });

    test('multiple products calculate correctly', () {
      cartService.addItem(testProduct);
      cartService.addItem(ProductModel(
        id: '2',
        name: 'Product 2',
        description: 'Desc 2',
        price: 25.0,
        category: 'Sports',
        imageUrl: 'https://example.com/2.jpg',
      ));

      expect(cartService.items.length, 2);
      expect(cartService.totalItems, 2);
      expect(cartService.totalPrice, 35.0); // 10 + 25
    });
  });
}
