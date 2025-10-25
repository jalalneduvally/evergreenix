import 'package:evergreenix_test/features/auth/data/auth_response.dart';
import 'package:evergreenix_test/features/auth/data/user_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Auth Response Tests', () {
    group('AuthResponse', () {
      test('should create AuthResponse instance', () {
        final response = AuthResponse(
          success: true,
          message: 'Success',
          authToken: 'token123',
          refreshToken: 'refresh123',
        );

        expect(response.success, isTrue);
        expect(response.message, 'Success');
        expect(response.authToken, 'token123');
        expect(response.refreshToken, 'refresh123');
        expect(response.user, isNull);
        expect(response.errors, isNull);
      });

      test('should create AuthResponse with user', () {
        final user = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );

        final response = AuthResponse(
          success: true,
          message: 'Success',
          user: user,
        );

        expect(response.success, isTrue);
        expect(response.message, 'Success');
        expect(response.user, isNotNull);
        expect(response.user?.name, 'John Doe');
      });

      test('should create AuthResponse from JSON', () {
        final json = {
          'success': true,
          'message': 'Login successful',
          'authToken': 'token123',
          'refreshToken': 'refresh123',
          'user': {
            'clientId': '123',
            'name': 'John Doe',
            'email': 'john@example.com',
            'accountTypesDomainModels': [],
          },
          'errors': {
            'email': ['Email is required'],
          },
        };

        final response = AuthResponse.fromJson(json);

        expect(response.success, isTrue);
        expect(response.message, 'Login successful');
        expect(response.authToken, 'token123');
        expect(response.refreshToken, 'refresh123');
        expect(response.user, isNotNull);
        expect(response.user?.name, 'John Doe');
        expect(response.errors, isNotNull);
        expect(response.errors?['email'], isA<List>());
      });

      test('should handle null values in JSON', () {
        final json = {'success': false, 'message': 'Error occurred'};

        final response = AuthResponse.fromJson(json);

        expect(response.success, isFalse);
        expect(response.message, 'Error occurred');
        expect(response.authToken, isNull);
        expect(response.refreshToken, isNull);
        expect(response.user, isNull);
        expect(response.errors, isNull);
      });

      test('should convert AuthResponse to JSON', () {
        final user = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );

        final response = AuthResponse(
          success: true,
          message: 'Success',
          authToken: 'token123',
          refreshToken: 'refresh123',
          user: user,
          errors: {
            'email': ['Email is required'],
          },
        );

        final json = response.toJson();

        expect(json['success'], isTrue);
        expect(json['message'], 'Success');
        expect(json['authToken'], 'token123');
        expect(json['refreshToken'], 'refresh123');
        expect(json['user'], isA<Map<String, dynamic>>());
        expect(json['errors'], isA<Map<String, dynamic>>());
      });

      test('should have correct string representation', () {
        final response = AuthResponse(
          success: true,
          message: 'Success',
          authToken: 'token123',
        );

        final string = response.toString();

        expect(string, contains('AuthResponse'));
        expect(string, contains('success: true'));
        expect(string, contains('message: Success'));
        expect(string, contains('authToken: ***'));
        expect(string, isNot(contains('token123')));
      });
    });

    group('ApiError', () {
      test('should create ApiError instance', () {
        final error = ApiError(
          message: 'Validation failed',
          statusCode: 400,
          errors: {
            'email': ['Email is required'],
          },
        );

        expect(error.message, 'Validation failed');
        expect(error.statusCode, 400);
        expect(error.errors, isNotNull);
        expect(error.errors?['email'], isA<List>());
      });

      test('should create ApiError from JSON', () {
        final json = {
          'message': 'Validation failed',
          'status_code': 400,
          'errors': {
            'email': ['Email is required'],
            'password': ['Password is required'],
          },
        };

        final error = ApiError.fromJson(json);

        expect(error.message, 'Validation failed');
        expect(error.statusCode, 400);
        expect(error.errors, isNotNull);
        expect(error.errors?['email'], isA<List>());
        expect(error.errors?['password'], isA<List>());
      });

      test('should handle null values in JSON', () {
        final json = {'message': 'Error occurred'};

        final error = ApiError.fromJson(json);

        expect(error.message, 'Error occurred');
        expect(error.statusCode, isNull);
        expect(error.errors, isNull);
      });

      test('should have correct string representation', () {
        final error = ApiError(message: 'Validation failed', statusCode: 400);

        final string = error.toString();

        expect(string, contains('ApiError'));
        expect(string, contains('message: Validation failed'));
        expect(string, contains('statusCode: 400'));
      });
    });
  });
}
