import '../../../core/utils/storage_service.dart';
import '../data/job_application_model.dart';
import 'jobs_api_service.dart';

class JobsRepository {
  final JobsApiService _apiService;
  final StorageService _storageService;

  JobsRepository({JobsApiService? apiService, StorageService? storageService})
    : _apiService = apiService ?? JobsApiService(),
      _storageService = storageService ?? StorageService();

  Future<List<JobApplication>> getJobApplications({
    int skip = 0,
    int take = 1000,
  }) async {
    try {
      final applications = await _apiService.getJobApplications(
        skip: skip,
        take: take,
      );

      // Cache the applications data
      final applicationsJson = applications.map((e) => e.toJson()).toList();
      await _storageService.saveJobApplications(applicationsJson);

      return applications;
    } catch (e) {
      // Try to get cached data if API fails
      final cachedData = await _storageService.getJobApplications();
      if (cachedData != null) {
        return cachedData.map((e) => JobApplication.fromJson(e)).toList();
      }
      rethrow;
    }
  }

  Future<List<JobApplication>?> getCachedJobApplications() async {
    final cachedData = await _storageService.getJobApplications();
    if (cachedData != null) {
      return cachedData.map((e) => JobApplication.fromJson(e)).toList();
    }
    return null;
  }

  Future<void> clearJobApplicationsData() async {
    await _storageService.clearJobApplicationsData();
  }
}
