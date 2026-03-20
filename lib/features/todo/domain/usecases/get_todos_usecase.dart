import 'package:dartz/dartz.dart';
import 'package:mobile_template/core/error/failures.dart';
import 'package:mobile_template/features/todo/domain/entities/todo_entity.dart';
import 'package:mobile_template/features/todo/domain/repositories/todo_repository.dart';

class GetTodosUseCase {
  final TodoRepository repository;

  GetTodosUseCase(this.repository);

  Future<Either<Failure, List<TodoEntity>>> call({
    required int limit,
    required int skip,
  }) async {
    return await repository.getTodos(limit: limit, skip: skip);
  }
}
