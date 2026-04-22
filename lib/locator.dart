import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:logger/logger.dart';

import 'core/network_manager/network_service.dart';
import 'core/utils/environment.dart';
import 'core/utils/app_logger.dart';
import 'features/auth/data/data_source/auth_data_source.dart';
import 'features/auth/data/data_source/auth_data_source_firebase_imp.dart';
import 'features/auth/data/repository/auth_repository_imp.dart';
import 'features/auth/domain/repository/auth_repository.dart';
import 'features/auth/domain/usecases/check_auth_status.dart';
import 'features/auth/domain/usecases/get_current_user.dart';
import 'features/auth/domain/usecases/sign_in_anonymously.dart';
import 'features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'features/ai_models/data/data_source/ai_model_data_source.dart';
import 'features/ai_models/data/data_source/ai_model_data_source_firebase_imp.dart';
import 'features/ai_models/data/data_source/ai_model_local_data_source.dart';
import 'features/ai_models/data/data_source/ai_model_local_data_source_hive_imp.dart';
import 'features/ai_models/data/repository/ai_model_repository_imp.dart';
import 'features/ai_models/domain/repository/ai_model_repository.dart';
import 'features/ai_models/domain/usecases/fetch_all_models.dart';
import 'features/ai_models/domain/usecases/fetch_model_by_id.dart';
import 'features/ai_models/presentation/bloc/ai_models/ai_models_bloc.dart';
import 'features/ai_models/presentation/bloc/model_detail/model_detail_bloc.dart';
import 'features/comparison/presentation/bloc/comparison/comparison_bloc.dart';
import 'features/favorites/data/data_source/favorites_data_source.dart';
import 'features/favorites/data/data_source/favorites_data_source_firebase_imp.dart';
import 'features/favorites/data/data_source/favorites_data_source_local_imp.dart';
import 'features/favorites/data/repository/favorites_repository_imp.dart';
import 'features/favorites/domain/repository/favorites_repository.dart';
import 'features/favorites/domain/usecases/fetch_favorites.dart';
import 'features/favorites/domain/usecases/toggle_favorite.dart';
import 'features/favorites/domain/usecases/check_is_favorite.dart';
import 'features/favorites/presentation/bloc/favorites/favorites_bloc.dart';
import 'features/notifications/data/data_source/notifications_data_source.dart';
import 'features/notifications/data/data_source/notifications_data_source_imp.dart';
import 'features/notifications/data/repository/notifications_repository_imp.dart';
import 'features/notifications/domain/repository/notifications_repository.dart';
import 'features/notifications/domain/usecases/get_fcm_token.dart';
import 'features/notifications/domain/usecases/get_local_notifications.dart';
import 'features/notifications/domain/usecases/request_notification_permission.dart';
import 'features/notifications/presentation/bloc/notifications/notifications_bloc.dart';
import 'features/notifications/presentation/bloc/deep_link/deep_link_bloc.dart';
import 'features/chat/data/data_source/chat_data_source.dart';
import 'features/chat/data/data_source/chat_data_source_openai_imp.dart';
import 'features/chat/data/repository/chat_repository_imp.dart';
import 'features/chat/domain/repository/chat_repository.dart';
import 'features/chat/domain/usecases/send_chat_message.dart';
import 'features/chat/presentation/bloc/chat/chat_bloc.dart';
import 'features/news/data/data_source/news_data_source.dart';
import 'features/news/data/data_source/news_data_source_api_imp.dart';
import 'features/news/data/repository/news_repository_imp.dart';
import 'features/news/domain/repository/news_repository.dart';
import 'features/news/domain/usecases/fetch_ai_news.dart';
import 'features/news/presentation/bloc/news/news_bloc.dart';

final GetIt locator = GetIt.instance;

