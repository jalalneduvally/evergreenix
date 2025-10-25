import '../../../core/network/api_client.dart';
import '../data/company_model.dart';

class CompanyApiService {
  final ApiClient _apiClient;

  CompanyApiService({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  Future<Company> getCompanyOrganization({
    required String organizationId,
    int skip = 0,
    int take = 1000,
  }) async {
    try {
      // Build the endpoint with query parameters
      final endpoint =
          '/v1/company/organization/$organizationId?skip=$skip&take=$take';

      final response = await _apiClient.get(endpoint: endpoint);

      // Handle different response formats
      if (response.containsKey('data') && response['data'] is List) {
        final dataList = response['data'] as List;
        if (dataList.isEmpty) {
          throw Exception('No company data found for this organization ID');
        }
        // If it's a list, take the first company
        return Company.fromJson(dataList.first as Map<String, dynamic>);
      } else {
        // If it's a direct company object, use it
        return Company.fromJson(response);
      }
    } on ApiException catch (e) {
      if (e.statusCode == 404) {
        throw Exception('Company not found for the given organization ID');
      }
      throw Exception('Failed to fetch company: ${e.message}');
    } catch (e) {
      throw Exception('An unexpected error occurred: ${e.toString()}');
    }
  }
}
