import 'package:dartz/dartz.dart';
import 'package:mobile_template/core/error/failures.dart';
import 'package:mobile_template/features/todo/domain/entities/todo_entity.dart';

abstract class TodoRepository {
  Future<Either<Failure, List<TodoEntity>>> getTodos({
    required int limit,
    required int skip,
  });

  Future<Either<Failure, TodoEntity>> addTodo({
    required String todo,
    required bool completed,
    required int userId,
  });
}
