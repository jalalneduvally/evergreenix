import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/custom_loading.dart';
import '../../../../core/widgets/custom_material_button.dart';
import '../provider/jobs_provider.dart';

class JobApplicationsScreen extends StatefulWidget {
  const JobApplicationsScreen({super.key});

  @override
  State<JobApplicationsScreen> createState() => _JobApplicationsScreenState();
}

class _JobApplicationsScreenState extends State<JobApplicationsScreen> {
  @override
  void initState() {
    super.initState();
    // Load job applications when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadJobApplications();
    });
  }

  Future<void> _loadJobApplications() async {
    final jobsProvider = Provider.of<JobsProvider>(context, listen: false);

    // Try to load cached data first
    final cachedLoaded = await jobsProvider.loadCachedJobApplications();

    // If no cached data, load from API
    if (!cachedLoaded) {
      await jobsProvider.loadJobApplications();
    }
  }

  Future<void> _refreshJobApplications() async {
    final jobsProvider = Provider.of<JobsProvider>(context, listen: false);
    final success = await jobsProvider.loadJobApplications();

    if (success) {
      if (mounted) {
        Fluttertoast.showToast(
          msg: 'Job applications refreshed',
          toastLength: Toast.LENGTH_SHORT,
        );
      }
    } else {
      if (mounted) {
        Fluttertoast.showToast(
          msg:
              jobsProvider.errorMessage ?? 'Failed to refresh job applications',
          toastLength: Toast.LENGTH_LONG,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Applications'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshJobApplications,
          ),
        ],
      ),
      body: Consumer<JobsProvider>(
        builder: (context, jobsProvider, child) {
          if (jobsProvider.isLoading && jobsProvider.jobApplications.isEmpty) {
            return const CustomLoading(message: 'Loading job applications...');
          }

          if (jobsProvider.errorMessage != null &&
              jobsProvider.jobApplications.isEmpty) {
            return _buildErrorView(jobsProvider);
          }

          if (jobsProvider.jobApplications.isEmpty) {
            return _buildNoDataView();
          }

          return _buildApplicationsView(jobsProvider.jobApplications);
        },
      ),
    );
  }

  Widget _buildErrorView(JobsProvider jobsProvider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
            const Gap(16),
            Text(
              'Failed to Load Applications',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.red[700],
              ),
            ),
            const Gap(8),
            Text(
              jobsProvider.errorMessage ?? 'An unknown error occurred',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            const Gap(24),
            CustomMaterialButton(
              text: 'Retry',
              onPressed: _loadJobApplications,
              backgroundColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoDataView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.work_outline, size: 64, color: Colors.grey[400]),
            const Gap(16),
            Text(
              'No Applications Found',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
              ),
            ),
            const Gap(8),
            Text(
              'No job applications found for the specified job and application IDs.',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
              textAlign: TextAlign.center,
            ),
            const Gap(24),
            CustomMaterialButton(
              text: 'Refresh',
              onPressed: _loadJobApplications,
              backgroundColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildApplicationsView(List applications) {
    return RefreshIndicator(
      onRefresh: _refreshJobApplications,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: applications.length,
        itemBuilder: (context, index) {
          final application = applications[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Application Header
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          application.job.jobTitle,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _getStatusColor(application.status),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          application.statusText,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Gap(8),

                  // Candidate Info
                  Text(
                    'Candidate: ${application.candidateProfile.fullName}',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Gap(4),
                  Text(
                    'Email: ${application.candidateProfile.email}',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                  ),
                  const Gap(4),
                  Text(
                    'Phone: ${application.candidateProfile.phoneNumber}',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                  ),
                  const Gap(12),

                  // Job Details
                  Text(
                    'Job Details',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Gap(8),
                  _buildInfoRow(
                    'Salary Range',
                    '${application.job.minSalary} - ${application.job.maxSalary}',
                  ),
                  _buildInfoRow(
                    'Location',
                    application.job.jobLocations.isNotEmpty
                        ? application.job.jobLocations.first.city
                        : 'Not specified',
                  ),
                  _buildInfoRow(
                    'Application Date',
                    _formatDate(application.applicationDate),
                  ),

                  if (application.subject.isNotEmpty) ...[
                    const Gap(8),
                    Text(
                      'Subject: ${application.subject}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],

                  if (application.coverLetter.isNotEmpty) ...[
                    const Gap(8),
                    Text(
                      'Cover Letter:',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Gap(4),
                    Text(
                      application.coverLetter,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Colors.grey[700]),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],

                  if (application.attachments.isNotEmpty) ...[
                    const Gap(8),
                    Text(
                      'Attachments (${application.attachments.length}):',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Gap(4),
                    ...application.attachments.map(
                      (attachment) => Padding(
                        padding: const EdgeInsets.only(left: 8, bottom: 2),
                        child: Text(
                          '• ${attachment.fileName}',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.grey[600]),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(int status) {
    switch (status) {
      case 0:
        return Colors.blue;
      case 1:
        return Colors.orange;
      case 2:
        return Colors.green;
      case 3:
        return Colors.purple;
      case 4:
        return Colors.red;
      case 5:
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
