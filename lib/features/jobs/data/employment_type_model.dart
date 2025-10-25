class EmploymentType {
  final String typeName;
  final String description;

  const EmploymentType({
    required this.typeName,
    required this.description,
  });

  factory EmploymentType.fromJson(Map<String, dynamic> json) {
    return EmploymentType(
      typeName: json['typeName']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'typeName': typeName,
      'description': description,
    };
  }

  @override
  String toString() {
    return 'EmploymentType(typeName: $typeName, description: $description)';
  }
}
