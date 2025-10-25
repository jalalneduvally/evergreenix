import 'package:evergreenix_test/features/auth/data/auth_request.dart';
import 'package:evergreenix_test/features/auth/data/auth_response.dart';
import 'package:evergreenix_test/features/auth/data/user_model.dart';
import 'package:evergreenix_test/features/auth/presentation/provider/auth_provider.dart';
import 'package:evergreenix_test/features/auth/repo/auth_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'auth_provider_comprehensive_test.mocks.dart';

@GenerateMocks([AuthRepository])
void main() {
  group('AuthProvider Comprehensive Tests', () {
    late AuthProvider authProvider;
    late MockAuthRepository mockAuthRepository;

    setUp(() {
      mockAuthRepository = MockAuthRepository();
      authProvider = AuthProvider(authRepository: mockAuthRepository);
    });

    group('Initialization', () {
      test('should initialize with correct initial state', () {
        expect(authProvider.currentUser, isNull);
        expect(authProvider.isLoading, isFalse);
        expect(authProvider.errorMessage, isNull);
        expect(authProvider.isLoggedIn, isFalse);
      });

      test('should initialize auth state successfully', () async {
        // Arrange
        final user = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );
        when(mockAuthRepository.getCurrentUser()).thenAnswer((_) async => user);

        // Act
        await authProvider.initialize();

        // Assert
        expect(authProvider.currentUser, equals(user));
        expect(authProvider.isLoggedIn, isTrue);
        expect(authProvider.isLoading, isFalse);
        verify(mockAuthRepository.getCurrentUser()).called(1);
      });

      test('should handle initialization error', () async {
        // Arrange
        when(
          mockAuthRepository.getCurrentUser(),
        ).thenThrow(Exception('Storage error'));

        // Act
        await authProvider.initialize();

        // Assert
        expect(authProvider.currentUser, isNull);
        expect(authProvider.isLoggedIn, isFalse);
        expect(
          authProvider.errorMessage,
          contains('Failed to initialize authentication'),
        );
        expect(authProvider.isLoading, isFalse);
      });
    });

    group('Sign Up', () {
      test('should sign up successfully', () async {
        // Arrange
        final user = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );
        final response = AuthResponse(
          success: true,
          message: 'Account created successfully',
          authToken: 'token123',
          user: user,
        );

        when(mockAuthRepository.signUp(any)).thenAnswer((_) async => response);

        // Act
        final result = await authProvider.signUp(
          name: 'John Doe',
          email: 'john@example.com',
          password: 'Password123!',
          phoneNumber: '+1234567890',
        );

        // Assert
        expect(result, isTrue);
        expect(authProvider.currentUser, equals(user));
        expect(authProvider.isLoggedIn, isTrue);
        expect(authProvider.errorMessage, isNull);
        expect(authProvider.isLoading, isFalse);

        verify(mockAuthRepository.signUp(any)).called(1);
      });

      test('should handle sign up failure', () async {
        // Arrange
        final response = AuthResponse(
          success: false,
          message: 'Email already exists',
        );

        when(mockAuthRepository.signUp(any)).thenAnswer((_) async => response);

        // Act
        final result = await authProvider.signUp(
          name: 'John Doe',
          email: 'john@example.com',
          password: 'Password123!',
          phoneNumber: '+1234567890',
        );

        // Assert
        expect(result, isFalse);
        expect(authProvider.currentUser, isNull);
        expect(authProvider.isLoggedIn, isFalse);
        expect(authProvider.errorMessage, 'Email already exists');
        expect(authProvider.isLoading, isFalse);
      });

      test('should handle sign up exception', () async {
        // Arrange
        when(
          mockAuthRepository.signUp(any),
        ).thenThrow(Exception('Network error'));

        // Act
        final result = await authProvider.signUp(
          name: 'John Doe',
          email: 'john@example.com',
          password: 'Password123!',
          phoneNumber: '+1234567890',
        );

        // Assert
        expect(result, isFalse);
        expect(authProvider.currentUser, isNull);
        expect(authProvider.isLoggedIn, isFalse);
        expect(authProvider.errorMessage, contains('Sign up failed'));
        expect(authProvider.isLoading, isFalse);
      });
    });

    group('Sign In', () {
      test('should sign in successfully', () async {
        // Arrange
        final user = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );
        final response = AuthResponse(
          success: true,
          message: 'Login successful',
          authToken: 'token123',
          user: user,
        );

        when(mockAuthRepository.signIn(any)).thenAnswer((_) async => response);

        // Act
        final result = await authProvider.signIn(
          email: 'john@example.com',
          password: 'Password123!',
        );

        // Assert
        expect(result, isTrue);
        expect(authProvider.currentUser, equals(user));
        expect(authProvider.isLoggedIn, isTrue);
        expect(authProvider.errorMessage, isNull);
        expect(authProvider.isLoading, isFalse);

        verify(mockAuthRepository.signIn(any)).called(1);
      });

      test('should handle sign in failure', () async {
        // Arrange
        final response = AuthResponse(
          success: false,
          message: 'Invalid credentials',
        );

        when(mockAuthRepository.signIn(any)).thenAnswer((_) async => response);

        // Act
        final result = await authProvider.signIn(
          email: 'john@example.com',
          password: 'Password123!',
        );

        // Assert
        expect(result, isFalse);
        expect(authProvider.currentUser, isNull);
        expect(authProvider.isLoggedIn, isFalse);
        expect(authProvider.errorMessage, 'Invalid credentials');
        expect(authProvider.isLoading, isFalse);
      });

      test('should handle sign in exception', () async {
        // Arrange
        when(
          mockAuthRepository.signIn(any),
        ).thenThrow(Exception('Network error'));

        // Act
        final result = await authProvider.signIn(
          email: 'john@example.com',
          password: 'Password123!',
        );

        // Assert
        expect(result, isFalse);
        expect(authProvider.currentUser, isNull);
        expect(authProvider.isLoggedIn, isFalse);
        expect(authProvider.errorMessage, contains('Sign in failed'));
        expect(authProvider.isLoading, isFalse);
      });
    });

    group('Logout', () {
      test('should logout successfully', () async {
        // Arrange
        final user = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );
        authProvider = AuthProvider(authRepository: mockAuthRepository);
        // Set user as logged in
        await authProvider.signIn(
          email: 'john@example.com',
          password: 'Password123!',
        );

        final response = AuthResponse(
          success: true,
          message: 'Logged out successfully',
        );

        when(mockAuthRepository.logout()).thenAnswer((_) async => response);

        // Act
        await authProvider.logout();

        // Assert
        expect(authProvider.currentUser, isNull);
        expect(authProvider.isLoggedIn, isFalse);
        expect(authProvider.errorMessage, isNull);
        expect(authProvider.isLoading, isFalse);

        verify(mockAuthRepository.logout()).called(1);
      });

      test('should handle logout exception', () async {
        // Arrange
        when(mockAuthRepository.logout()).thenThrow(Exception('Logout error'));

        // Act
        await authProvider.logout();

        // Assert
        expect(authProvider.currentUser, isNull);
        expect(authProvider.isLoggedIn, isFalse);
        expect(authProvider.errorMessage, contains('Logout failed'));
        expect(authProvider.isLoading, isFalse);
      });
    });

    group('Change Password', () {
      test('should change password successfully', () async {
        // Arrange
        final user = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );
        authProvider = AuthProvider(authRepository: mockAuthRepository);
        // Set user as logged in
        await authProvider.signIn(
          email: 'john@example.com',
          password: 'Password123!',
        );

        final response = AuthResponse(
          success: true,
          message: 'Password changed successfully',
        );

        when(
          mockAuthRepository.changePassword(
            userId: anyNamed('userId'),
            currentPassword: anyNamed('currentPassword'),
            newPassword: anyNamed('newPassword'),
          ),
        ).thenAnswer((_) async => response);

        // Act
        final result = await authProvider.changePassword(
          currentPassword: 'OldPassword123!',
          newPassword: 'NewPassword123!',
        );

        // Assert
        expect(result, isTrue);
        expect(authProvider.errorMessage, isNull);
        expect(authProvider.isLoading, isFalse);

        verify(
          mockAuthRepository.changePassword(
            userId: anyNamed('userId'),
            currentPassword: anyNamed('currentPassword'),
            newPassword: anyNamed('newPassword'),
          ),
        ).called(1);
      });

      test('should handle change password when not logged in', () async {
        // Act
        final result = await authProvider.changePassword(
          currentPassword: 'OldPassword123!',
          newPassword: 'NewPassword123!',
        );

        // Assert
        expect(result, isFalse);
        expect(authProvider.errorMessage, 'User not logged in');
        expect(authProvider.isLoading, isFalse);
      });

      test('should handle change password failure', () async {
        // Arrange
        final user = User(
          clientId: '123',
          name: 'John Doe',
          email: 'john@example.com',
        );
        authProvider = AuthProvider(authRepository: mockAuthRepository);
        // Set user as logged in
        await authProvider.signIn(
          email: 'john@example.com',
          password: 'Password123!',
        );

        final response = AuthResponse(
          success: false,
          message: 'Current password is incorrect',
        );

        when(
          mockAuthRepository.changePassword(
            userId: anyNamed('userId'),
            currentPassword: anyNamed('currentPassword'),
            newPassword: anyNamed('newPassword'),
          ),
        ).thenAnswer((_) async => response);

        // Act
        final result = await authProvider.changePassword(
          currentPassword: 'WrongPassword123!',
          newPassword: 'NewPassword123!',
        );

        // Assert
        expect(result, isFalse);
        expect(authProvider.errorMessage, 'Current password is incorrect');
        expect(authProvider.isLoading, isFalse);
      });
    });

    group('Error Handling', () {
      test('should clear error message', () {
        // Arrange
        authProvider = AuthProvider(authRepository: mockAuthRepository);
        // Set an error
        authProvider.signIn(email: 'test@example.com', password: 'wrong');

        // Act
        authProvider.clearError();

        // Assert
        expect(authProvider.errorMessage, isNull);
      });
    });
  });
}
