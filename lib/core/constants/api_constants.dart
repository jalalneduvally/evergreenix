class ApiConstants {
  static const String baseUrl = 'http://demo.marinecareerlink.com/api';
  static const String authKey = 'test';

  // Auth Endpoints
  static const String signUpEndpoint = '/v1/account/signup';
  static const String signInEndpoint = '/v1/account/signin';
  static const String logoutEndpoint = '/v1/account/logout';
  static const String userProfileEndpoint = '/v1/account/profile';
  static const String changePasswordEndpoint = '/v1/account/change-password';

  // Company Endpoints
  static const String companyOrganizationEndpoint = '/v1/company/organization';

  // Jobs Endpoints
  static const String jobApplicationsEndpoint = '/v1/job-applications';

  // Organization Endpoints
  static const String organizationEndpoint = '/v1/Organization';

  // Headers
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'AuthKey': authKey,
  };

  // Timeouts
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
}
