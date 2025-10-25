import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/custom_loading.dart';
import '../provider/auth_provider.dart';
import 'home_screen.dart';
import 'sign_in_screen.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  @override
  void initState() {
    super.initState();
    // Initialize auth state when the widget is first created
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthProvider>(context, listen: false).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        // Show loading while checking auth state
        if (authProvider.isLoading && authProvider.currentUser == null) {
          return const Scaffold(
            body: CustomLoading(message: 'Initializing...'),
          );
        }

        // Show home screen if user is logged in
        if (authProvider.isLoggedIn) {
          return const HomeScreen();
        }

        // Show sign in screen if user is not logged in
        return const SignInScreen();
      },
    );
  }
}
