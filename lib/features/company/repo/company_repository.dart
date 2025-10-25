import '../../../core/utils/storage_service.dart';
import '../data/company_model.dart';
import 'company_api_service.dart';

class CompanyRepository {
  final CompanyApiService _apiService;
  final StorageService _storageService;

  CompanyRepository({
    CompanyApiService? apiService,
    StorageService? storageService,
  }) : _apiService = apiService ?? CompanyApiService(),
       _storageService = storageService ?? StorageService();

  Future<Company> getCompanyOrganization({
    required String organizationId,
    int skip = 0,
    int take = 1000,
  }) async {
    try {
      final company = await _apiService.getCompanyOrganization(
        organizationId: organizationId,
        skip: skip,
        take: take,
      );

      // Cache the company data
      await _storageService.saveCompany(company.toJson());

      return company;
    } catch (e) {
      // Try to get cached data if API fails
      final cachedData = await _storageService.getCompany();
      if (cachedData != null) {
        return Company.fromJson(cachedData);
      }
      rethrow;
    }
  }

  Future<Company?> getCachedCompany() async {
    final cachedData = await _storageService.getCompany();
    if (cachedData != null) {
      return Company.fromJson(cachedData);
    }
    return null;
  }

  Future<void> clearCompanyData() async {
    await _storageService.clearCompanyData();
  }
}
