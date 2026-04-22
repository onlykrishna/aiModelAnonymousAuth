import 'package:ai_explorer/core/error_handling/failure.dart';
import 'package:ai_explorer/features/ai_models/domain/model/ai_model_model.dart';
import 'package:ai_explorer/features/ai_models/domain/usecases/fetch_all_models.dart';
import 'package:ai_explorer/features/ai_models/presentation/bloc/ai_models/ai_models_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockFetchAllModels extends Mock implements FetchAllModels {}

class FakeFetchAllModelsParams extends Fake implements FetchAllModelsParams {}

void main() {
  late AiModelsBloc bloc;
  late MockFetchAllModels mockFetchAllModels;

  setUpAll(() {
    registerFallbackValue(FakeFetchAllModelsParams());
  });

  setUp(() {
    mockFetchAllModels = MockFetchAllModels();
    bloc = AiModelsBloc(fetchAllModels: mockFetchAllModels);
  });

  const tModel = AiModelModel(
      id: "1", name: "GPT-4", company: "OpenAI", category: "LLM",
      tagline: "", description: "", logoUrl: "", accentColorHex: "",
      pros: [], cons: [], useCases: [], howItWorks: "",
      implementationGuide: "", apiEndpoint: "", pricing: "", releaseDate: "",
      isPopular: true,
      playgroundUrl: "",
      documentationUrl: "",
  );

  group('AiModelsBloc', () {
    blocTest<AiModelsBloc, AiModelsState>(
      'emits [AiModelsLoading, AiModelsLoaded] on success',
      build: () {
        when(() => mockFetchAllModels(any()))
            .thenAnswer((_) async => const Right([tModel]));
        return bloc;
      },
      act: (bloc) => bloc.add(FetchAllModelsEvent()),
      expect: () => [
        isA<AiModelsLoadingState>(),
        isA<AiModelsLoadedState>(),
      ],
    );

    blocTest<AiModelsBloc, AiModelsState>(
      'emits [AiModelsLoading, AiModelsError] on failure',
      build: () {
        when(() => mockFetchAllModels(any()))
            .thenAnswer((_) async => const Left(ServerFailure(message: 'Error')));
        return bloc;
      },
      act: (bloc) => bloc.add(FetchAllModelsEvent()),
      expect: () => [
        isA<AiModelsLoadingState>(),
        isA<AiModelsErrorState>(),
      ],
    );

    blocTest<AiModelsBloc, AiModelsState>(
      'emits [AiModelsLoading, AiModelsEmpty] when list is empty',
      build: () {
        when(() => mockFetchAllModels(any()))
            .thenAnswer((_) async => const Right([]));
        return bloc;
      },
      act: (bloc) => bloc.add(FetchAllModelsEvent()),
      expect: () => [
        isA<AiModelsLoadingState>(),
        isA<AiModelsEmptyState>(),
      ],
    );

    test('FilterModelsByCategoryEvent correctly filters without async calls', () async {
      when(() => mockFetchAllModels(any())).thenAnswer((_) async => const Right([tModel]));
      
      bloc.add(FetchAllModelsEvent());
      await Future.delayed(Duration.zero); 
      
      bloc.add(FilterModelsByCategoryEvent('Vision')); 
      await Future.delayed(Duration.zero);
      
      final state = bloc.state;
      expect(state, isA<AiModelsLoadedState>());
      expect((state as AiModelsLoadedState).filtered.isEmpty, true);
    });
  });
}
