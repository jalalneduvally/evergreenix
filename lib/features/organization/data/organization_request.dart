class OrganizationRequest {
  final String id;
  final String name;
  final String address;
  final String zipCode;
  final String pointOfContact;

  const OrganizationRequest({
    required this.id,
    required this.name,
    required this.address,
    required this.zipCode,
    required this.pointOfContact,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'zipCode': zipCode,
      'pointOfContact': pointOfContact,
    };
  }

  @override
  String toString() {
    return 'OrganizationRequest(id: $id, name: $name, address: $address, zipCode: $zipCode, pointOfContact: $pointOfContact)';
  }
}
