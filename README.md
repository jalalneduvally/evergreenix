# Evergreenix Test - Flutter Authentication App

A Flutter application demonstrating MVVM architecture with authentication features including sign up, sign in, and user management.

## 📱 Features

- **User Authentication**
  - Sign up with email, name, and password
  - Sign in with email and password
  - Secure password validation
  - User session management
  - Logout functionality

- **UI/UX**
  - Clean, modern Material Design 3 interface
  - Responsive design for different screen sizes
  - Custom loading indicators
  - Form validation with real-time feedback
  - Toast notifications for user feedback

- **Architecture**
  - MVVM (Model-View-ViewModel) pattern
  - Clean separation of concerns
  - Repository pattern for data management
  - Provider for state management

## 🏗️ Architecture

### MVVM Pattern Implementation

```
lib/
├── features/
│   └── auth/
│       ├── data/                    # Models
│       │   ├── user_model.dart
│       │   ├── auth_request.dart
│       │   └── auth_response.dart
│       ├── presentation/            # Views & ViewModels
│       │   ├── provider/
│       │   │   └── auth_provider.dart
│       │   └── view/
│       │       ├── sign_in_screen.dart
│       │       ├── sign_up_screen.dart
│       │       ├── home_screen.dart
│       │       └── auth_wrapper.dart
│       └── repo/                    # Repository Layer
│           ├── auth_api_service.dart
│           └── auth_repository.dart
├── core/
│   ├── constants/
│   │   ├── api_constants.dart
│   │   └── app_constants.dart
│   ├── network/
│   │   └── api_client.dart
│   ├── theme/
│   │   └── app_theme.dart
│   ├── utils/
│   │   ├── storage_service.dart
│   │   └── validators.dart
│   └── widgets/
│       ├── custom_loading.dart
│       ├── custom_material_button.dart
│       └── custom_text_field.dart
└── main.dart
```

### Key Components

1. **Models** (`data/`): Data structures and serialization
2. **Views** (`presentation/view/`): UI screens and widgets
3. **ViewModels** (`presentation/provider/`): Business logic and state management
4. **Repository** (`repo/`): Data access layer and API integration
5. **Core** (`core/`): Shared utilities, constants, and widgets

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.9.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd evergreenix_test
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

### Running Tests

```bash
# Run all tests
flutter test

# Run specific test files
flutter test test/features/auth/data/user_model_test.dart
flutter test test/core/utils/validators_test.dart
```

## 📦 Dependencies

### Main Dependencies
- **provider**: ^6.1.2 - State management
- **http**: ^1.2.2 - HTTP client for API calls
- **email_validator**: ^2.1.17 - Email validation
- **shared_preferences**: ^2.3.2 - Local storage
- **gap**: ^3.0.1 - Spacing utility
- **flutter_spinkit**: ^5.2.1 - Loading animations
- **fluttertoast**: ^8.2.8 - Toast notifications

### Dev Dependencies
- **flutter_test**: Testing framework
- **mockito**: ^5.4.4 - Mocking for unit tests
- **build_runner**: ^2.4.13 - Code generation

## 🔧 Configuration

### API Configuration

The app is configured to work with the provided API:
- **Base URL**: `http://demo.marinecareerlink.com/api`
- **Auth Key**: `test`
- **Endpoints**:
  - POST `/auth/register` - User registration
  - POST `/auth/login` - User authentication
  - POST `/auth/logout` - User logout
  - GET `/auth/user` - Get user profile

### Environment Setup

No additional environment configuration is required. The app uses the provided API endpoints with the specified authentication key.

## 🧪 Testing

### Test Coverage

The project includes comprehensive unit tests covering:

1. **Data Models** (`test/features/auth/data/`)
   - User model serialization/deserialization
   - Auth request/response handling

2. **Validation Logic** (`test/core/utils/`)
   - Email validation
   - Password strength validation
   - Name validation
   - Password confirmation validation

3. **API Service** (`test/features/auth/repo/`)
   - Sign up functionality
   - Sign in functionality
   - Logout functionality
   - User profile retrieval

4. **ViewModels** (`test/features/auth/presentation/provider/`)
   - Authentication state management
   - Error handling
   - Loading states

### Running Tests

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run specific test groups
flutter test test/features/auth/
flutter test test/core/utils/
```

## 🎨 UI/UX Features

### Design Principles
- **Material Design 3**: Modern, clean interface
- **Responsive Design**: Works on different screen sizes
- **Accessibility**: Proper contrast ratios and touch targets
- **User Feedback**: Clear validation messages and loading states

### Custom Components
- **CustomLoading**: Consistent loading indicators throughout the app
- **CustomMaterialButton**: Reusable button component with loading states
- **CustomTextField**: Form input with validation and error display

## 🔒 Security Features

- **Input Validation**: Comprehensive client-side validation
- **Secure Storage**: Token and user data stored securely using SharedPreferences
- **Password Requirements**: Strong password policy enforcement
- **Error Handling**: Secure error messages without sensitive information exposure

## 📱 Screenshots

### Sign In Screen
- Clean login form with email and password fields
- Real-time validation feedback
- Loading states during authentication

### Sign Up Screen
- Registration form with name, email, password, and confirmation
- Password strength validation
- Form validation with helpful error messages

### Home Screen
- Welcome message and user information display
- Account details card
- Logout functionality

## 🚀 Deployment

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🐛 Known Issues

- Mock files need to be generated for complete test coverage
- API endpoints may require network connectivity for full functionality

## 🔮 Future Enhancements

- [ ] Biometric authentication
- [ ] Social login integration
- [ ] Password reset functionality
- [ ] User profile editing
- [ ] Dark mode support
- [ ] Internationalization (i18n)
- [ ] Push notifications
- [ ] Offline support

## 📞 Support

For support, email support@example.com or create an issue in the repository.

---

**Note**: This application was built as a technical assessment demonstrating Flutter development skills, MVVM architecture implementation, API integration, and testing practices.