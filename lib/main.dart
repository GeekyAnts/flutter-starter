import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:codebase_app/blocs/cubit.dart';
import 'package:codebase_app/blocs/discovery/discovery_bloc.dart';
import 'package:codebase_app/domain/repositories/repositories.dart';
import 'package:codebase_app/domain/repositories/fcm_repository.dart';
import 'package:codebase_app/ui/app.dart';
import 'package:codebase_app/utils/shared_preference.dart';
import 'package:codebase_app/injection_container.dart' as getIt;
import 'package:codebase_app/services/fcm_service.dart';
import 'package:codebase_app/firebase_options.dart';

// Global FCMService instance
late FCMService fcmService;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await getIt.init();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Register background message handler
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // Initialize FCM Service and store the instance
  fcmService = FCMService(fcmRepository: getIt.getIt.get<FcmRepository>());
  await fcmService.initialize();

  String language = await SharedPreferenceUtil.getCurrentLanguage();
  String theme = await SharedPreferenceUtil.getCurrentTheme();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LanguageCubit(language)),
        BlocProvider(create: (_) => ThemeCubit(theme)),
        BlocProvider(
          create: (_) =>
              NewsBloc(newsRepository: getIt.getIt.get<NewsRepository>()),
        ),
        BlocProvider(
          create: (_) =>
              AuthCubit(repository: getIt.getIt.get<AuthRepository>()),
        ),
        BlocProvider(
          create: (_) =>
              CategoryCubit(repository: getIt.getIt.get<CategoryRepository>()),
        ),
        BlocProvider(
          create: (_) => FolkMedicineBloc(
            folkMedicineRepository: getIt.getIt.get<FolkMedicineRepository>(),
          ),
        ),
        BlocProvider(
          create: (_) =>
              HerbalBloc(repository: getIt.getIt.get<HerbalRepository>()),
        ),
        BlocProvider(
          create: (_) =>
              AuthorBloc(repository: getIt.getIt.get<AuthorRepository>()),
        ),
        BlocProvider(
          create: (_) =>
              PageCubit(repository: getIt.getIt.get<PageRepository>()),
        ),
        BlocProvider(
          create: (_) =>
              FeedbackCubit(repository: getIt.getIt.get<FeedbackRepository>()),
        ),
        BlocProvider(
          create: (_) =>
              MediaCubit(repository: getIt.getIt.get<MediaRepository>()),
        ),
        BlocProvider(
          create: (_) => UserInteractionCubit(
            repository: getIt.getIt.get<UserInteractionRepository>(),
          ),
        ),
        BlocProvider(
          create: (_) =>
              KnowledgeBloc(newsRepository: getIt.getIt.get<NewsRepository>()),
        ),
        BlocProvider(
          create: (_) =>
              TipBloc(tipRepository: getIt.getIt.get<TipRepository>()),
        ),
        BlocProvider(
          create: (_) => DiscoveryBloc(
            newsRepository: getIt.getIt.get<NewsRepository>(),
            categoryRepository: getIt.getIt.get<CategoryRepository>(),
            herbalRepository: getIt.getIt.get<HerbalRepository>(),
            authorRepository: getIt.getIt.get<AuthorRepository>(),
          ),
        ),
        BlocProvider(
          create: (_) => FcmCubit(repository: getIt.getIt.get<FcmRepository>()),
        ),
      ],
      child: MyApp(),
    ),
  );
}
