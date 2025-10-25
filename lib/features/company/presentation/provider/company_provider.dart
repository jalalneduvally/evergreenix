import 'dart:developer';

import 'package:flutter/foundation.dart';

import '../../data/company_model.dart';
import '../../repo/company_repository.dart';

class CompanyProvider extends ChangeNotifier {
  final CompanyRepository _companyRepository;

  CompanyProvider({CompanyRepository? companyRepository})
    : _companyRepository = companyRepository ?? CompanyRepository();

  Company? _currentCompany;
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  Company? get currentCompany => _currentCompany;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasCompany => _currentCompany != null;

  // Load company by organization ID
  Future<bool> loadCompany({
    required String organizationId,
    int skip = 0,
    int take = 1000,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final company = await _companyRepository.getCompanyOrganization(
        organizationId: organizationId,
        skip: skip,
        take: take,
      );

      _currentCompany = company;
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to load company: ${e.toString()}');
      log('Failed to load company: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Load cached company data
  Future<bool> loadCachedCompany() async {
    _setLoading(true);
    _clearError();

    try {
      final company = await _companyRepository.getCachedCompany();
      if (company != null) {
        _currentCompany = company;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _setError('Failed to load cached company: ${e.toString()}');
      log('Failed to load cached company: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Clear company data
  Future<void> clearCompany() async {
    _setLoading(true);
    _clearError();

    try {
      await _companyRepository.clearCompanyData();
      _currentCompany = null;
      notifyListeners();
    } catch (e) {
      _setError('Failed to clear company data: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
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
