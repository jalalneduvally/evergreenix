import 'job_model.dart';
import 'candidate_profile_model.dart';
import 'attachment_model.dart';
import 'application_history_model.dart';

class JobApplication {
  final int id;
  final int jobId;
  final Job job;
  final int candidateProfileId;
  final CandidateProfile candidateProfile;
  final String subject;
  final String coverLetter;
  final DateTime applicationDate;
  final int status;
  final List<Attachment> attachments;
  final List<ApplicationHistory> historys;

  const JobApplication({
    required this.id,
    required this.jobId,
    required this.job,
    required this.candidateProfileId,
    required this.candidateProfile,
    required this.subject,
    required this.coverLetter,
    required this.applicationDate,
    required this.status,
    this.attachments = const [],
    this.historys = const [],
  });

  factory JobApplication.fromJson(Map<String, dynamic> json) {
    return JobApplication(
      id: json['id'] ?? 0,
      jobId: json['jobId'] ?? 0,
      job: Job.fromJson(json['job'] ?? {}),
      candidateProfileId: json['candidateProfileId'] ?? 0,
      candidateProfile: CandidateProfile.fromJson(json['candidateProfile'] ?? {}),
      subject: json['subject']?.toString() ?? '',
      coverLetter: json['coverLetter']?.toString() ?? '',
      applicationDate: DateTime.parse(
        json['applicationDate']?.toString() ?? DateTime.now().toIso8601String(),
      ),
      status: json['status'] ?? 0,
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => Attachment.fromJson(e))
          .toList() ?? [],
      historys: (json['historys'] as List<dynamic>?)
          ?.map((e) => ApplicationHistory.fromJson(e))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'jobId': jobId,
      'job': job.toJson(),
      'candidateProfileId': candidateProfileId,
      'candidateProfile': candidateProfile.toJson(),
      'subject': subject,
      'coverLetter': coverLetter,
      'applicationDate': applicationDate.toIso8601String(),
      'status': status,
      'attachments': attachments.map((e) => e.toJson()).toList(),
      'historys': historys.map((e) => e.toJson()).toList(),
    };
  }

  String get statusText {
    switch (status) {
      case 0:
        return 'Applied';
      case 1:
        return 'Under Review';
      case 2:
        return 'Shortlisted';
      case 3:
        return 'Interview Scheduled';
      case 4:
        return 'Rejected';
      case 5:
        return 'Hired';
      default:
        return 'Unknown';
    }
  }

  @override
  String toString() {
    return 'JobApplication(id: $id, jobTitle: ${job.jobTitle}, candidate: ${candidateProfile.fullName}, status: $statusText)';
  }
}
