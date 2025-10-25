import 'package:evergreenix_test/features/auth/data/change_password_request.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ChangePasswordRequest Model Tests', () {
    test('should create ChangePasswordRequest correctly', () {
      // Arrange
      const request = ChangePasswordRequest(
        id: 123,
        currentPassword: 'oldPassword123!',
        newPassword: 'newPassword456!',
      );

      // Assert
      expect(request.id, 123);
      expect(request.currentPassword, 'oldPassword123!');
      expect(request.newPassword, 'newPassword456!');
    });

    test('should convert ChangePasswordRequest to JSON correctly', () {
      // Arrange
      const request = ChangePasswordRequest(
        id: 123,
        currentPassword: 'oldPassword123!',
        newPassword: 'newPassword456!',
      );

      // Act
      final json = request.toJson();

      // Assert
      expect(json['id'], 123);
      expect(json['currentPassword'], 'oldPassword123!');
      expect(json['newPassword'], 'newPassword456!');
    });

    test('should test ChangePasswordRequest toString correctly', () {
      // Arrange
      const request = ChangePasswordRequest(
        id: 123,
        currentPassword: 'oldPassword123!',
        newPassword: 'newPassword456!',
      );

      // Act
      final string = request.toString();

      // Assert
      expect(string, contains('id: 123'));
      expect(string, contains('ChangePasswordRequest'));
    });
  });
}
