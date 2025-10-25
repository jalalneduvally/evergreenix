class ApplicationHistory {
  final int id;
  final int fromStatus;
  final int toStatus;
  final String message;
  final int jobApplicationId;

  const ApplicationHistory({
    required this.id,
    required this.fromStatus,
    required this.toStatus,
    required this.message,
    required this.jobApplicationId,
  });

  factory ApplicationHistory.fromJson(Map<String, dynamic> json) {
    return ApplicationHistory(
      id: json['id'] ?? 0,
      fromStatus: json['fromStatus'] ?? 0,
      toStatus: json['toStatus'] ?? 0,
      message: json['message']?.toString() ?? '',
      jobApplicationId: json['jobApplicationId'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fromStatus': fromStatus,
      'toStatus': toStatus,
      'message': message,
      'jobApplicationId': jobApplicationId,
    };
  }

  @override
  String toString() {
    return 'ApplicationHistory(id: $id, fromStatus: $fromStatus, toStatus: $toStatus, message: $message)';
  }
}
