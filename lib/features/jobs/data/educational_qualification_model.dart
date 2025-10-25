class EducationalQualification {
  final String qualificationName;
  final String description;

  const EducationalQualification({
    required this.qualificationName,
    required this.description,
  });

  factory EducationalQualification.fromJson(Map<String, dynamic> json) {
    return EducationalQualification(
      qualificationName: json['qualificationName']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'qualificationName': qualificationName,
      'description': description,
    };
  }

  @override
  String toString() {
    return 'EducationalQualification(qualificationName: $qualificationName, description: $description)';
  }
}
