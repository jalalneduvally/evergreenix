class Company {
  final int id;
  final String companyName;
  final String website;
  final String headquarters;
  final int employeeCount;
  final String description;
  final String organizationId;

  const Company({
    required this.id,
    required this.companyName,
    required this.website,
    required this.headquarters,
    required this.employeeCount,
    required this.description,
    required this.organizationId,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id'] ?? 0,
      companyName: json['companyName']?.toString() ?? '',
      website: json['website']?.toString() ?? '',
      headquarters: json['headquarters']?.toString() ?? '',
      employeeCount: json['employeeCount'] ?? 0,
      description: json['description']?.toString() ?? '',
      organizationId: json['organizationId']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyName': companyName,
      'website': website,
      'headquarters': headquarters,
      'employeeCount': employeeCount,
      'description': description,
      'organizationId': organizationId,
    };
  }

  Company copyWith({
    int? id,
    String? companyName,
    String? website,
    String? headquarters,
    int? employeeCount,
    String? description,
    String? organizationId,
  }) {
    return Company(
      id: id ?? this.id,
      companyName: companyName ?? this.companyName,
      website: website ?? this.website,
      headquarters: headquarters ?? this.headquarters,
      employeeCount: employeeCount ?? this.employeeCount,
      description: description ?? this.description,
      organizationId: organizationId ?? this.organizationId,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Company &&
        other.id == id &&
        other.companyName == companyName &&
        other.website == website &&
        other.headquarters == headquarters &&
        other.employeeCount == employeeCount &&
        other.description == description &&
        other.organizationId == organizationId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        companyName.hashCode ^
        website.hashCode ^
        headquarters.hashCode ^
        employeeCount.hashCode ^
        description.hashCode ^
        organizationId.hashCode;
  }

  @override
  String toString() {
    return 'Company(id: $id, companyName: $companyName, website: $website, headquarters: $headquarters, employeeCount: $employeeCount, description: $description, organizationId: $organizationId)';
  }
}
