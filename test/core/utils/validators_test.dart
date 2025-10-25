import 'package:evergreenix_test/core/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Validators Tests', () {
    group('Email Validation', () {
      test('should return null for valid email', () {
        expect(Validators.validateEmail('test@example.com'), isNull);
        expect(Validators.validateEmail('user.name@domain.co.uk'), isNull);
        expect(Validators.validateEmail('test+tag@example.org'), isNull);
      });

      test('should return error message for invalid email', () {
        expect(Validators.validateEmail(''), equals('Email is required'));
        expect(Validators.validateEmail(null), equals('Email is required'));
        expect(
          Validators.validateEmail('invalid-email'),
          equals('Please enter a valid email address'),
        );
        expect(
          Validators.validateEmail('test@'),
          equals('Please enter a valid email address'),
        );
        expect(
          Validators.validateEmail('@example.com'),
          equals('Please enter a valid email address'),
        );
      });

      test('should validate email format correctly', () {
        expect(Validators.isValidEmail('test@example.com'), isTrue);
        expect(Validators.isValidEmail('invalid-email'), isFalse);
        expect(Validators.isValidEmail(''), isFalse);
      });
    });

    group('Password Validation', () {
      test('should return null for valid password', () {
        expect(Validators.validatePassword('Password123!'), isNull);
        expect(Validators.validatePassword('MySecure1@'), isNull);
        expect(Validators.validatePassword('TestPass9#'), isNull);
      });

      test('should return error message for invalid password', () {
        expect(Validators.validatePassword(''), equals('Password is required'));
        expect(
          Validators.validatePassword(null),
          equals('Password is required'),
        );
        expect(
          Validators.validatePassword('123'),
          equals('Password must be at least 8 characters long'),
        );
        expect(
          Validators.validatePassword('password'),
          equals('Password must contain at least one uppercase letter'),
        );
        expect(
          Validators.validatePassword('PASSWORD'),
          equals('Password must contain at least one lowercase letter'),
        );
        expect(
          Validators.validatePassword('Password'),
          equals('Password must contain at least one number'),
        );
        expect(
          Validators.validatePassword('Password123'),
          equals('Password must contain at least one special character'),
        );
      });

      test('should validate password format correctly', () {
        expect(Validators.isValidPassword('Password123!'), isTrue);
        expect(Validators.isValidPassword('password'), isFalse);
        expect(Validators.isValidPassword(''), isFalse);
      });
    });

    group('Name Validation', () {
      test('should return null for valid name', () {
        expect(Validators.validateName('John Doe'), isNull);
        expect(Validators.validateName('Jane Smith'), isNull);
        expect(Validators.validateName('A B C'), isNull);
      });

      test('should return error message for invalid name', () {
        expect(Validators.validateName(''), equals('Name is required'));
        expect(Validators.validateName(null), equals('Name is required'));
        expect(
          Validators.validateName('A'),
          equals('Name must be at least 2 characters long'),
        );
        expect(
          Validators.validateName('John123'),
          equals('Name can only contain letters and spaces'),
        );
        expect(
          Validators.validateName('John@Doe'),
          equals('Name can only contain letters and spaces'),
        );
      });

      test('should validate name format correctly', () {
        expect(Validators.isValidName('John Doe'), isTrue);
        expect(Validators.isValidName('John123'), isFalse);
        expect(Validators.isValidName(''), isFalse);
      });
    });

    group('Password Confirmation Validation', () {
      test('should return null for matching passwords', () {
        expect(
          Validators.validatePasswordConfirmation(
            'Password123!',
            'Password123!',
          ),
          isNull,
        );
      });

      test('should return error message for non-matching passwords', () {
        expect(
          Validators.validatePasswordConfirmation(
            'Password123!',
            'Different123!',
          ),
          equals('Passwords do not match'),
        );
        expect(
          Validators.validatePasswordConfirmation('', 'Password123!'),
          equals('Password confirmation is required'),
        );
        expect(
          Validators.validatePasswordConfirmation(null, 'Password123!'),
          equals('Password confirmation is required'),
        );
      });
    });

    group('Required Field Validation', () {
      test('should return null for non-empty value', () {
        expect(Validators.validateRequired('test', 'Field'), isNull);
        expect(Validators.validateRequired('123', 'Field'), isNull);
      });

      test('should return error message for empty value', () {
        expect(
          Validators.validateRequired('', 'Field'),
          equals('Field is required'),
        );
        expect(
          Validators.validateRequired(null, 'Field'),
          equals('Field is required'),
        );
      });
    });
  });
}
