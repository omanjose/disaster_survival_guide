import 'package:disaster_survival_guide/screens/auth/splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/auth/auth_bloc.dart';
import 'bloc/auth/auth_event.dart';
import 'bloc/checklist/checklist_bloc.dart';
import 'bloc/checklist/checklist_event.dart';
import 'bloc/contact/contact_bloc.dart';
import 'bloc/contact/contact_event.dart';
import 'bloc/guide/guide_bloc.dart';
import 'bloc/guide/guide_event.dart';
import 'core/theme/app_theme.dart';
import 'data/datasources/local_storage_service.dart';
import 'data/datasources/secure_storage_service.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/checklist_repository.dart';
import 'data/repositories/contact_repository.dart';
import 'data/repositories/guide_repository.dart';


class MyApp extends StatelessWidget {
  final LocalStorageService localStorageService;
  final SecureStorageService secureStorageService;

  const MyApp({
    super.key,
    required this.localStorageService,
    required this.secureStorageService,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (context) => AuthRepository(
            localStorageService: localStorageService,
            secureStorageService: secureStorageService,
          ),
        ),
        RepositoryProvider(
          create: (context) => GuideRepository(localStorageService),
        ),
        RepositoryProvider(
          create: (context) => ContactRepository(localStorageService),
        ),
        RepositoryProvider(
          create: (context) => ChecklistRepository(localStorageService),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(
              authRepository: context.read<AuthRepository>(),
            )..add(CheckAuthStatusEvent()),
          ),
          BlocProvider(
            create: (context) => GuideBloc(
              guideRepository: context.read<GuideRepository>(),
            )..add(LoadGuidesEvent()),
          ),
          BlocProvider(
            create: (context) => ContactBloc(
              contactRepository: context.read<ContactRepository>(),
            )..add(LoadContactsEvent()),
          ),
          BlocProvider(
            create: (context) => ChecklistBloc(
              checklistRepository: context.read<ChecklistRepository>(),
            )..add(LoadChecklistsEvent()),
          ),
        ],
        child: MaterialApp(
          title: 'Disaster Survival Guide',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          home: const SplashScreen(),
        ),
      ),
    );
  }
}