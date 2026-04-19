import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_shop_case/models/models.dart';

void main() {
  group('UserModel', () {
    test('fromJson creates valid model', () {
      final json = {
        'id': '1',
        'username': 'demouser',
        'email': 'demouser@example.com',
        'full_name': 'Demo User',
        'avatar': 'https://example.com/avatar.jpg',
        'created_at': '2024-01-15T10:30:00Z',
      };

      final user = UserModel.fromJson(json);

      expect(user.id, '1');
      expect(user.username, 'demouser');
      expect(user.email, 'demouser@example.com');
      expect(user.fullName, 'Demo User');
      expect(user.avatar, 'https://example.com/avatar.jpg');
    });

    test('fromJson handles missing optional fields', () {
      final json = {
        'id': '2',
        'username': 'testuser',
        'email': 'test@example.com',
      };

      final user = UserModel.fromJson(json);

      expect(user.id, '2');
      expect(user.fullName, isNull);
      expect(user.avatar, isNull);
    });

    test('toJson returns correct structure', () {
      final user = UserModel(
        id: '1',
        username: 'demouser',
        email: 'demouser@example.com',
        fullName: 'Demo User',
        createdAt: DateTime.utc(2024, 1, 15, 10, 30),
      );

      final json = user.toJson();

      expect(json['id'], '1');
      expect(json['username'], 'demouser');
      expect(json['email'], 'demouser@example.com');
      expect(json['full_name'], 'Demo User');
    });

    test('copyWith updates specified fields', () {
      final user = UserModel(
        id: '1',
        username: 'demouser',
        email: 'demouser@example.com',
        createdAt: DateTime.now(),
      );

      final updated = user.copyWith(fullName: 'Updated Name');

      expect(updated.fullName, 'Updated Name');
      expect(updated.username, 'demouser'); // Unchanged
      expect(updated.email, 'demouser@example.com'); // Unchanged
    });

    test('toString returns readable format', () {
      final user = UserModel(
        id: '1',
        username: 'demouser',
        email: 'demouser@example.com',
        createdAt: DateTime.now(),
      );

      expect(user.toString(), contains('demouser'));
    });
  });
}
