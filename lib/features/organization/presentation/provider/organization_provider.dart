import 'package:flutter/foundation.dart';

import '../../data/organization_model.dart';
import '../../data/organization_request.dart';
import '../../repo/organization_repository.dart';

class OrganizationProvider extends ChangeNotifier {
  final OrganizationRepository _organizationRepository;

  OrganizationProvider({OrganizationRepository? organizationRepository})
    : _organizationRepository =
          organizationRepository ?? OrganizationRepository();

  Organization? _currentOrganization;
  List<Organization> _organizations = [];
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  Organization? get currentOrganization => _currentOrganization;
  List<Organization> get organizations => _organizations;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasOrganization => _currentOrganization != null;
  bool get hasOrganizations => _organizations.isNotEmpty;

  // Create organization
  Future<bool> createOrganization({
    required String id,
    required String name,
    required String address,
    required String zipCode,
    required String pointOfContact,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final organization = await _organizationRepository.createOrganization(
        OrganizationRequest(
          id: id,
          name: name,
          address: address,
          zipCode: zipCode,
          pointOfContact: pointOfContact,
        ),
      );

      _currentOrganization = organization;
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to create organization: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Update organization
  Future<bool> updateOrganization({
    required String id,
    required String name,
    required String address,
    required String zipCode,
    required String pointOfContact,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final organization = await _organizationRepository.updateOrganization(
        id,
        OrganizationRequest(
          id: id,
          name: name,
          address: address,
          zipCode: zipCode,
          pointOfContact: pointOfContact,
        ),
      );

      _currentOrganization = organization;
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to update organization: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Load cached organization data
  Future<bool> loadCachedOrganization() async {
    _setLoading(true);
    _clearError();

    try {
      final organization = await _organizationRepository
          .getCachedOrganization();
      if (organization != null) {
        _currentOrganization = organization;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _setError('Failed to load cached organization: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Get organizations
  Future<bool> loadOrganizations({int skip = 0, int take = 1000}) async {
    _setLoading(true);
    _clearError();

    try {
      final organizations = await _organizationRepository.getOrganizations(
        skip: skip,
        take: take,
      );

      _organizations = organizations;
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to load organizations: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Load cached organizations data
  Future<bool> loadCachedOrganizations() async {
    _setLoading(true);
    _clearError();

    try {
      final organizations = await _organizationRepository
          .getCachedOrganizations();
      if (organizations != null) {
        _organizations = organizations;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _setError('Failed to load cached organizations: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Clear organization data
  Future<void> clearOrganization() async {
    _setLoading(true);
    _clearError();

    try {
      await _organizationRepository.clearOrganizationData();
      _currentOrganization = null;
      notifyListeners();
    } catch (e) {
      _setError('Failed to clear organization data: ${e.toString()}');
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
