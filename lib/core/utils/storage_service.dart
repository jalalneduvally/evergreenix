import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  SharedPreferences? _prefs;

  Future<void> initialize() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  Future<bool> _isInitialized() async {
    if (_prefs == null) {
      await initialize();
    }
    return _prefs != null;
  }

  Future<void> saveToken(String token) async {
    if (await _isInitialized()) {
      await _prefs!.setString(AppConstants.tokenKey, token);
    }
  }

  Future<String?> getToken() async {
    if (await _isInitialized()) {
      return _prefs!.getString(AppConstants.tokenKey);
    }
    return null;
  }

  Future<void> saveUser(Map<String, dynamic> userData) async {
    if (await _isInitialized()) {
      await _prefs!.setString(AppConstants.userKey, jsonEncode(userData));
    }
  }

  Future<Map<String, dynamic>?> getUser() async {
    if (await _isInitialized()) {
      final userString = _prefs!.getString(AppConstants.userKey);
      if (userString != null) {
        try {
          return jsonDecode(userString) as Map<String, dynamic>;
        } catch (e) {
          return null;
        }
      }
    }
    return null;
  }

  Future<void> saveCompany(Map<String, dynamic> companyData) async {
    if (await _isInitialized()) {
      await _prefs!.setString(AppConstants.companyKey, jsonEncode(companyData));
    }
  }

  Future<Map<String, dynamic>?> getCompany() async {
    if (await _isInitialized()) {
      final companyString = _prefs!.getString(AppConstants.companyKey);
      if (companyString != null) {
        try {
          return jsonDecode(companyString) as Map<String, dynamic>;
        } catch (e) {
          return null;
        }
      }
    }
    return null;
  }

  Future<void> clearCompanyData() async {
    if (await _isInitialized()) {
      await _prefs!.remove(AppConstants.companyKey);
    }
  }

  Future<void> saveJobApplications(
    List<Map<String, dynamic>> applicationsData,
  ) async {
    if (await _isInitialized()) {
      await _prefs!.setString(
        AppConstants.jobApplicationsKey,
        jsonEncode(applicationsData),
      );
    }
  }

  Future<List<Map<String, dynamic>>?> getJobApplications() async {
    if (await _isInitialized()) {
      final applicationsString = _prefs!.getString(
        AppConstants.jobApplicationsKey,
      );
      if (applicationsString != null) {
        try {
          return (jsonDecode(applicationsString) as List<dynamic>)
              .cast<Map<String, dynamic>>();
        } catch (e) {
          return null;
        }
      }
    }
    return null;
  }

  Future<void> clearJobApplicationsData() async {
    if (await _isInitialized()) {
      await _prefs!.remove(AppConstants.jobApplicationsKey);
    }
  }

  Future<void> saveOrganization(Map<String, dynamic> organizationData) async {
    if (await _isInitialized()) {
      await _prefs!.setString(
        AppConstants.organizationKey,
        jsonEncode(organizationData),
      );
    }
  }

  Future<Map<String, dynamic>?> getOrganization() async {
    if (await _isInitialized()) {
      final organizationString = _prefs!.getString(
        AppConstants.organizationKey,
      );
      if (organizationString != null) {
        try {
          return jsonDecode(organizationString) as Map<String, dynamic>;
        } catch (e) {
          return null;
        }
      }
    }
    return null;
  }

  Future<void> clearOrganizationData() async {
    if (await _isInitialized()) {
      await _prefs!.remove(AppConstants.organizationKey);
    }
  }

  Future<void> saveOrganizations(
    List<Map<String, dynamic>> organizationsData,
  ) async {
    if (await _isInitialized()) {
      await _prefs!.setString(
        AppConstants.organizationsKey,
        jsonEncode(organizationsData),
      );
    }
  }

  Future<List<Map<String, dynamic>>?> getOrganizations() async {
    if (await _isInitialized()) {
      final organizationsString = _prefs!.getString(
        AppConstants.organizationsKey,
      );
      if (organizationsString != null) {
        try {
          return (jsonDecode(organizationsString) as List<dynamic>)
              .cast<Map<String, dynamic>>();
        } catch (e) {
          return null;
        }
      }
    }
    return null;
  }

  Future<void> clearOrganizationsData() async {
    if (await _isInitialized()) {
      await _prefs!.remove(AppConstants.organizationsKey);
    }
  }

  Future<void> clearAuthData() async {
    if (await _isInitialized()) {
      await _prefs!.remove(AppConstants.tokenKey);
      await _prefs!.remove(AppConstants.userKey);
    }
  }

  Future<void> clearAll() async {
    if (await _isInitialized()) {
      await _prefs!.clear();
    }
  }
}
