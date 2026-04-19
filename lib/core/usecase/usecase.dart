import 'package:ai_explorer/core/error_handling/typedef.dart';

abstract interface class UseCase<ReturnType, Params> {
  ResultFuture<ReturnType> call(Params params);
}

