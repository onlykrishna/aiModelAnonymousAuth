import 'package:ai_explorer/core/error_handling/failure.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';
import 'package:ai_explorer/features/ai_models/domain/model/ai_model_model.dart';
import 'package:ai_explorer/features/ai_models/domain/repository/ai_model_repository.dart';
import 'package:ai_explorer/features/ai_models/domain/usecases/fetch_all_models.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAiModelRepository extends Mock implements AiModelRepository {}

void main() {
  late FetchAllModels usecase;
  late MockAiModelRepository mockRepository;

  setUp(() {
    mockRepository = MockAiModelRepository();
    usecase = FetchAllModels(aiModelRepository: mockRepository);
  });

  final tModels = [
    const AiModelModel(
      id: "1", name: "GPT-4", company: "OpenAI", category: "LLM",
      tagline: "", description: "", logoUrl: "", accentColorHex: "",
      pros: [], cons: [], useCases: [], howItWorks: "",
      implementationGuide: "", apiEndpoint: "", pricing: "", releaseDate: "",
      isPopular: true,
      playgroundUrl: "",
      documentationUrl: "",
    )
  ];

  test('should return Right(models) when the repository succeeds', () async {
    when(() => mockRepository.fetchAllModels())
        .thenAnswer((_) async => Right(tModels));

    final result = await usecase(const FetchAllModelsParams());

    expect(result, Right(tModels));
    verify(() => mockRepository.fetchAllModels()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return Left(ServerFailure) when the repository fails', () async {
    when(() => mockRepository.fetchAllModels())
        .thenAnswer((_) async => const Left(ServerFailure(message: 'Server Error Occurred')));

    final result = await usecase(const FetchAllModelsParams());

    expect(result, const Left(ServerFailure(message: 'Server Error Occurred')));
    verify(() => mockRepository.fetchAllModels()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
