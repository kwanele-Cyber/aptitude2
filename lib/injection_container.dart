import 'package:get_it/get_it.dart';
import 'core/services/deepseek_client.dart';
import 'core/services/file_upload_service.dart';
import 'core/services/location_service.dart';
import 'features/location/presentation/providers/location_provider.dart';
import 'features/admin/data/datasources/admin_remote_data_source.dart';
import 'features/admin/data/repositories/admin_repository_impl.dart';
import 'features/admin/domain/repositories/admin_repository.dart';
import 'features/admin/presentation/providers/admin_provider.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/signup_usecase.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/ai/data/datasources/ai_remote_data_source.dart';
import 'features/ai/data/repositories/ai_repository_impl.dart';
import 'features/ai/domain/repositories/ai_repository.dart';
import 'features/ai/presentation/providers/ai_provider.dart';
import 'features/chat/data/datasources/chat_remote_data_source.dart';
import 'features/chat/data/repositories/chat_repository_impl.dart';
import 'features/chat/domain/repositories/chat_repository.dart';
import 'features/chat/presentation/providers/chat_provider.dart';
import 'features/exchange/data/datasources/agreement_remote_data_source.dart';
import 'features/exchange/data/datasources/endorsement_remote_data_source.dart';
import 'features/exchange/data/datasources/exchange_remote_data_source.dart';
import 'features/exchange/data/datasources/match_remote_data_source.dart';
import 'features/exchange/data/datasources/session_remote_data_source.dart';
import 'features/exchange/data/repositories/agreement_repository_impl.dart';
import 'features/exchange/data/repositories/endorsement_repository_impl.dart';
import 'features/exchange/data/repositories/exchange_repository_impl.dart';
import 'features/exchange/data/repositories/match_repository_impl.dart';
import 'features/exchange/data/repositories/session_repository_impl.dart';
import 'features/exchange/domain/repositories/agreement_repository.dart';
import 'features/exchange/domain/repositories/endorsement_repository.dart';
import 'features/exchange/domain/repositories/exchange_repository.dart';
import 'features/exchange/domain/repositories/match_repository.dart';
import 'features/exchange/domain/repositories/session_repository.dart';
import 'features/exchange/domain/usecases/get_skills_usecase.dart';
import 'features/exchange/domain/usecases/vouch_for_skill.dart';
import 'features/exchange/presentation/providers/agreement_provider.dart';
import 'features/exchange/presentation/providers/endorsement_provider.dart';
import 'features/exchange/presentation/providers/exchange_provider.dart';
import 'features/exchange/presentation/providers/match_provider.dart';
import 'features/exchange/presentation/providers/session_provider.dart';
import 'features/notifications/data/datasources/notification_remote_data_source.dart';
import 'features/notifications/data/repositories/notification_repository_impl.dart';
import 'features/notifications/domain/repositories/notification_repository.dart';
import 'features/profile/data/datasources/profile_remote_data_source.dart';
import 'features/profile/data/repositories/mock_trust_repository.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/domain/repositories/profile_repository.dart';
import 'features/profile/domain/repositories/trust_repository.dart';
import 'features/profile/domain/usecases/get_profile_usecase.dart';
import 'features/profile/presentation/providers/notification_provider.dart';
import 'features/profile/presentation/providers/profile_provider.dart';
import 'features/progress/data/datasources/progress_remote_data_source.dart';
import 'features/progress/data/repositories/progress_repository_impl.dart';
import 'features/progress/domain/repositories/progress_repository.dart';
import 'features/progress/presentation/providers/progress_provider.dart';
import 'features/support/data/datasources/support_remote_data_source.dart';
import 'features/support/data/repositories/support_repository_impl.dart';
import 'features/support/domain/repositories/support_repository.dart';
import 'features/support/presentation/providers/support_provider.dart';
import 'features/trust/data/datasources/review_remote_data_source.dart';
import 'features/trust/data/datasources/trust_remote_data_source.dart';
import 'features/trust/data/repositories/review_repository_impl.dart';
import 'features/trust/domain/repositories/review_repository.dart';
import 'features/trust/presentation/providers/review_provider.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Auth
  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl());

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => SignupUseCase(sl()));

  // Providers
  sl.registerFactory(() => AuthProvider(authRepository: sl()));

  //! Features - Exchange
  // Data sources
  sl.registerLazySingleton<ExchangeRemoteDataSource>(() => ExchangeRemoteDataSourceImpl());
  sl.registerLazySingleton<EndorsementRemoteDataSource>(() => EndorsementRemoteDataSourceImpl());

  // Repository
  sl.registerLazySingleton<ExchangeRepository>(
    () => ExchangeRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<IEndorsementRepository>(
    () => EndorsementRepositoryImpl(remoteDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetSkillsUseCase(sl()));
  sl.registerLazySingleton(() => VouchForSkill(sl()));

  // Providers
  sl.registerFactory(() => ExchangeProvider(getSkillsUseCase: sl()));
  sl.registerFactory(() => EndorsementProvider(repository: sl(), vouchUseCase: sl()));

  //! Features - Profile
  // Data sources
  sl.registerLazySingleton<ProfileRemoteDataSource>(() => ProfileRemoteDataSourceImpl());
  sl.registerLazySingleton<TrustRemoteDataSource>(() => TrustRemoteDataSourceImpl());

  // Repository
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<ITrustRepository>(
    () => TrustRepositoryImpl(remoteDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetProfileUseCase(sl()));

  // Providers
  sl.registerFactory(() => ProfileProvider(profileRepository: sl(), reviewRepository: sl()));

  //! Chat
  // Data sources
  sl.registerLazySingleton<ChatRemoteDataSource>(() => ChatRemoteDataSourceImpl());

  // Repository
  sl.registerLazySingleton<IChatRepository>(() => ChatRepositoryImpl(remoteDataSource: sl()));

  // Providers
  sl.registerFactory(() => ChatProvider(chatRepository: sl()));

  //! Exchange - Match, Agreement, Session
  sl.registerLazySingleton<MatchRemoteDataSource>(() => MatchRemoteDataSourceImpl());
  sl.registerLazySingleton<IMatchRepository>(() => MatchRepositoryImpl(remoteDataSource: sl()));
  sl.registerFactory(() => MatchProvider(matchRepository: sl(), aiRepository: sl()));
  sl.registerLazySingleton<AgreementRemoteDataSource>(() => AgreementRemoteDataSourceImpl());
  sl.registerLazySingleton<IAgreementRepository>(() => AgreementRepositoryImpl(remoteDataSource: sl()));
  sl.registerFactory(() => AgreementProvider(agreementRepository: sl()));
  sl.registerLazySingleton<SessionRemoteDataSource>(() => SessionRemoteDataSourceImpl());
  sl.registerLazySingleton<ISessionRepository>(() => SessionRepositoryImpl(remoteDataSource: sl()));
  sl.registerFactory(() => SessionProvider(sessionRepository: sl()));

  //! Trust - Review
  // Data sources
  sl.registerLazySingleton<ReviewRemoteDataSource>(() => ReviewRemoteDataSourceImpl());

  // Repository
  sl.registerLazySingleton<IReviewRepository>(() => ReviewRepositoryImpl(remoteDataSource: sl()));

  // Providers
  sl.registerFactory(() => ReviewProvider(reviewRepository: sl()));

  //! Notifications
  // Data sources
  sl.registerLazySingleton<NotificationRemoteDataSource>(() => NotificationRemoteDataSourceImpl());

  // Repository
  sl.registerLazySingleton<INotificationRepository>(() => NotificationRepositoryImpl(remoteDataSource: sl()));

  //! Progress
  // Data sources
  sl.registerLazySingleton<ProgressRemoteDataSource>(() => ProgressRemoteDataSourceImpl());

  // Repository
  sl.registerLazySingleton<IProgressRepository>(() => ProgressRepositoryImpl(remoteDataSource: sl()));

  // Providers
  sl.registerFactory(() => ProgressProvider(progressRepository: sl()));

  //! Admin
  // Data sources
  sl.registerLazySingleton<AdminRemoteDataSource>(() => AdminRemoteDataSourceImpl());

  // Repository
  sl.registerLazySingleton<IAdminRepository>(() => AdminRepositoryImpl(remoteDataSource: sl()));

  // Providers
  sl.registerFactory(() => AdminProvider(adminRepository: sl()));
  sl.registerFactory(() => NotificationProvider(notificationRepository: sl()));

  //! Support
  // Data sources
  sl.registerLazySingleton<SupportRemoteDataSource>(() => SupportRemoteDataSourceImpl());

  // Repository
  sl.registerLazySingleton<ISupportRepository>(() => SupportRepositoryImpl(remoteDataSource: sl()));

  // Providers
  sl.registerFactory(() => SupportProvider(supportRepository: sl()));

  //! Features - AI
  // Services
  sl.registerLazySingleton<DeepSeekClient>(() => DeepSeekClient());

  // Data sources
  sl.registerLazySingleton<AiRemoteDataSource>(
    () => AiRemoteDataSourceImpl(client: sl()),
  );

  // Repository
  sl.registerLazySingleton<IaiRepository>(
    () => AiRepositoryImpl(remoteDataSource: sl()),
  );

  // Providers
  sl.registerFactory(() => AiProvider(aiRepository: sl()));

  //! Core

  // Services
  sl.registerLazySingleton<LocationService>(() => LocationService());
  sl.registerLazySingleton<FileUploadService>(() => FileUploadService());

  // Providers
  sl.registerFactory(() => LocationProvider(locationService: sl()));
}