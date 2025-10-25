import 'package:evergreenix_test/features/company/data/company_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Company Model Tests', () {
    test('should create Company from JSON correctly', () {
      // Arrange
      final json = {
        'id': 123,
        'companyName': 'Test Company Inc.',
        'website': 'https://testcompany.com',
        'headquarters': 'New York, NY',
        'employeeCount': 500,
        'description': 'A test company for demonstration purposes',
        'organizationId': '3fa85f64-5717-4562-b3fc-2c963f66afa6',
      };

      // Act
      final company = Company.fromJson(json);

      // Assert
      expect(company.id, 123);
      expect(company.companyName, 'Test Company Inc.');
      expect(company.website, 'https://testcompany.com');
      expect(company.headquarters, 'New York, NY');
      expect(company.employeeCount, 500);
      expect(company.description, 'A test company for demonstration purposes');
      expect(company.organizationId, '3fa85f64-5717-4562-b3fc-2c963f66afa6');
    });

    test('should create Company from JSON with null values', () {
      // Arrange
      final json = {
        'id': 0,
        'companyName': '',
        'website': '',
        'headquarters': '',
        'employeeCount': 0,
        'description': '',
        'organizationId': '',
      };

      // Act
      final company = Company.fromJson(json);

      // Assert
      expect(company.id, 0);
      expect(company.companyName, '');
      expect(company.website, '');
      expect(company.headquarters, '');
      expect(company.employeeCount, 0);
      expect(company.description, '');
      expect(company.organizationId, '');
    });

    test('should convert Company to JSON correctly', () {
      // Arrange
      const company = Company(
        id: 456,
        companyName: 'Another Company',
        website: 'https://anothercompany.com',
        headquarters: 'San Francisco, CA',
        employeeCount: 1000,
        description: 'Another test company',
        organizationId: '12345678-1234-1234-1234-123456789012',
      );

      // Act
      final json = company.toJson();

      // Assert
      expect(json['id'], 456);
      expect(json['companyName'], 'Another Company');
      expect(json['website'], 'https://anothercompany.com');
      expect(json['headquarters'], 'San Francisco, CA');
      expect(json['employeeCount'], 1000);
      expect(json['description'], 'Another test company');
      expect(json['organizationId'], '12345678-1234-1234-1234-123456789012');
    });

    test('should copy Company with new values', () {
      // Arrange
      const company = Company(
        id: 123,
        companyName: 'Original Company',
        website: 'https://original.com',
        headquarters: 'Original City',
        employeeCount: 100,
        description: 'Original description',
        organizationId: 'original-id',
      );

      // Act
      final copiedCompany = company.copyWith(
        companyName: 'Updated Company',
        employeeCount: 200,
      );

      // Assert
      expect(copiedCompany.id, 123); // unchanged
      expect(copiedCompany.companyName, 'Updated Company'); // changed
      expect(copiedCompany.website, 'https://original.com'); // unchanged
      expect(copiedCompany.headquarters, 'Original City'); // unchanged
      expect(copiedCompany.employeeCount, 200); // changed
      expect(copiedCompany.description, 'Original description'); // unchanged
      expect(copiedCompany.organizationId, 'original-id'); // unchanged
    });

    test('should test Company equality correctly', () {
      // Arrange
      const company1 = Company(
        id: 123,
        companyName: 'Test Company',
        website: 'https://test.com',
        headquarters: 'Test City',
        employeeCount: 100,
        description: 'Test description',
        organizationId: 'test-id',
      );

      const company2 = Company(
        id: 123,
        companyName: 'Test Company',
        website: 'https://test.com',
        headquarters: 'Test City',
        employeeCount: 100,
        description: 'Test description',
        organizationId: 'test-id',
      );

      const company3 = Company(
        id: 456,
        companyName: 'Test Company',
        website: 'https://test.com',
        headquarters: 'Test City',
        employeeCount: 100,
        description: 'Test description',
        organizationId: 'test-id',
      );

      // Act & Assert
      expect(company1, equals(company2));
      expect(company1, isNot(equals(company3)));
    });

    test('should test Company hashCode correctly', () {
      // Arrange
      const company1 = Company(
        id: 123,
        companyName: 'Test Company',
        website: 'https://test.com',
        headquarters: 'Test City',
        employeeCount: 100,
        description: 'Test description',
        organizationId: 'test-id',
      );

      const company2 = Company(
        id: 123,
        companyName: 'Test Company',
        website: 'https://test.com',
        headquarters: 'Test City',
        employeeCount: 100,
        description: 'Test description',
        organizationId: 'test-id',
      );

      // Act & Assert
      expect(company1.hashCode, equals(company2.hashCode));
    });

    test('should test Company toString correctly', () {
      // Arrange
      const company = Company(
        id: 123,
        companyName: 'Test Company',
        website: 'https://test.com',
        headquarters: 'Test City',
        employeeCount: 100,
        description: 'Test description',
        organizationId: 'test-id',
      );

      // Act
      final string = company.toString();

      // Assert
      expect(string, contains('id: 123'));
      expect(string, contains('companyName: Test Company'));
      expect(string, contains('website: https://test.com'));
      expect(string, contains('headquarters: Test City'));
      expect(string, contains('employeeCount: 100'));
      expect(string, contains('description: Test description'));
      expect(string, contains('organizationId: test-id'));
    });
  });
}
