import '../../../core/network/api_client.dart';
import '../data/organization_model.dart';
import '../data/organization_request.dart';

class OrganizationApiService {
  final ApiClient _apiClient;

  OrganizationApiService({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  Future<Organization> createOrganization(OrganizationRequest request) async {
    try {
      final response = await _apiClient.post(
        endpoint: '/v1/Organization',
        body: request.toJson(),
      );

      return Organization.fromJson(response);
    } on ApiException catch (e) {
      if (e.statusCode == 400) {
        throw Exception('Invalid organization data: ${e.message}');
      }
      throw Exception('Failed to create organization: ${e.message}');
    } catch (e) {
      throw Exception('An unexpected error occurred: ${e.toString()}');
    }
  }

  Future<Organization> updateOrganization(
    String id,
    OrganizationRequest request,
  ) async {
    try {
      final response = await _apiClient.patch(
        endpoint: '/v1/Organization/$id',
        body: request.toJson(),
      );

      return Organization.fromJson(response);
    } on ApiException catch (e) {
      if (e.statusCode == 400) {
        throw Exception('Invalid organization data: ${e.message}');
      } else if (e.statusCode == 404) {
        throw Exception('Organization not found');
      }
      throw Exception('Failed to update organization: ${e.message}');
    } catch (e) {
      throw Exception('An unexpected error occurred: ${e.toString()}');
    }
  }

  Future<List<Organization>> getOrganizations({
    int skip = 0,
    int take = 1000,
  }) async {
    try {
      final endpoint = '/v1/Organization?skip=$skip&take=$take';
      final response = await _apiClient.get(endpoint: endpoint);

      // Handle different response formats
      if (response.containsKey('data') && response['data'] is List) {
        final dataList = response['data'] as List;
        return dataList
            .map((e) => Organization.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Unexpected response format from API');
      }
    } on ApiException catch (e) {
      if (e.statusCode == 404) {
        throw Exception('No organizations found');
      }
      throw Exception('Failed to fetch organizations: ${e.message}');
    } catch (e) {
      throw Exception('An unexpected error occurred: ${e.toString()}');
    }
  }
}
