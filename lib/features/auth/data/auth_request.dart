class SignUpRequest {
  final String name;
  final String emailAddress;
  final String password;
  final String phoneNumber;

  const SignUpRequest({
    required this.name,
    required this.emailAddress,
    required this.password,
    required this.phoneNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'emailAddress': emailAddress,
      'password': password,
      'phoneNumber': phoneNumber,
    };
  }

  @override
  String toString() {
    return 'SignUpRequest(name: $name, emailAddress: $emailAddress)';
  }
}

class SignInRequest {
  final String email;
  final String password;

  const SignInRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }

  @override
  String toString() {
    return 'SignInRequest(email: $email)';
  }
}
