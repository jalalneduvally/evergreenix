import '../../../core/network/api_client.dart';
import '../data/auth_request.dart';
import '../data/auth_response.dart';
import '../data/change_password_request.dart';

class AuthApiService {
  final ApiClient _apiClient;

  AuthApiService({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  Future<AuthResponse> signUp(SignUpRequest request) async {
    try {
      final response = await _apiClient.post(
        endpoint: '/v1/account/signup',
        body: request.toJson(),
      );

      return AuthResponse.fromJson(response);
    } on ApiException catch (e) {
      // Handle specific API errors more gracefully
      if (e.message.contains('Empty response from server')) {
        return AuthResponse(
          success: false,
          message:
              'Unable to connect to the server. Please check your internet connection and try again.',
          errors: {
            'general': ['Server connection failed'],
          },
        );
      }

      return AuthResponse(
        success: false,
        message: e.message,
        errors: {
          'general': [e.message],
        },
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'An unexpected error occurred: ${e.toString()}',
        errors: {
          'general': ['An unexpected error occurred'],
        },
      );
    }
  }

  Future<AuthResponse> signIn(SignInRequest request) async {
    try {
      final response = await _apiClient.post(
        endpoint: '/v1/account/signin',
        body: request.toJson(),
      );

      return AuthResponse.fromJson(response);
    } on ApiException catch (e) {
      // Handle specific API errors more gracefully
      if (e.message.contains('Empty response from server')) {
        return AuthResponse(
          success: false,
          message:
              'Unable to connect to the server. Please check your internet connection and try again.',
          errors: {
            'general': ['Server connection failed'],
          },
        );
      }

      return AuthResponse(
        success: false,
        message: e.message,
        errors: {
          'general': [e.message],
        },
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'An unexpected error occurred: ${e.toString()}',
        errors: {
          'general': ['An unexpected error occurred'],
        },
      );
    }
  }

  Future<AuthResponse> logout(String token) async {
    try {
      final response = await _apiClient.post(
        endpoint: '/v1/account/logout',
        headers: {'Authorization': 'Bearer $token'},
        body: {},
      );

      return AuthResponse.fromJson(response);
    } on ApiException catch (e) {
      return AuthResponse(
        success: false,
        message: e.message,
        errors: {
          'general': [e.message],
        },
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'An unexpected error occurred: ${e.toString()}',
        errors: {
          'general': ['An unexpected error occurred'],
        },
      );
    }
  }

  Future<AuthResponse> getUserProfile(String token) async {
    try {
      final response = await _apiClient.get(
        endpoint: '/v1/account/profile',
        headers: {'Authorization': 'Bearer $token'},
      );

      return AuthResponse.fromJson(response);
    } on ApiException catch (e) {
      return AuthResponse(
        success: false,
        message: e.message,
        errors: {
          'general': [e.message],
        },
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'An unexpected error occurred: ${e.toString()}',
        errors: {
          'general': ['An unexpected error occurred'],
        },
      );
    }
  }

  Future<AuthResponse> changePassword(ChangePasswordRequest request) async {
    try {
      final response = await _apiClient.post(
        endpoint: '/v1/account/change-password',
        body: request.toJson(),
      );

      return AuthResponse.fromJson(response);
    } on ApiException catch (e) {
      return AuthResponse(
        success: false,
        message: e.message,
        errors: {
          'general': [e.message],
        },
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'An unexpected error occurred: ${e.toString()}',
        errors: {
          'general': ['An unexpected error occurred'],
        },
      );
    }
  }
}
