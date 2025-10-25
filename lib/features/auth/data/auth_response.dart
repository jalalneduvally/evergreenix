import 'user_model.dart';

class AuthResponse {
  final bool success;
  final String message;
  final String? authToken;
  final String? refreshToken;
  final User? user;
  final Map<String, dynamic>? errors;

  const AuthResponse({
    required this.success,
    required this.message,
    this.authToken,
    this.refreshToken,
    this.user,
    this.errors,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      success: json['success'] ?? false,
      message: json['message']?.toString() ?? '',
      authToken: json['authToken']?.toString(),
      refreshToken: json['refreshToken']?.toString(),
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      errors: json['errors'] != null
          ? Map<String, dynamic>.from(json['errors'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'authToken': authToken,
      'refreshToken': refreshToken,
      'user': user?.toJson(),
      'errors': errors,
    };
  }

  @override
  String toString() {
    return 'AuthResponse(success: $success, message: $message, authToken: ${authToken != null ? '***' : 'null'}, refreshToken: ${refreshToken != null ? '***' : 'null'}, user: $user)';
  }
}

class ApiError {
  final String message;
  final int? statusCode;
  final Map<String, dynamic>? errors;

  const ApiError({required this.message, this.statusCode, this.errors});

  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(
      message: json['message']?.toString() ?? 'An error occurred',
      statusCode: json['status_code'] ?? json['statusCode'],
      errors: json['errors'] != null
          ? Map<String, dynamic>.from(json['errors'])
          : null,
    );
  }

  @override
  String toString() {
    return 'ApiError(message: $message, statusCode: $statusCode, errors: $errors)';
  }
}
