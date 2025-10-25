import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_loading.dart';
import '../../../../core/widgets/custom_material_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../provider/auth_provider.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleChangePassword() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    final success = await authProvider.changePassword(
      currentPassword: _currentPasswordController.text,
      newPassword: _newPasswordController.text,
    );

    if (success) {
      if (mounted) {
        Fluttertoast.showToast(
          msg: 'Password changed successfully!',
          toastLength: Toast.LENGTH_LONG,
        );
        Navigator.of(context).pop();
      }
    } else {
      if (mounted) {
        Fluttertoast.showToast(
          msg: authProvider.errorMessage ?? 'Failed to change password',
          toastLength: Toast.LENGTH_LONG,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Change Password'), centerTitle: true),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          if (authProvider.isLoading) {
            return const CustomLoading(message: 'Changing password...');
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header
                  Text(
                    'Change Your Password',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const Gap(8),
                  Text(
                    'Enter your current password and choose a new one',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                  ),
                  const Gap(32),

                  // Current Password Field
                  CustomTextField(
                    label: 'Current Password',
                    hint: 'Enter your current password',
                    controller: _currentPasswordController,
                    validator: (value) =>
                        Validators.validateRequired(value, 'Current Password'),
                    obscureText: true,
                    prefixIcon: const Icon(Icons.lock_outlined),
                  ),
                  const Gap(20),

                  // New Password Field
                  CustomTextField(
                    label: 'New Password',
                    hint: 'Enter your new password',
                    controller: _newPasswordController,
                    validator: Validators.validatePassword,
                    obscureText: true,
                    prefixIcon: const Icon(Icons.lock_outlined),
                  ),
                  const Gap(20),

                  // Confirm Password Field
                  CustomTextField(
                    label: 'Confirm New Password',
                    hint: 'Confirm your new password',
                    controller: _confirmPasswordController,
                    validator: (value) =>
                        Validators.validatePasswordConfirmation(
                          value,
                          _newPasswordController.text,
                        ),
                    obscureText: true,
                    prefixIcon: const Icon(Icons.lock_outlined),
                  ),
                  const Gap(32),

                  // Change Password Button
                  CustomMaterialButton(
                    text: 'Change Password',
                    onPressed: _handleChangePassword,
                    isLoading: authProvider.isLoading,
                  ),
                  const Gap(24),

                  // Password Requirements
                  Card(
                    color: Colors.blue[50],
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Password Requirements:',
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.blue[800],
                                ),
                          ),
                          const Gap(8),
                          Text(
                            '• At least 8 characters long\n'
                            '• Contains uppercase and lowercase letters\n'
                            '• Contains at least one number\n'
                            '• Contains at least one special character',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: Colors.blue[700]),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
