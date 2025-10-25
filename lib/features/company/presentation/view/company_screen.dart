import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/custom_loading.dart';
import '../../../../core/widgets/custom_material_button.dart';
import '../provider/company_provider.dart';

class CompanyScreen extends StatefulWidget {
  final String organizationId;

  const CompanyScreen({super.key, required this.organizationId});

  @override
  State<CompanyScreen> createState() => _CompanyScreenState();
}

class _CompanyScreenState extends State<CompanyScreen> {
  @override
  void initState() {
    super.initState();
    // Load company data when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCompany();
    });
  }

  Future<void> _loadCompany() async {
    final companyProvider = Provider.of<CompanyProvider>(
      context,
      listen: false,
    );

    // Try to load cached data first
    final cachedLoaded = await companyProvider.loadCachedCompany();

    // If no cached data, load from API
    if (!cachedLoaded) {
      await companyProvider.loadCompany(organizationId: widget.organizationId);
    }
  }

  Future<void> _refreshCompany() async {
    final companyProvider = Provider.of<CompanyProvider>(
      context,
      listen: false,
    );
    final success = await companyProvider.loadCompany(
      organizationId: widget.organizationId,
    );

    if (success) {
      if (mounted) {
        Fluttertoast.showToast(
          msg: 'Company data refreshed',
          toastLength: Toast.LENGTH_SHORT,
        );
      }
    } else {
      if (mounted) {
        Fluttertoast.showToast(
          msg: companyProvider.errorMessage ?? 'Failed to refresh company data',
          toastLength: Toast.LENGTH_LONG,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Company Information'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshCompany,
          ),
        ],
      ),
      body: Consumer<CompanyProvider>(
        builder: (context, companyProvider, child) {
          if (companyProvider.isLoading &&
              companyProvider.currentCompany == null) {
            return const CustomLoading(
              message: 'Loading company information...',
            );
          }

          if (companyProvider.errorMessage != null &&
              companyProvider.currentCompany == null) {
            return _buildErrorView(companyProvider);
          }

          if (companyProvider.currentCompany == null) {
            return _buildNoDataView();
          }

          return _buildCompanyView(companyProvider.currentCompany!);
        },
      ),
    );
  }

  Widget _buildErrorView(CompanyProvider companyProvider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
            const Gap(16),
            Text(
              'Failed to Load Company',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.red[700],
              ),
            ),
            const Gap(8),
            Text(
              companyProvider.errorMessage?.contains('not found') == true ||
                      companyProvider.errorMessage?.contains(
                            'No company data found',
                          ) ==
                          true
                  ? 'No company found for this organization. The organization ID may not exist in the system.'
                  : companyProvider.errorMessage ?? 'An unknown error occurred',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            const Gap(24),
            CustomMaterialButton(
              text: 'Retry',
              onPressed: _loadCompany,
              backgroundColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoDataView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.business_outlined, size: 64, color: Colors.grey[400]),
            const Gap(16),
            Text(
              'No Company Data',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
              ),
            ),
            const Gap(8),
            Text(
              'No company information found for this organization.',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
              textAlign: TextAlign.center,
            ),
            const Gap(24),
            CustomMaterialButton(
              text: 'Refresh',
              onPressed: _loadCompany,
              backgroundColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompanyView(company) {
    return RefreshIndicator(
      onRefresh: _refreshCompany,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Company Header
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.business,
                          size: 32,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const Gap(12),
                        Expanded(
                          child: Text(
                            company.companyName,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    if (company.description.isNotEmpty) ...[
                      const Gap(16),
                      Text(
                        company.description,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const Gap(24),

            // Company Details
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Company Details',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Gap(16),
                    _buildInfoRow('Organization ID', company.organizationId),
                    const Gap(12),
                    _buildInfoRow('Company ID', company.id.toString()),
                    const Gap(12),
                    if (company.website.isNotEmpty) ...[
                      _buildInfoRow('Website', company.website),
                      const Gap(12),
                    ],
                    if (company.headquarters.isNotEmpty) ...[
                      _buildInfoRow('Headquarters', company.headquarters),
                      const Gap(12),
                    ],
                    _buildInfoRow(
                      'Employee Count',
                      _formatEmployeeCount(company.employeeCount),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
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
    );
  }

  String _formatEmployeeCount(int count) {
    if (count == 0) return 'Not specified';
    if (count < 1000) return count.toString();
    if (count < 1000000) return '${(count / 1000).toStringAsFixed(1)}K';
    return '${(count / 1000000).toStringAsFixed(1)}M';
  }
}
