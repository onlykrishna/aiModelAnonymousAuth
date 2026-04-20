import 'package:ai_explorer/core/error_handling/exceptions.dart';
import 'package:ai_explorer/core/error_handling/failure.dart';
import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:dartz/dartz.dart';
import '../../domain/repository/favorites_repository.dart';
import '../data_source/favorites_data_source.dart';

class FavoritesRepositoryImp implements FavoritesRepository {
  final FavoritesDataSource localDataSource;
  final FavoritesDataSource remoteDataSource;

  const FavoritesRepositoryImp({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  ResultFuture<List<String>> fetchFavoriteIds(String userId) async {
    try {
      // 1. Return local immediately
      final localIds = await localDataSource.fetchFavoriteIds(userId);

      // 2. Merge with remote in background (fire-and-forget)
      remoteDataSource.fetchFavoriteIds(userId).then((remoteIds) async {
        // merge: union of local + remote
        for (final id in remoteIds) {
          final isLocal = await localDataSource.isFavorite(userId: userId, modelId: id);
          if (!isLocal) {
            await localDataSource.toggleFavorite(userId: userId, modelId: id);
          }
        }
      }).catchError((_) {});

      return right(localIds);
    } on ServerException catch (e) {
      return left(ServerFailure(message: e.message));
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }

  @override
  ResultFuture<bool> isFavorite({required String userId, required String modelId}) async {
    try {
      final result = await localDataSource.isFavorite(userId: userId, modelId: modelId);
      return right(result);
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }

  @override
  ResultFuture<bool> toggleFavorite({required String userId, required String modelId}) async {
    try {
      // 1. Update local immediately
      final isNowFavorite = await localDataSource.toggleFavorite(userId: userId, modelId: modelId);

      // 2. Sync to Firebase in background
      remoteDataSource
          .toggleFavorite(userId: userId, modelId: modelId)
          .catchError((_) => false); // ignore background error

      return right(isNowFavorite);
    } on ServerException catch (e) {
      return left(ServerFailure(message: e.message));
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }
}
