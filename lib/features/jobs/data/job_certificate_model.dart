import 'attachment_model.dart';

class JobCertificate {
  final int jobId;
  final String certificateName;
  final List<Attachment> attachments;

  const JobCertificate({
    required this.jobId,
    required this.certificateName,
    this.attachments = const [],
  });

  factory JobCertificate.fromJson(Map<String, dynamic> json) {
    return JobCertificate(
      jobId: json['jobId'] ?? 0,
      certificateName: json['certificateName']?.toString() ?? '',
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => Attachment.fromJson(e))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'jobId': jobId,
      'certificateName': certificateName,
      'attachments': attachments.map((e) => e.toJson()).toList(),
    };
  }

  @override
  String toString() {
    return 'JobCertificate(jobId: $jobId, certificateName: $certificateName, attachments: ${attachments.length})';
  }
}
