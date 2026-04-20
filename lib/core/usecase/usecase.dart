import 'package:ai_explorer/core/error_handling/typedef.dart';

abstract interface class UseCase<Type, Params> {
  ResultFuture<Type> call(Params params);
}

class NoParams {
  const NoParams();
}
