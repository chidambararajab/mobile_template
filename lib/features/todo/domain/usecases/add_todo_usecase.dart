import 'package:dartz/dartz.dart';
import 'package:mobile_template/core/error/failures.dart';
import 'package:mobile_template/features/todo/domain/entities/todo_entity.dart';
import 'package:mobile_template/features/todo/domain/repositories/todo_repository.dart';

class AddTodoUseCase {
  final TodoRepository repository;

  AddTodoUseCase(this.repository);

  Future<Either<Failure, TodoEntity>> call({
    required String todo,
    required bool completed,
    required int userId,
  }) async {
    return await repository.addTodo(
      todo: todo,
      completed: completed,
      userId: userId,
    );
  }
}
