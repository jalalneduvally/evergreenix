import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'core/utils/storage_service.dart';
import 'features/auth/presentation/provider/auth_provider.dart';
import 'features/auth/presentation/view/auth_wrapper.dart';
import 'features/company/presentation/provider/company_provider.dart';
import 'features/jobs/presentation/provider/jobs_provider.dart';
import 'features/organization/presentation/provider/organization_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize storage service
  final storageService = StorageService();
  await storageService.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => CompanyProvider()),
        ChangeNotifierProvider(create: (context) => JobsProvider()),
        ChangeNotifierProvider(create: (context) => OrganizationProvider()),
      ],
      child: MaterialApp(
        title: 'Evergreenix Test',
        theme: AppTheme.lightTheme,
        home: const AuthWrapper(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
