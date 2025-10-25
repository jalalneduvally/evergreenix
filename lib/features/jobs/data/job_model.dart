import 'employment_type_model.dart';
import 'job_location_model.dart';
import 'educational_qualification_model.dart';
import 'job_certificate_model.dart';

class Job {
  final int id;
  final String jobTitle;
  final String jobDescription;
  final int minSalary;
  final int maxSalary;
  final DateTime applicationDeadline;
  final String requirements;
  final String benefits;
  final bool isActive;
  final List<EmploymentType> employmentTypes;
  final List<JobLocation> jobLocations;
  final List<EducationalQualification> educationalQualifications;
  final List<JobCertificate> jobCertificates;

  const Job({
    required this.id,
    required this.jobTitle,
    required this.jobDescription,
    required this.minSalary,
    required this.maxSalary,
    required this.applicationDeadline,
    required this.requirements,
    required this.benefits,
    required this.isActive,
    this.employmentTypes = const [],
    this.jobLocations = const [],
    this.educationalQualifications = const [],
    this.jobCertificates = const [],
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: json['id'] ?? 0,
      jobTitle: json['jobTitle']?.toString() ?? '',
      jobDescription: json['jobDescription']?.toString() ?? '',
      minSalary: json['minSalary'] ?? 0,
      maxSalary: json['maxSalary'] ?? 0,
      applicationDeadline: DateTime.parse(
        json['applicationDeadline']?.toString() ?? DateTime.now().toIso8601String(),
      ),
      requirements: json['requirements']?.toString() ?? '',
      benefits: json['benefits']?.toString() ?? '',
      isActive: json['isActive'] ?? false,
      employmentTypes: (json['employmentTypes'] as List<dynamic>?)
          ?.map((e) => EmploymentType.fromJson(e))
          .toList() ?? [],
      jobLocations: (json['jobLocations'] as List<dynamic>?)
          ?.map((e) => JobLocation.fromJson(e))
          .toList() ?? [],
      educationalQualifications: (json['educationalQualifications'] as List<dynamic>?)
          ?.map((e) => EducationalQualification.fromJson(e))
          .toList() ?? [],
      jobCertificates: (json['jobCertificates'] as List<dynamic>?)
          ?.map((e) => JobCertificate.fromJson(e))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'jobTitle': jobTitle,
      'jobDescription': jobDescription,
      'minSalary': minSalary,
      'maxSalary': maxSalary,
      'applicationDeadline': applicationDeadline.toIso8601String(),
      'requirements': requirements,
      'benefits': benefits,
      'isActive': isActive,
      'employmentTypes': employmentTypes.map((e) => e.toJson()).toList(),
      'jobLocations': jobLocations.map((e) => e.toJson()).toList(),
      'educationalQualifications': educationalQualifications.map((e) => e.toJson()).toList(),
      'jobCertificates': jobCertificates.map((e) => e.toJson()).toList(),
    };
  }

  @override
  String toString() {
    return 'Job(id: $id, jobTitle: $jobTitle, minSalary: $minSalary, maxSalary: $maxSalary, isActive: $isActive)';
  }
}
