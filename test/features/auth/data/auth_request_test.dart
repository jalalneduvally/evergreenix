import 'package:evergreenix_test/features/auth/data/auth_request.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Auth Request Tests', () {
    group('SignUpRequest', () {
      test('should create SignUpRequest instance', () {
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

      test('should convert SignUpRequest to JSON', () {
        final request = SignUpRequest(
          name: 'John Doe',
          emailAddress: 'john@example.com',
          password: 'Password123!',
          phoneNumber: '+1234567890',
        );

        final json = request.toJson();

        expect(json['name'], 'John Doe');
        expect(json['emailAddress'], 'john@example.com');
        expect(json['password'], 'Password123!');
        expect(json['phoneNumber'], '+1234567890');
      });

      test('should have correct string representation', () {
        final request = SignUpRequest(
          name: 'John Doe',
          emailAddress: 'john@example.com',
          password: 'Password123!',
          phoneNumber: '+1234567890',
        );

        final string = request.toString();

        expect(string, contains('SignUpRequest'));
        expect(string, contains('John Doe'));
        expect(string, contains('john@example.com'));
        expect(string, isNot(contains('Password123!')));
        expect(string, isNot(contains('+1234567890')));
      });
    });

    group('SignInRequest', () {
      test('should create SignInRequest instance', () {
        final request = SignInRequest(
          email: 'john@example.com',
          password: 'Password123!',
        );

        expect(request.email, 'john@example.com');
        expect(request.password, 'Password123!');
      });

      test('should convert SignInRequest to JSON', () {
        final request = SignInRequest(
          email: 'john@example.com',
          password: 'Password123!',
        );

        final json = request.toJson();

        expect(json['email'], 'john@example.com');
        expect(json['password'], 'Password123!');
      });

      test('should have correct string representation', () {
        final request = SignInRequest(
          email: 'john@example.com',
          password: 'Password123!',
        );

        final string = request.toString();

        expect(string, contains('SignInRequest'));
        expect(string, contains('john@example.com'));
        expect(string, isNot(contains('Password123!')));
      });
    });
  });
}
