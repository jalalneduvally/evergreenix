import 'package:evergreenix_test/features/jobs/data/candidate_profile_model.dart';
import 'package:evergreenix_test/features/jobs/data/job_application_model.dart';
import 'package:evergreenix_test/features/jobs/data/job_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Job Application Model Tests', () {
    test('should create JobApplication from JSON correctly', () {
      // Arrange
      final json = {
        'id': 1,
        'jobId': 100,
        'job': {
          'id': 100,
          'jobTitle': 'Software Engineer',
          'jobDescription': 'Develop software applications',
          'minSalary': 50000,
          'maxSalary': 80000,
          'applicationDeadline': '2025-12-31T23:59:59.000Z',
          'requirements': 'Bachelor degree in Computer Science',
          'benefits': 'Health insurance, 401k',
          'isActive': true,
          'employmentTypes': [],
          'jobLocations': [],
          'educationalQualifications': [],
          'jobCertificates': [],
        },
        'candidateProfileId': 200,
        'candidateProfile': {
          'id': 200,
          'firstName': 'John',
          'lastName': 'Doe',
          'email': 'john.doe@example.com',
          'phoneNumber': '+1234567890',
          'location': 'New York, NY',
          'candidateTypes': 1,
          'currency': 1,
          'currentSalary': 60000,
          'expectedSalary': 75000,
          'skills': 'Flutter, Dart, React',
          'bio': 'Experienced software developer',
          'isActive': true,
          'isDefault': true,
        },
        'subject': 'Application for Software Engineer Position',
        'coverLetter': 'I am interested in this position...',
        'applicationDate': '2025-10-25T10:00:00.000Z',
        'status': 1,
        'attachments': [
          {
            'id': 1,
            'fileName': 'resume.pdf',
            'storageUrl': 'https://example.com/resume.pdf',
            'file': null,
            'contentType': 'application/pdf',
            'jobCertificateId': null,
            'description': 'Resume',
          },
        ],
        'historys': [
          {
            'id': 1,
            'fromStatus': 0,
            'toStatus': 1,
            'message': 'Application submitted',
            'jobApplicationId': 1,
          },
        ],
      };

      // Act
      final application = JobApplication.fromJson(json);

      // Assert
      expect(application.id, 1);
      expect(application.jobId, 100);
      expect(application.job.jobTitle, 'Software Engineer');
      expect(application.candidateProfileId, 200);
      expect(application.candidateProfile.fullName, 'John Doe');
      expect(application.subject, 'Application for Software Engineer Position');
      expect(application.status, 1);
      expect(application.statusText, 'Under Review');
      expect(application.attachments.length, 1);
      expect(application.historys.length, 1);
    });

    test('should convert JobApplication to JSON correctly', () {
      // Arrange
      final job = Job(
        id: 100,
        jobTitle: 'Software Engineer',
        jobDescription: 'Develop software applications',
        minSalary: 50000,
        maxSalary: 80000,
        applicationDeadline: DateTime.parse('2025-12-31T23:59:59.000Z'),
        requirements: 'Bachelor degree in Computer Science',
        benefits: 'Health insurance, 401k',
        isActive: true,
      );

      final candidateProfile = CandidateProfile(
        id: 200,
        firstName: 'John',
        lastName: 'Doe',
        email: 'john.doe@example.com',
        phoneNumber: '+1234567890',
        location: 'New York, NY',
        candidateTypes: 1,
        currency: 1,
        currentSalary: 60000,
        expectedSalary: 75000,
        skills: 'Flutter, Dart, React',
        bio: 'Experienced software developer',
        isActive: true,
        isDefault: true,
      );

      final application = JobApplication(
        id: 1,
        jobId: 100,
        job: job,
        candidateProfileId: 200,
        candidateProfile: candidateProfile,
        subject: 'Application for Software Engineer Position',
        coverLetter: 'I am interested in this position...',
        applicationDate: DateTime.parse('2025-10-25T10:00:00.000Z'),
        status: 1,
      );

      // Act
      final json = application.toJson();

      // Assert
      expect(json['id'], 1);
      expect(json['jobId'], 100);
      expect(json['job']['jobTitle'], 'Software Engineer');
      expect(json['candidateProfileId'], 200);
      expect(json['candidateProfile']['firstName'], 'John');
      expect(json['subject'], 'Application for Software Engineer Position');
      expect(json['status'], 1);
    });

    test('should return correct status text for different status values', () {
      // Test different status values
      final statusTests = [
        (0, 'Applied'),
        (1, 'Under Review'),
        (2, 'Shortlisted'),
        (3, 'Interview Scheduled'),
        (4, 'Rejected'),
        (5, 'Hired'),
        (999, 'Unknown'),
      ];

      for (final (status, expectedText) in statusTests) {
        final job = Job(
          id: 1,
          jobTitle: 'Test Job',
          jobDescription: 'Test Description',
          minSalary: 0,
          maxSalary: 0,
          applicationDeadline: DateTime.now(),
          requirements: '',
          benefits: '',
          isActive: true,
        );

        final candidateProfile = CandidateProfile(
          id: 1,
          firstName: 'Test',
          lastName: 'User',
          email: 'test@example.com',
          phoneNumber: '1234567890',
          location: 'Test Location',
          candidateTypes: 0,
          currency: 0,
          currentSalary: 0,
          expectedSalary: 0,
          skills: '',
          bio: '',
          isActive: true,
          isDefault: true,
        );

        final application = JobApplication(
          id: 1,
          jobId: 1,
          job: job,
          candidateProfileId: 1,
          candidateProfile: candidateProfile,
          subject: 'Test Subject',
          coverLetter: 'Test Cover Letter',
          applicationDate: DateTime.now(),
          status: status,
        );

        expect(application.statusText, expectedText);
      }
    });
  });
}
