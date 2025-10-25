import '../../../core/utils/storage_service.dart';
import '../data/organization_model.dart';
import '../data/organization_request.dart';
import 'organization_api_service.dart';

class OrganizationRepository {
  final OrganizationApiService _apiService;
  final StorageService _storageService;

  OrganizationRepository({
    OrganizationApiService? apiService,
    StorageService? storageService,
  }) : _apiService = apiService ?? OrganizationApiService(),
       _storageService = storageService ?? StorageService();

  Future<Organization> createOrganization(OrganizationRequest request) async {
    try {
      final organization = await _apiService.createOrganization(request);

      // Cache the organization data
      await _storageService.saveOrganization(organization.toJson());

      return organization;
    } catch (e) {
      rethrow;
    }
  }

  Future<Organization> updateOrganization(
    String id,
    OrganizationRequest request,
  ) async {
    try {
      final organization = await _apiService.updateOrganization(id, request);

      // Cache the updated organization data
      await _storageService.saveOrganization(organization.toJson());

      return organization;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Organization>> getOrganizations({
    int skip = 0,
    int take = 1000,
  }) async {
    try {
      final organizations = await _apiService.getOrganizations(
        skip: skip,
        take: take,
      );

      // Cache the organizations data
      final organizationsJson = organizations.map((e) => e.toJson()).toList();
      await _storageService.saveOrganizations(organizationsJson);

      return organizations;
    } catch (e) {
      // Try to get cached data if API fails
      final cachedData = await _storageService.getOrganizations();
      if (cachedData != null) {
        return cachedData.map((e) => Organization.fromJson(e)).toList();
      }
      rethrow;
    }
  }

  Future<Organization?> getCachedOrganization() async {
    final organizationData = await _storageService.getOrganization();
    if (organizationData != null) {
      return Organization.fromJson(organizationData);
    }
    return null;
  }

  Future<List<Organization>?> getCachedOrganizations() async {
    final organizationsData = await _storageService.getOrganizations();
    if (organizationsData != null) {
      return organizationsData.map((e) => Organization.fromJson(e)).toList();
    }
    return null;
  }

  Future<void> clearOrganizationData() async {
    await _storageService.clearOrganizationData();
  }
}
