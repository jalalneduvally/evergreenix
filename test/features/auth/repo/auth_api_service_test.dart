import 'package:evergreenix_test/features/auth/data/auth_request.dart';
import 'package:evergreenix_test/features/auth/data/auth_response.dart';
import 'package:evergreenix_test/features/auth/repo/auth_api_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AuthApiService Tests', () {
    late AuthApiService authApiService;

    setUp(() {
      authApiService = AuthApiService();
    });

    group('Sign Up', () {
      test('should create AuthApiService instance', () {
        expect(authApiService, isA<AuthApiService>());
      });

      test('should handle sign up request creation', () {
        final request = SignUpRequest(
          name: 'John Doe',
          emailAddress: 'john@example.com',
          password: 'Password123!',
          phoneNumber: '+1234567890',
        );

        expect(request.name, 'John Doe');
        expect(request.emailAddress, 'john@example.com');
        expect(request.password, 'Password123!');
        expect(request.phoneNumber, '+1234567890');
      });
    });

    group('Sign In', () {
      test('should handle sign in request creation', () {
        final request = SignInRequest(
          email: 'john@example.com',
          password: 'Password123!',
        );

        expect(request.email, 'john@example.com');
        expect(request.password, 'Password123!');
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
  });
}
