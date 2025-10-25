import '../../../core/network/api_client.dart';
import '../data/job_application_model.dart';

class JobsApiService {
  final ApiClient _apiClient;

  JobsApiService({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  Future<List<JobApplication>> getJobApplications({
    int skip = 0,
    int take = 1000,
  }) async {
    try {
      // Build the endpoint with query parameters
      final endpoint = '/v1/job-applications?skip=$skip&take=$take';

      final response = await _apiClient.get(endpoint: endpoint);

      // Handle different response formats
      if (response.containsKey('data') && response['data'] is List) {
        final dataList = response['data'] as List;
        return dataList
            .map((e) => JobApplication.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Unexpected response format from API');
      }
    } on ApiException catch (e) {
      if (e.statusCode == 404) {
        throw Exception('Job applications not found');
      }
      throw Exception('Failed to fetch job applications: ${e.message}');
    } catch (e) {
      throw Exception('An unexpected error occurred: ${e.toString()}');
    }
  }
}
