import '../../../core/utils/storage_service.dart';
import '../data/auth_request.dart';
import '../data/auth_response.dart';
import '../data/change_password_request.dart';
import '../data/user_model.dart';
import 'auth_api_service.dart';

class AuthRepository {
  final AuthApiService _apiService;
  final StorageService _storageService;

  AuthRepository({AuthApiService? apiService, StorageService? storageService})
    : _apiService = apiService ?? AuthApiService(),
      _storageService = storageService ?? StorageService();

  Future<AuthResponse> signUp(SignUpRequest request) async {
    final response = await _apiService.signUp(request);

    if (response.success && response.authToken != null) {
      await _storageService.saveToken(response.authToken!);
      // Create a basic user object since the API doesn't return user data
      final userData = {
        'clientId': 'temp_id',
        'name': request.name,
        'email': request.emailAddress,
        'accountTypesDomainModels': [],
      };
      await _storageService.saveUser(userData);
    }

    return response;
  }

  Future<AuthResponse> signIn(SignInRequest request) async {
    final response = await _apiService.signIn(request);

    if (response.success && response.authToken != null) {
      await _storageService.saveToken(response.authToken!);
      // Create a basic user object since the API doesn't return user data
      final userData = {
        'clientId': 'temp_id',
        'name': 'User',
        'email': request.email,
        'accountTypesDomainModels': [],
      };
      await _storageService.saveUser(userData);
    }

    return response;
  }

  Future<AuthResponse> logout() async {
    final token = await _storageService.getToken();

    if (token != null) {
      final response = await _apiService.logout(token);
      await _storageService.clearAuthData();
      return response;
    }

    // If no token, just clear local data
    await _storageService.clearAuthData();
    return const AuthResponse(
      success: true,
      message: 'Logged out successfully',
    );
  }

  Future<User?> getCurrentUser() async {
    final userData = await _storageService.getUser();
    if (userData != null) {
      return User.fromJson(userData);
    }
    return null;
  }

  Future<Map<String, dynamic>?> getUserData() async {
    return await _storageService.getUser();
  }

  Future<String?> getCurrentToken() async {
    return await _storageService.getToken();
  }

  Future<bool> isLoggedIn() async {
    final token = await _storageService.getToken();
    return token != null && token.isNotEmpty;
  }

  Future<void> clearAuthData() async {
    await _storageService.clearAuthData();
  }

  Future<AuthResponse> changePassword({
    required int userId,
    required String currentPassword,
    required String newPassword,
  }) async {
    final response = await _apiService.changePassword(
      ChangePasswordRequest(
        id: userId,
        currentPassword: currentPassword,
        newPassword: newPassword,
      ),
    );

    return response;
  }
}