Future<void> setupDI(Environment environment) async {
  locator.registerFactory(() => Logger());
  locator.registerSingleton(NetworkService());

  // Auth
  locator.registerLazySingleton<FirebaseAuth>(
    () => FirebaseAuth.instance,
  );
  locator.registerFactory<AuthDataSource>(
    () => AuthDataSourceFirebaseImp(firebaseAuth: locator.get()),
  );
  locator.registerFactory<AuthRepository>(
    () => AuthRepositoryImp(authDataSource: locator.get()),
  );
  locator.registerFactory(() => SignInAnonymously(authRepository: locator.get()));
  locator.registerFactory(() => CheckAuthStatus(authRepository: locator.get()));
  locator.registerFactory(() => GetCurrentUser(authRepository: locator.get()));
  locator.registerFactory(
    () => AuthBloc(
      signInAnonymously: locator.get(),
      checkAuthStatus: locator.get(),
      getCurrentUser: locator.get(),
    ),
  );

  // AI Models
  locator.registerLazySingleton<FirebaseDatabase>(
    () => FirebaseDatabase.instance,
  );
  locator.registerFactory<AiModelDataSource>(
    () => AiModelDataSourceFirebaseImp(firebaseDatabase: locator.get()),
  );
  locator.registerSingleton<AiModelLocalDataSource>(
    AiModelLocalDataSourceHiveImp(),
  );
  locator.registerFactory<AiModelRepository>(
    () => AiModelRepositoryImp(
      aiModelDataSource: locator.get(),
      localDataSource: locator.get(),
      networkService: locator.get(),
    ),
  );
  locator.registerFactory(() => FetchAllModels(aiModelRepository: locator.get()));
  locator.registerFactory(() => FetchModelById(aiModelRepository: locator.get()));
  locator.registerFactory(() => AiModelsBloc(fetchAllModels: locator.get()));
  locator.registerFactory(() => ModelDetailBloc(fetchModelById: locator.get()));

  // Favorites
  locator.registerFactory<FavoritesDataSource>(
    () => FavoritesDataSourceLocalImp(),
    instanceName: 'favorites_local',
  );
  locator.registerFactory<FavoritesDataSource>(
    () => FavoritesDataSourceFirebaseImp(),
    instanceName: 'favorites_remote',
  );
  locator.registerFactory<FavoritesRepository>(
    () => FavoritesRepositoryImp(
      localDataSource:
          locator.get<FavoritesDataSource>(instanceName: 'favorites_local'),
      remoteDataSource:
          locator.get<FavoritesDataSource>(instanceName: 'favorites_remote'),
    ),
  );
  locator.registerFactory(
    () => FetchFavorites(favoritesRepository: locator.get()),
  );
  locator.registerFactory(
    () => ToggleFavorite(favoritesRepository: locator.get()),
  );
  locator.registerFactory(
    () => CheckIsFavorite(favoritesRepository: locator.get()),
  );
  locator.registerFactory(
    () => FavoritesBloc(
      fetchFavorites: locator.get(),
      toggleFavorite: locator.get(),
    ),
  );

  locator.registerFactory(() => ComparisonBloc());

  // Notifications
  locator.registerFactory<NotificationsDataSource>(() => NotificationsDataSourceImp());
  locator.registerFactory<NotificationsRepository>(
    () => NotificationsRepositoryImp(locator.get()),
  );
  locator.registerFactory(() => GetFCMToken(locator.get()));
  locator.registerFactory(() => RequestNotificationPermission(locator.get()));
  locator.registerFactory(() => GetLocalNotifications(locator.get()));
  locator.registerFactory(
    () => NotificationsBloc(
      getFCMToken: locator.get(),
      requestPermission: locator.get(),
      getLocalNotifications: locator.get(),
      notificationsDataSource: locator.get(),
    ),
  );

  locator.registerFactory(() => DeepLinkBloc());

  // Chat
  locator.registerFactory<ChatDataSource>(() => ChatDataSourceOpenAiImp());
  locator.registerFactory<ChatRepository>(() => ChatRepositoryImp(locator.get()));
  locator.registerFactory(() => SendChatMessage(locator.get()));
  locator.registerFactory(() => ChatBloc(sendChatMessage: locator.get()));

  // News
  locator.registerFactory<NewsDataSource>(() => NewsDataSourceApiImp());
  locator.registerFactory<NewsRepository>(() => NewsRepositoryImp(locator.get()));
  locator.registerFactory(() => FetchAiNews(locator.get()));
  locator.registerFactory(() => NewsBloc(fetchAiNews: locator.get()));

  AppLogger.info(
    'DI ready: Logger, NetworkService, FirebaseAuth, FirebaseDatabase, AuthBloc, AiModelsBloc, ModelDetailBloc',
  );
}

