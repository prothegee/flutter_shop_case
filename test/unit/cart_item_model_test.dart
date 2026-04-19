import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_shop_case/models/models.dart';

void main() {
  group('CartItemModel', () {
    late ProductModel testProduct;

    setUp(() {
      testProduct = ProductModel(
        id: '1',
        name: 'Test Product',
        description: 'Test description',
        price: 10.0,
        category: 'Home',
        imageUrl: 'https://example.com/test.jpg',
      );
    });

    test('fromJson creates valid model', () {
      final json = {
        'id': 'cart1',
        'product': {
          'id': '1',
          'name': 'Test Product',
          'description': 'Test description',
          'price': 10.0,
          'category': 'Home',
          'image_url': 'https://example.com/test.jpg',
        },
        'quantity': 3,
      };

      final cartItem = CartItemModel.fromJson(json);

      expect(cartItem.id, 'cart1');
      expect(cartItem.product.name, 'Test Product');
      expect(cartItem.quantity, 3);
    });

    test('toJson returns correct structure', () {
      final cartItem = CartItemModel(
        id: 'cart1',
        product: testProduct,
        quantity: 2,
      );

      final json = cartItem.toJson();

      expect(json['id'], 'cart1');
      expect(json['quantity'], 2);
      expect(json['product']['name'], 'Test Product');
    });

    test('totalPrice calculates correctly', () {
      final cartItem = CartItemModel(
        id: 'cart1',
        product: testProduct,
        quantity: 3,
      );

      expect(cartItem.totalPrice, 30.0); // 10.0 * 3
    });

    test('totalPrice with quantity 1', () {
      final cartItem = CartItemModel(
        id: 'cart1',
        product: testProduct,
        quantity: 1,
      );

      expect(cartItem.totalPrice, 10.0);
    });

    test('copyWith updates specified fields', () {
      final cartItem = CartItemModel(
        id: 'cart1',
        product: testProduct,
        quantity: 1,
      );

      final updated = cartItem.copyWith(quantity: 5);

      expect(updated.quantity, 5);
      expect(updated.id, 'cart1'); // Unchanged
    });
  });
}
