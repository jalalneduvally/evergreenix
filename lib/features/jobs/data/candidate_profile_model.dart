class CandidateProfile {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNumber;
  final String location;
  final int candidateTypes;
  final int currency;
  final int currentSalary;
  final int expectedSalary;
  final String skills;
  final String bio;
  final bool isActive;
  final bool isDefault;

  const CandidateProfile({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    required this.location,
    required this.candidateTypes,
    required this.currency,
    required this.currentSalary,
    required this.expectedSalary,
    required this.skills,
    required this.bio,
    required this.isActive,
    required this.isDefault,
  });

  factory CandidateProfile.fromJson(Map<String, dynamic> json) {
    return CandidateProfile(
      id: json['id'] ?? 0,
      firstName: json['firstName']?.toString() ?? '',
      lastName: json['lastName']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      phoneNumber: json['phoneNumber']?.toString() ?? '',
      location: json['location']?.toString() ?? '',
      candidateTypes: json['candidateTypes'] ?? 0,
      currency: json['currency'] ?? 0,
      currentSalary: json['currentSalary'] ?? 0,
      expectedSalary: json['expectedSalary'] ?? 0,
      skills: json['skills']?.toString() ?? '',
      bio: json['bio']?.toString() ?? '',
      isActive: json['isActive'] ?? false,
      isDefault: json['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phoneNumber': phoneNumber,
      'location': location,
      'candidateTypes': candidateTypes,
      'currency': currency,
      'currentSalary': currentSalary,
      'expectedSalary': expectedSalary,
      'skills': skills,
      'bio': bio,
      'isActive': isActive,
      'isDefault': isDefault,
    };
  }

  String get fullName => '$firstName $lastName';

  @override
  String toString() {
    return 'CandidateProfile(id: $id, fullName: $fullName, email: $email, location: $location)';
  }
}
