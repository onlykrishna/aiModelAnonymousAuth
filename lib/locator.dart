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
import 'features/ai_models/data/repository/ai_model_repository_imp.dart';
import 'features/ai_models/domain/repository/ai_model_repository.dart';
import 'features/ai_models/domain/usecases/fetch_all_models.dart';
import 'features/ai_models/domain/usecases/fetch_model_by_id.dart';
import 'features/ai_models/presentation/bloc/ai_models/ai_models_bloc.dart';
import 'features/ai_models/presentation/bloc/model_detail/model_detail_bloc.dart';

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
  locator.registerFactory<AiModelRepository>(
    () => AiModelRepositoryImp(aiModelDataSource: locator.get()),
  );
  locator.registerFactory(() => FetchAllModels(aiModelRepository: locator.get()));
  locator.registerFactory(() => FetchModelById(aiModelRepository: locator.get()));
  locator.registerFactory(() => AiModelsBloc(fetchAllModels: locator.get()));
  locator.registerFactory(() => ModelDetailBloc(fetchModelById: locator.get()));

  AppLogger.log(
    'DI ready: Logger, NetworkService, FirebaseAuth, FirebaseDatabase, AuthBloc, AiModelsBloc, ModelDetailBloc',
    logType: LogType.info,
  );
}

