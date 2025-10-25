import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/custom_loading.dart';
import '../../../../core/widgets/custom_material_button.dart';
import '../../data/organization_model.dart';
import '../provider/organization_provider.dart';
import 'organization_screen.dart';

class OrganizationsListScreen extends StatefulWidget {
  const OrganizationsListScreen({super.key});

  @override
  State<OrganizationsListScreen> createState() =>
      _OrganizationsListScreenState();
}

class _OrganizationsListScreenState extends State<OrganizationsListScreen> {
  @override
  void initState() {
    super.initState();
    // Load organizations when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadOrganizations();
    });
  }

  Future<void> _loadOrganizations() async {
    final organizationProvider = Provider.of<OrganizationProvider>(
      context,
      listen: false,
    );

    // Try to load cached data first
    final cachedLoaded = await organizationProvider.loadCachedOrganizations();

    // If no cached data, load from API
    if (!cachedLoaded) {
      await organizationProvider.loadOrganizations();
    }
  }

  Future<void> _refreshOrganizations() async {
    final organizationProvider = Provider.of<OrganizationProvider>(
      context,
      listen: false,
    );
    final success = await organizationProvider.loadOrganizations();

    if (success) {
      if (mounted) {
        Fluttertoast.showToast(
          msg: 'Organizations refreshed',
          toastLength: Toast.LENGTH_SHORT,
        );
      }
    } else {
      if (mounted) {
        Fluttertoast.showToast(
          msg:
              organizationProvider.errorMessage ??
              'Failed to refresh organizations',
          toastLength: Toast.LENGTH_LONG,
        );
      }
    }
  }

  void _navigateToOrganization(Organization organization) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const OrganizationScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Organizations'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshOrganizations,
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _navigateToOrganization(
              Organization(
                id: '',
                name: '',
                address: '',
                zipCode: '',
                pointOfContact: '',
              ),
            ),
          ),
        ],
      ),
      body: Consumer<OrganizationProvider>(
        builder: (context, organizationProvider, child) {
          if (organizationProvider.isLoading &&
              organizationProvider.organizations.isEmpty) {
            return const CustomLoading(message: 'Loading organizations...');
          }

          if (organizationProvider.errorMessage != null &&
              organizationProvider.organizations.isEmpty) {
            return _buildErrorView(organizationProvider);
          }

          if (organizationProvider.organizations.isEmpty) {
            return _buildNoDataView();
          }

          return _buildOrganizationsView(organizationProvider.organizations);
        },
      ),
    );
  }

  Widget _buildErrorView(OrganizationProvider organizationProvider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
            const Gap(16),
            Text(
              'Failed to Load Organizations',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.red[700],
              ),
            ),
            const Gap(8),
            Text(
              organizationProvider.errorMessage ?? 'An unknown error occurred',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            const Gap(24),
            CustomMaterialButton(
              text: 'Retry',
              onPressed: _loadOrganizations,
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
              'No Organizations Found',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
              ),
            ),
            const Gap(8),
            Text(
              'No organizations found. Create a new organization to get started.',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
              textAlign: TextAlign.center,
            ),
            const Gap(24),
            CustomMaterialButton(
              text: 'Create Organization',
              onPressed: () => _navigateToOrganization(
                Organization(
                  id: '',
                  name: '',
                  address: '',
                  zipCode: '',
                  pointOfContact: '',
                ),
              ),
              backgroundColor: Colors.green,
              icon: const Icon(Icons.add, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrganizationsView(List organizations) {
    return RefreshIndicator(
      onRefresh: _refreshOrganizations,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: organizations.length,
        itemBuilder: (context, index) {
          final organization = organizations[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: Text(
                  organization.name.isNotEmpty
                      ? organization.name[0].toUpperCase()
                      : 'O',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                organization.name,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(4),
                  Text(
                    organization.address,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Gap(2),
                  Text(
                    'Zip: ${organization.zipCode}',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.grey[500]),
                  ),
                  const Gap(2),
                  Text(
                    'Contact: ${organization.pointOfContact}',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.grey[500]),
                  ),
                ],
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey[400],
              ),
              onTap: () => _navigateToOrganization(organization),
            ),
          );
        },
      ),
    );
  }
}
