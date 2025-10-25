import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../constants/api_constants.dart';

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;
  ApiClient._internal() {
    _client = http.Client();
  }

  late final http.Client _client;

  void dispose() {
    _client.close();
  }

  Future<Map<String, dynamic>> post({
    required String endpoint,
    required Map<String, dynamic> body,
    Map<String, String>? headers,
  }) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
      final requestHeaders = {...ApiConstants.defaultHeaders, ...?headers};

      final response = await _client
          .post(uri, headers: requestHeaders, body: jsonEncode(body))
          .timeout(const Duration(milliseconds: ApiConstants.connectTimeout));

      return _handleResponse(response);
    } on SocketException {
      throw const ApiException('No internet connection');
    } on HttpException {
      throw const ApiException('HTTP error occurred');
    } on FormatException {
      throw const ApiException('Invalid response format');
    } catch (e) {
      throw ApiException('Unexpected error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> get({
    required String endpoint,
    Map<String, String>? headers,
  }) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
      final requestHeaders = {...ApiConstants.defaultHeaders, ...?headers};

      final response = await _client
          .get(uri, headers: requestHeaders)
          .timeout(const Duration(milliseconds: ApiConstants.connectTimeout));

      return _handleResponse(response);
    } on SocketException {
      throw const ApiException('No internet connection');
    } on HttpException {
      throw const ApiException('HTTP error occurred');
    } on FormatException {
      throw const ApiException('Invalid response format');
    } catch (e) {
      throw ApiException('Unexpected error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> patch({
    required String endpoint,
    Map<String, String>? headers,
    Map<String, dynamic>? body,
  }) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
      final requestHeaders = {...ApiConstants.defaultHeaders, ...?headers};
      final encodedBody = jsonEncode(body);

      final response = await _client
          .patch(uri, headers: requestHeaders, body: encodedBody)
          .timeout(const Duration(milliseconds: ApiConstants.connectTimeout));

      return _handleResponse(response);
    } on SocketException {
      throw const ApiException('No internet connection');
    } on HttpException {
      throw const ApiException('HTTP error occurred');
    } on FormatException {
      throw const ApiException('Invalid response format');
    } catch (e) {
      throw ApiException('Unexpected error: ${e.toString()}');
    }
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    final statusCode = response.statusCode;
    final responseBody = response.body;

    // Debug information (only in debug mode)
    if (responseBody.isNotEmpty) {
      print('API Response Status: $statusCode');
      print('API Response Body: $responseBody');
    }

    // Handle empty response more gracefully
    if (responseBody.isEmpty) {
      if (statusCode == 200) {
        // Some APIs return 200 with empty body for successful operations
        return {'success': true, 'message': 'Operation completed successfully'};
      } else {
        throw ApiException(
          'Empty response from server (Status: $statusCode)',
          statusCode: statusCode,
        );
      }
    }

    try {
      final jsonResponse = jsonDecode(responseBody);

      if (statusCode >= 200 && statusCode < 300) {
        // Handle both arrays and objects
        if (jsonResponse is List) {
          return {'data': jsonResponse, 'success': true};
        } else if (jsonResponse is Map<String, dynamic>) {
          // Add success flag for consistency
          jsonResponse['success'] = true;
          return jsonResponse;
        } else {
          return {'data': jsonResponse, 'success': true};
        }
      } else {
        final message = jsonResponse is Map<String, dynamic>
            ? (jsonResponse['message']?.toString() ??
                  jsonResponse['error']?.toString() ??
                  'Request failed with status $statusCode')
            : 'Request failed with status $statusCode';
        throw ApiException(message, statusCode: statusCode);
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException(
        'Failed to parse response: ${e.toString()} (Status: $statusCode, Body: $responseBody)',
      );
    }
  }
}

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException(this.message, {this.statusCode});

  @override
  String toString() =>
      'ApiException: $message${statusCode != null ? ' (Status: $statusCode)' : ''}';
}
