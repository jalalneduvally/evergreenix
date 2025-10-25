class Organization {
  final String id;
  final String name;
  final String address;
  final String zipCode;
  final String pointOfContact;

  const Organization({
    required this.id,
    required this.name,
    required this.address,
    required this.zipCode,
    required this.pointOfContact,
  });

  factory Organization.fromJson(Map<String, dynamic> json) {
    return Organization(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      address: json['address']?.toString() ?? '',
      zipCode: json['zipCode']?.toString() ?? '',
      pointOfContact: json['pointOfContact']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'zipCode': zipCode,
      'pointOfContact': pointOfContact,
    };
  }

  Organization copyWith({
    String? id,
    String? name,
    String? address,
    String? zipCode,
    String? pointOfContact,
  }) {
    return Organization(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      zipCode: zipCode ?? this.zipCode,
      pointOfContact: pointOfContact ?? this.pointOfContact,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Organization &&
        other.id == id &&
        other.name == name &&
        other.address == address &&
        other.zipCode == zipCode &&
        other.pointOfContact == pointOfContact;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        address.hashCode ^
        zipCode.hashCode ^
        pointOfContact.hashCode;
  }

  @override
  String toString() {
    return 'Organization(id: $id, name: $name, address: $address, zipCode: $zipCode, pointOfContact: $pointOfContact)';
  }
}
