import 'package:evergreenix_test/features/auth/data/auth_response.dart';
import 'package:evergreenix_test/features/auth/data/user_model.dart';
import 'package:evergreenix_test/features/auth/presentation/provider/auth_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AuthProvider Tests', () {
    late AuthProvider authProvider;

    setUp(() {
      authProvider = AuthProvider();
    });

    group('Initial State', () {
      test('should have correct initial state', () {
        expect(authProvider.currentUser, isNull);
        expect(authProvider.isLoading, isFalse);
        expect(authProvider.errorMessage, isNull);
        expect(authProvider.isLoggedIn, isFalse);
      });
    });

    group('User Model', () {
      test('should create User instance', () {
        final user = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );

        expect(user.clientId, '123');
        expect(user.name, 'John Doe');
        expect(user.email, 'john@example.com');
      });

      test('should create User from JSON', () {
        final json = {
          'clientId': '123',
          'name': 'John Doe',
          'email': 'john@example.com',
          'accountTypesDomainModels': [],
        };

        final user = User.fromJson(json);

        expect(user.clientId, '123');
        expect(user.name, 'John Doe');
        expect(user.email, 'john@example.com');
      });
    });

    group('AuthResponse', () {
      test('should create AuthResponse from JSON', () {
        final json = {
          'success': true,
          'message': 'Test message',
          'authToken': 'test_token',
          'user': {
            'clientId': '123',
            'name': 'John Doe',
            'email': 'john@example.com',
            'accountTypesDomainModels': [],
          },
        };

        final response = AuthResponse.fromJson(json);

        expect(response.success, isTrue);
        expect(response.message, 'Test message');
        expect(response.authToken, 'test_token');
        expect(response.user?.name, 'John Doe');
      });
    });

    group('Clear Error', () {
      test('should clear error message', () {
        // Act
        authProvider.clearError();

        // Assert
        expect(authProvider.errorMessage, isNull);
      });
    });
  });
}
