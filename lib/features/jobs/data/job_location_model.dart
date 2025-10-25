class JobLocation {
  final String city;
  final String area;
  final String pincode;
  final String address;

  const JobLocation({
    required this.city,
    required this.area,
    required this.pincode,
    required this.address,
  });

  factory JobLocation.fromJson(Map<String, dynamic> json) {
    return JobLocation(
      city: json['city']?.toString() ?? '',
      area: json['area']?.toString() ?? '',
      pincode: json['pincode']?.toString() ?? '',
      address: json['address']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'city': city,
      'area': area,
      'pincode': pincode,
      'address': address,
    };
  }

  @override
  String toString() {
    return 'JobLocation(city: $city, area: $area, pincode: $pincode, address: $address)';
  }
}
