import 'package:flutter/foundation.dart';

import '../../data/job_application_model.dart';
import '../../repo/jobs_repository.dart';

class JobsProvider extends ChangeNotifier {
  final JobsRepository _jobsRepository;

  JobsProvider({JobsRepository? jobsRepository})
    : _jobsRepository = jobsRepository ?? JobsRepository();

  List<JobApplication> _jobApplications = [];
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  List<JobApplication> get jobApplications => _jobApplications;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasApplications => _jobApplications.isNotEmpty;

  // Load job applications
  Future<bool> loadJobApplications({int skip = 0, int take = 1000}) async {
    _setLoading(true);
    _clearError();

    try {
      final applications = await _jobsRepository.getJobApplications(
        skip: skip,
        take: take,
      );

      _jobApplications = applications;
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to load job applications: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Load cached job applications data
  Future<bool> loadCachedJobApplications() async {
    _setLoading(true);
    _clearError();

    try {
      final applications = await _jobsRepository.getCachedJobApplications();
      if (applications != null) {
        _jobApplications = applications;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _setError('Failed to load cached job applications: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Clear job applications data
  Future<void> clearJobApplications() async {
    _setLoading(true);
    _clearError();

    try {
      await _jobsRepository.clearJobApplicationsData();
      _jobApplications = [];
      notifyListeners();
    } catch (e) {
      _setError('Failed to clear job applications data: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  // Get applications by status
  List<JobApplication> getApplicationsByStatus(int status) {
    return _jobApplications.where((app) => app.status == status).toList();
  }

  // Get applications by job title
  List<JobApplication> getApplicationsByJobTitle(String jobTitle) {
    return _jobApplications
        .where(
          (app) =>
              app.job.jobTitle.toLowerCase().contains(jobTitle.toLowerCase()),
        )
        .toList();
  }

  // Get applications by candidate name
  List<JobApplication> getApplicationsByCandidateName(String candidateName) {
    return _jobApplications
        .where(
          (app) => app.candidateProfile.fullName.toLowerCase().contains(
            candidateName.toLowerCase(),
          ),
        )
        .toList();
  }

  // Clear error
  void clearError() {
    _clearError();
  }

  // Private methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
