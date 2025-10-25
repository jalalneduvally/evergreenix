import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_loading.dart';
import '../../../../core/widgets/custom_material_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../provider/organization_provider.dart';

class OrganizationScreen extends StatefulWidget {
  const OrganizationScreen({super.key});

  @override
  State<OrganizationScreen> createState() => _OrganizationScreenState();
}

class _OrganizationScreenState extends State<OrganizationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _idController = TextEditingController();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _zipCodeController = TextEditingController();
  final _pointOfContactController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load cached organization data when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCachedOrganization();
    });
  }

  @override
  void dispose() {
    _idController.dispose();
    _nameController.dispose();
    _addressController.dispose();
    _zipCodeController.dispose();
    _pointOfContactController.dispose();
    super.dispose();
  }

  Future<void> _loadCachedOrganization() async {
    final organizationProvider = Provider.of<OrganizationProvider>(
      context,
      listen: false,
    );
    await organizationProvider.loadCachedOrganization();

    // If we have cached data, populate the form
    if (organizationProvider.currentOrganization != null) {
      final org = organizationProvider.currentOrganization!;
      _idController.text = org.id;
      _nameController.text = org.name;
      _addressController.text = org.address;
      _zipCodeController.text = org.zipCode;
      _pointOfContactController.text = org.pointOfContact;
    }
  }

  Future<void> _handleCreateOrUpdateOrganization() async {
    if (!_formKey.currentState!.validate()) return;

    final organizationProvider = Provider.of<OrganizationProvider>(
      context,
      listen: false,
    );

    final isUpdate = organizationProvider.hasOrganization;
    final success = isUpdate
        ? await organizationProvider.updateOrganization(
            id: _idController.text.trim(),
            name: _nameController.text.trim(),
            address: _addressController.text.trim(),
            zipCode: _zipCodeController.text.trim(),
            pointOfContact: _pointOfContactController.text.trim(),
          )
        : await organizationProvider.createOrganization(
            id: _idController.text.trim(),
            name: _nameController.text.trim(),
            address: _addressController.text.trim(),
            zipCode: _zipCodeController.text.trim(),
            pointOfContact: _pointOfContactController.text.trim(),
          );

    if (success) {
      if (mounted) {
        Fluttertoast.showToast(
          msg: isUpdate
              ? 'Organization updated successfully!'
              : 'Organization created successfully!',
          toastLength: Toast.LENGTH_LONG,
        );
      }
    } else {
      if (mounted) {
        Fluttertoast.showToast(
          msg:
              organizationProvider.errorMessage ??
              (isUpdate
                  ? 'Failed to update organization'
                  : 'Failed to create organization'),
          toastLength: Toast.LENGTH_LONG,
        );
      }
    }
  }

  Future<void> _handleClearOrganization() async {
    final organizationProvider = Provider.of<OrganizationProvider>(
      context,
      listen: false,
    );

    await organizationProvider.clearOrganization();

    // Clear form fields
    _idController.clear();
    _nameController.clear();
    _addressController.clear();
    _zipCodeController.clear();
    _pointOfContactController.clear();

    if (mounted) {
      Fluttertoast.showToast(
        msg: 'Organization data cleared',
        toastLength: Toast.LENGTH_SHORT,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Organization Management'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadCachedOrganization,
          ),
        ],
      ),
      body: Consumer<OrganizationProvider>(
        builder: (context, organizationProvider, child) {
          if (organizationProvider.isLoading) {
            return const CustomLoading(message: 'Loading organization data...');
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
                    'Organization Details',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const Gap(8),
                  Text(
                    'Create or manage your organization information',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                  ),
                  const Gap(32),

                  // Organization ID Field
                  CustomTextField(
                    label: 'Organization ID',
                    hint: 'Enter organization ID (UUID format)',
                    controller: _idController,
                    validator: (value) =>
                        Validators.validateRequired(value, 'Organization ID'),
                    prefixIcon: const Icon(Icons.business),
                    enabled: !organizationProvider.hasOrganization,
                  ),
                  const Gap(20),

                  // Organization Name Field
                  CustomTextField(
                    label: 'Organization Name',
                    hint: 'Enter organization name',
                    controller: _nameController,
                    validator: (value) =>
                        Validators.validateRequired(value, 'Organization Name'),
                    prefixIcon: const Icon(Icons.business_outlined),
                  ),
                  const Gap(20),

                  // Address Field
                  CustomTextField(
                    label: 'Address',
                    hint: 'Enter organization address',
                    controller: _addressController,
                    validator: (value) =>
                        Validators.validateRequired(value, 'Address'),
                    prefixIcon: const Icon(Icons.location_on_outlined),
                    maxLines: 3,
                  ),
                  const Gap(20),

                  // Zip Code Field
                  CustomTextField(
                    label: 'Zip Code',
                    hint: 'Enter zip code',
                    controller: _zipCodeController,
                    validator: (value) =>
                        Validators.validateRequired(value, 'Zip Code'),
                    prefixIcon: const Icon(Icons.local_post_office_outlined),
                    keyboardType: TextInputType.number,
                  ),
                  const Gap(20),

                  // Point of Contact Field
                  CustomTextField(
                    label: 'Point of Contact',
                    hint: 'Enter point of contact name',
                    controller: _pointOfContactController,
                    validator: (value) =>
                        Validators.validateRequired(value, 'Point of Contact'),
                    prefixIcon: const Icon(Icons.person_outline),
                  ),
                  const Gap(32),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: CustomMaterialButton(
                          text: organizationProvider.hasOrganization
                              ? 'Update Organization'
                              : 'Create Organization',
                          onPressed: _handleCreateOrUpdateOrganization,
                          isLoading: organizationProvider.isLoading,
                          backgroundColor: Colors.green,
                          icon: Icon(
                            organizationProvider.hasOrganization
                                ? Icons.update
                                : Icons.add,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const Gap(16),
                      if (organizationProvider.hasOrganization)
                        Expanded(
                          child: CustomMaterialButton(
                            text: 'Clear',
                            onPressed: _handleClearOrganization,
                            backgroundColor: Colors.red,
                            icon: const Icon(Icons.clear, color: Colors.white),
                          ),
                        ),
                    ],
                  ),
                  const Gap(24),

                  // Organization Info Card (if exists)
                  if (organizationProvider.hasOrganization) ...[
                    Card(
                      color: Colors.green[50],
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  color: Colors.green[700],
                                  size: 20,
                                ),
                                const Gap(8),
                                Text(
                                  'Organization ${organizationProvider.hasOrganization ? 'Updated' : 'Created'} Successfully',
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green[700],
                                      ),
                                ),
                              ],
                            ),
                            const Gap(12),
                            _buildInfoRow(
                              'ID',
                              organizationProvider.currentOrganization!.id,
                            ),
                            _buildInfoRow(
                              'Name',
                              organizationProvider.currentOrganization!.name,
                            ),
                            _buildInfoRow(
                              'Address',
                              organizationProvider.currentOrganization!.address,
                            ),
                            _buildInfoRow(
                              'Zip Code',
                              organizationProvider.currentOrganization!.zipCode,
                            ),
                            _buildInfoRow(
                              'Point of Contact',
                              organizationProvider
                                  .currentOrganization!
                                  .pointOfContact,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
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
      ),
    );
  }
}
