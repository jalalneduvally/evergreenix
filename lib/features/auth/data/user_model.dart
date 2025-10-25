class AccountType {
  final int accountType;
  final String accountTypeName;

  const AccountType({required this.accountType, required this.accountTypeName});

  factory AccountType.fromJson(Map<String, dynamic> json) {
    return AccountType(
      accountType: json['accountType'] ?? 0,
      accountTypeName: json['accountTypeName']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'accountType': accountType, 'accountTypeName': accountTypeName};
  }

  @override
  String toString() {
    return 'AccountType(accountType: $accountType, accountTypeName: $accountTypeName)';
  }
}

class User {
  final String clientId;
  final String name;
  final String email;
  final List<AccountType> accountTypes;

  const User({
    required this.clientId,
    required this.name,
    required this.email,
    this.accountTypes = const [],
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      clientId: json['clientId']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      accountTypes:
          (json['accountTypesDomainModels'] as List<dynamic>?)
              ?.map((e) => AccountType.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'clientId': clientId,
      'name': name,
      'email': email,
      'accountTypesDomainModels': accountTypes.map((e) => e.toJson()).toList(),
    };
  }

  User copyWith({
    String? clientId,
    String? name,
    String? email,
    List<AccountType>? accountTypes,
  }) {
    return User(
      clientId: clientId ?? this.clientId,
      name: name ?? this.name,
      email: email ?? this.email,
      accountTypes: accountTypes ?? this.accountTypes,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.clientId == clientId &&
        other.name == name &&
        other.email == email &&
        other.accountTypes == accountTypes;
  }

  @override
  int get hashCode {
    return clientId.hashCode ^
        name.hashCode ^
        email.hashCode ^
        accountTypes.hashCode;
  }

  @override
  String toString() {
    return 'User(clientId: $clientId, name: $name, email: $email, accountTypes: $accountTypes)';
  }
}
