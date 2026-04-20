import 'dart:async';
import 'package:dartz/dartz.dart';

import 'failure.dart';

typedef ResultFuture<T> = Future<Either<Failure, T>>;
typedef ResultStream<T> = Stream<Either<Failure, T>>;
