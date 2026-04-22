import 'package:ai_explorer/core/error_handling/exceptions.dart';
import 'package:ai_explorer/core/error_handling/failure.dart';
import 'package:ai_explorer/core/network_manager/network_service.dart';
import 'package:ai_explorer/features/ai_models/data/data_source/ai_model_data_source.dart';
import 'package:ai_explorer/features/ai_models/data/data_source/ai_model_local_data_source.dart';
import 'package:ai_explorer/features/ai_models/data/entity/ai_model_entity.dart';
import 'package:ai_explorer/features/ai_models/data/repository/ai_model_repository_imp.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAiModelDataSource extends Mock implements AiModelDataSource {}
class MockAiModelLocalDataSource extends Mock implements AiModelLocalDataSource {}
class MockNetworkService extends Mock implements NetworkService {}

void main() {
  late AiModelRepositoryImp repository;
  late MockAiModelDataSource mockRemote;
  late MockAiModelLocalDataSource mockLocal;
  late MockNetworkService mockNetwork;

  setUp(() {
    mockRemote = MockAiModelDataSource();
    mockLocal = MockAiModelLocalDataSource();
    mockNetwork = MockNetworkService();
    repository = AiModelRepositoryImp(
      aiModelDataSource: mockRemote,
      localDataSource: mockLocal,
      networkService: mockNetwork,
    );
  });

  const tEntity = AiModelEntity(
    id: "1", name: "GPT-4", company: "OpenAI", category: "LLM", tagline: "",
    description: "", logoUrl: "", accentColorHex: "", pros: [], cons: [],
    useCases: [], howItWorks: "", implementationGuide: "", apiEndpoint: "",
    pricing: "", releaseDate: "", isPopular: true,
    playgroundUrl: "", documentationUrl: "",
  );
  
  group('fetchAllModels', () {
    test('when online, fetches remote and caches result', () async {
      when(() => mockNetwork.doWeHaveNetwork()).thenAnswer((_) async => true);
      when(() => mockRemote.fetchAllModels()).thenAnswer((_) async => [tEntity]);
      when(() => mockLocal.cacheModels([tEntity])).thenAnswer((_) async => Future<void>.value());

      final result = await repository.fetchAllModels();

      expect(result.isRight(), true);
      verify(() => mockNetwork.doWeHaveNetwork()).called(1);
      verify(() => mockRemote.fetchAllModels()).called(1);
      verify(() => mockLocal.cacheModels([tEntity])).called(1);
    });

    test('when offline, falls back to local cache', () async {
      when(() => mockNetwork.doWeHaveNetwork()).thenAnswer((_) async => false);
      when(() => mockLocal.getCachedModels()).thenAnswer((_) async => [tEntity]);

      final result = await repository.fetchAllModels();

      expect(result.isRight(), true);
      verify(() => mockNetwork.doWeHaveNetwork()).called(1);
      verify(() => mockLocal.getCachedModels()).called(1);
      verifyNever(() => mockRemote.fetchAllModels());
    });

    test('when both fail, returns Left(CacheFailure)', () async {
      when(() => mockNetwork.doWeHaveNetwork()).thenAnswer((_) async => false);
      when(() => mockLocal.getCachedModels()).thenThrow(const CacheException(message: 'Empty cache'));

      final result = await repository.fetchAllModels();

      expect(result, const Left(CacheFailure(message: 'Empty cache')));
    });
  });
}
