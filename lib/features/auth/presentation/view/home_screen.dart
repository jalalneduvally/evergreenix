import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/custom_loading.dart';
import '../../../../core/widgets/custom_material_button.dart';
import '../../../company/presentation/view/company_screen.dart';
import '../../../jobs/presentation/view/job_applications_screen.dart';
import '../../../organization/presentation/view/organization_screen.dart';
import '../../../organization/presentation/view/organizations_list_screen.dart';
import '../provider/auth_provider.dart';
import 'change_password_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _navigateToChangePassword(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const ChangePasswordScreen()),
    );
  }

  void _navigateToJobApplications(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const JobApplicationsScreen()),
    );
  }

  void _navigateToOrganization(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const OrganizationScreen()));
  }

  void _navigateToOrganizationsList(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const OrganizationsListScreen()),
    );
  }

  void _navigateToCompany(BuildContext context, String organizationId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CompanyScreen(organizationId: organizationId),
      ),
    );
  }

  void _showOrganizationIdDialog(BuildContext context) {
    final controller = TextEditingController(
      text: '3fa85f64-5717-4562-b3fc-2c963f66afa6',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Enter Organization ID'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Enter organization ID (UUID format)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              if (controller.text.isNotEmpty) {
                _navigateToCompany(context, controller.text.trim());
              }
            },
            child: const Text('View Company'),
          ),
        ],
      ),
    );
  }

  Future<void> _handleLogout(BuildContext context) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    await authProvider.logout();

    if (context.mounted) {
      Fluttertoast.showToast(
        msg: 'Logged out successfully',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _handleLogout(context),
          ),
        ],
      ),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          if (authProvider.isLoading) {
            return const CustomLoading(message: 'Loading...');
          }

          final user = authProvider.currentUser;

          if (user == null) {
            return const Center(child: Text('No user data available'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Gap(40),

                // Welcome Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 80,
                          color: Colors.green,
                        ),
                        const Gap(16),
                        Text(
                          'Welcome!',
                          style: Theme.of(context).textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                        const Gap(8),
                        Text(
                          'You have successfully signed in to your account.',
                          style: Theme.of(context).textTheme.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),

                const Gap(32),

                // User Info Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Account Information',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const Gap(16),
                        _buildInfoRow('Name', user.name),
                        const Gap(12),
                        _buildInfoRow('Email', user.email),
                        const Gap(12),
                        _buildInfoRow('Client ID', user.clientId),
                        const Gap(12),
                        if (user.accountTypes.isNotEmpty) ...[
                          Text(
                            'Account Types',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const Gap(8),
                          ...user.accountTypes.map(
                            (accountType) => Padding(
                              padding: const EdgeInsets.only(
                                left: 16,
                                bottom: 4,
                              ),
                              child: Text(
                                '• ${accountType.accountTypeName}',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ),
                          const Gap(12),
                        ],
                      ],
                    ),
                  ),
                ),

                const Gap(32),

                // Action Buttons
                Column(
                  children: [
                    // First Row - Company and Change Password
                    Row(
                      children: [
                        Expanded(
                          child: CustomMaterialButton(
                            text: 'View Company',
                            onPressed: () => _showOrganizationIdDialog(context),
                            backgroundColor: Colors.green,
                            icon: const Icon(
                              Icons.business,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const Gap(16),
                        Expanded(
                          child: CustomMaterialButton(
                            text: 'Change Password',
                            onPressed: () => _navigateToChangePassword(context),
                            backgroundColor: Colors.blue,
                            icon: const Icon(Icons.lock, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    const Gap(16),
                    // Second Row - Job Applications and Organization
                    Row(
                      children: [
                        Expanded(
                          child: CustomMaterialButton(
                            text: 'Job Applications',
                            onPressed: () =>
                                _navigateToJobApplications(context),
                            backgroundColor: Colors.purple,
                            icon: const Icon(Icons.work, color: Colors.white),
                          ),
                        ),
                        const Gap(16),
                        Expanded(
                          child: CustomMaterialButton(
                            text: 'Organization',
                            onPressed: () => _navigateToOrganization(context),
                            backgroundColor: Colors.orange,
                            icon: const Icon(
                              Icons.business_center,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Gap(16),
                    // Third Row - Organizations List and Logout
                    Row(
                      children: [
                        Expanded(
                          child: CustomMaterialButton(
                            text: 'Organizations List',
                            onPressed: () =>
                                _navigateToOrganizationsList(context),
                            backgroundColor: Colors.teal,
                            icon: const Icon(Icons.list, color: Colors.white),
                          ),
                        ),
                        const Gap(16),
                        Expanded(
                          child: CustomMaterialButton(
                            text: 'Logout',
                            onPressed: () => _handleLogout(context),
                            backgroundColor: Colors.red,
                            icon: const Icon(Icons.logout, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            '$label:',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
