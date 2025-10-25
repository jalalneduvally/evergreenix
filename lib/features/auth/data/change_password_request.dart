class ChangePasswordRequest {
  final int id;
  final String currentPassword;
  final String newPassword;

  const ChangePasswordRequest({
    required this.id,
    required this.currentPassword,
    required this.newPassword,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'currentPassword': currentPassword,
      'newPassword': newPassword,
    };
  }

  @override
  String toString() {
    return 'ChangePasswordRequest(id: $id)';
  }
}
