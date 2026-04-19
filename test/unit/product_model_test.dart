import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_shop_case/models/models.dart';

void main() {
  group('ProductModel', () {
    test('fromJson creates valid model', () {
      final json = {
        'id': '1',
        'name': 'Wireless Headphones',
        'description': 'Premium headphones',
        'price': 199.99,
        'category': 'Electronics',
        'image_url': 'https://example.com/image.jpg',
        'is_popular': true,
        'stock': 50,
        'rating': 4.5,
        'review_count': 128,
      };

      final product = ProductModel.fromJson(json);

      expect(product.id, '1');
      expect(product.name, 'Wireless Headphones');
      expect(product.price, 199.99);
      expect(product.category, 'Electronics');
      expect(product.isPopular, true);
      expect(product.stock, 50);
      expect(product.rating, 4.5);
      expect(product.reviewCount, 128);
    });

    test('fromJson handles missing optional fields', () {
      final json = {
        'id': '2',
        'name': 'Basic Item',
        'description': 'A basic item',
        'price': 9.99,
        'category': 'Home',
        'image_url': 'https://example.com/basic.jpg',
      };

      final product = ProductModel.fromJson(json);

      expect(product.isPopular, false); // Default value
      expect(product.stock, 0); // Default value
      expect(product.rating, isNull);
      expect(product.reviewCount, isNull);
    });

    test('toJson returns correct structure', () {
      final product = ProductModel(
        id: '1',
        name: 'Test Product',
        description: 'Test description',
        price: 49.99,
        category: 'Sports',
        imageUrl: 'https://example.com/test.jpg',
        isPopular: true,
        stock: 100,
        rating: 4.0,
        reviewCount: 50,
      );

      final json = product.toJson();

      expect(json['name'], 'Test Product');
      expect(json['price'], 49.99);
      expect(json['is_popular'], true);
      expect(json['stock'], 100);
    });

    test('copyWith updates specified fields', () {
      final product = ProductModel(
        id: '1',
        name: 'Original',
        description: 'Original desc',
        price: 10.0,
        category: 'Home',
        imageUrl: 'https://example.com/orig.jpg',
      );

      final updated = product.copyWith(name: 'Updated', price: 20.0);

      expect(updated.name, 'Updated');
      expect(updated.price, 20.0);
      expect(product.category, 'Home'); // Unchanged
    });
  });
}
