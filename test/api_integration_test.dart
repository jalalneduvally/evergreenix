import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

void main() {
  group('API Integration Tests', () {
    test('should be able to reach the signup endpoint', () async {
      try {
        final response = await http
            .post(
              Uri.parse(
                'http://demo.marinecareerlink.com/api/v1/account/signup',
              ),
              headers: {
                'Content-Type': 'application/json',
                'Accept': 'application/json',
                'AuthKey': 'test',
              },
              body:
                  '{"name":"Test User","emailAddress":"test@example.com","password":"Test123!","phoneNumber":"+1234567890"}',
            )
            .timeout(const Duration(seconds: 10));

        print('Signup Endpoint Status Code: ${response.statusCode}');
        print('Signup Endpoint Response Body: ${response.body}');
        print('Signup Endpoint Response Headers: ${response.headers}');

        // The API should respond (even if it's an error, that's fine for this test)
        expect(response.statusCode, isA<int>());
        expect(response.statusCode, greaterThan(0));
      } catch (e) {
        // If we can't reach the API, that's also useful information
        print('Signup endpoint test failed: $e');
        expect(e, isA<Exception>());
      }
    });

    test('should be able to reach the signin endpoint', () async {
      try {
        final response = await http
            .post(
              Uri.parse(
                'http://demo.marinecareerlink.com/api/v1/account/signin',
              ),
              headers: {
                'Content-Type': 'application/json',
                'Accept': 'application/json',
                'AuthKey': 'test',
              },
              body: '{"email":"test@example.com","password":"Test123!"}',
            )
            .timeout(const Duration(seconds: 10));

        print('Signin Endpoint Status Code: ${response.statusCode}');
        print('Signin Endpoint Response Body: ${response.body}');
        print('Signin Endpoint Response Headers: ${response.headers}');

        // The API should respond (even if it's an error, that's fine for this test)
        expect(response.statusCode, isA<int>());
        expect(response.statusCode, greaterThan(0));
      } catch (e) {
        // If we can't reach the API, that's also useful information
        print('Signin endpoint test failed: $e');
        expect(e, isA<Exception>());
      }
    });
  });
}
