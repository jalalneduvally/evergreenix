import 'package:evergreenix_test/features/auth/data/user_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('User Model Tests', () {
    group('AccountType', () {
      test('should create AccountType instance', () {
        final accountType = AccountType(
          accountType: 1,
          accountTypeName: 'Admin',
        );

        expect(accountType.accountType, 1);
        expect(accountType.accountTypeName, 'Admin');
      });

      test('should create AccountType from JSON', () {
        final json = {'accountType': 2, 'accountTypeName': 'User'};

        final accountType = AccountType.fromJson(json);

        expect(accountType.accountType, 2);
        expect(accountType.accountTypeName, 'User');
      });

      test('should convert AccountType to JSON', () {
        final accountType = AccountType(
          accountType: 1,
          accountTypeName: 'Admin',
        );

        final json = accountType.toJson();

        expect(json['accountType'], 1);
        expect(json['accountTypeName'], 'Admin');
      });

      test('should handle null values in JSON', () {
        final json = {'accountType': null, 'accountTypeName': null};

        final accountType = AccountType.fromJson(json);

        expect(accountType.accountType, 0);
        expect(accountType.accountTypeName, '');
      });
    });

    group('User', () {
      test('should create User instance', () {
        final user = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );

        expect(user.clientId, '123');
        expect(user.name, 'John Doe');
        expect(user.email, 'john@example.com');
        expect(user.accountTypes, isEmpty);
      });

      test('should create User with account types', () {
        final accountTypes = [
          AccountType(accountType: 1, accountTypeName: 'Admin'),
          AccountType(accountType: 2, accountTypeName: 'User'),
        ];

        final user = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
          accountTypes: accountTypes,
        );

        expect(user.accountTypes, hasLength(2));
        expect(user.accountTypes[0].accountTypeName, 'Admin');
        expect(user.accountTypes[1].accountTypeName, 'User');
      });

      test('should create User from JSON', () {
        final json = {
          'clientId': '123',
          'name': 'John Doe',
          'email': 'john@example.com',
          'accountTypesDomainModels': [
            {'accountType': 1, 'accountTypeName': 'Admin'},
          ],
        };

        final user = User.fromJson(json);

        expect(user.clientId, '123');
        expect(user.name, 'John Doe');
        expect(user.email, 'john@example.com');
        expect(user.accountTypes, hasLength(1));
        expect(user.accountTypes[0].accountTypeName, 'Admin');
      });

      test('should convert User to JSON', () {
        final accountTypes = [
          AccountType(accountType: 1, accountTypeName: 'Admin'),
        ];

        final user = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
          accountTypes: accountTypes,
        );

        final json = user.toJson();

        expect(json['clientId'], '123');
        expect(json['name'], 'John Doe');
        expect(json['email'], 'john@example.com');
        expect(json['accountTypesDomainModels'], isA<List>());
        expect(json['accountTypesDomainModels'][0]['accountTypeName'], 'Admin');
      });

      test('should handle null values in JSON', () {
        final json = {
          'clientId': null,
          'name': null,
          'email': null,
          'accountTypesDomainModels': null,
        };

        final user = User.fromJson(json);

        expect(user.clientId, '');
        expect(user.name, '');
        expect(user.email, '');
        expect(user.accountTypes, isEmpty);
      });

      test('should create copy with updated values', () {
        final user = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );

        final updatedUser = user.copyWith(
          name: 'Jane Doe',
          email: 'jane@example.com',
        );

        expect(updatedUser.clientId, '123');
        expect(updatedUser.name, 'Jane Doe');
        expect(updatedUser.email, 'jane@example.com');
        expect(updatedUser.accountTypes, isEmpty);
      });

      test('should test equality', () {
        final user1 = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );

        final user2 = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );

        final user3 = User(
          clientId: '456',
          name: 'John Doe',
          email: 'john@example.com',
        );

        expect(user1, equals(user2));
        expect(user1, isNot(equals(user3)));
      });

      test('should test hashCode', () {
        final user1 = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );

        final user2 = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );

        expect(user1.hashCode, equals(user2.hashCode));
      });
    });
  });
}
