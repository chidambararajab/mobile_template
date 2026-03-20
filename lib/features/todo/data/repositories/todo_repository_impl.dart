import 'package:dartz/dartz.dart';
import 'package:mobile_template/core/error/exceptions.dart';
import 'package:mobile_template/core/error/failures.dart';
import 'package:mobile_template/features/todo/data/datasources/todo_remote_datasource.dart';
import 'package:mobile_template/features/todo/domain/entities/todo_entity.dart';
import 'package:mobile_template/features/todo/domain/repositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoRemoteDataSource remoteDataSource;

  TodoRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<TodoEntity>>> getTodos({
    required int limit,
    required int skip,
  }) async {
    try {
      final todos = await remoteDataSource.getTodos(
        limit: limit,
        skip: skip,
      );
      return Right(todos.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, TodoEntity>> addTodo({
    required String todo,
    required bool completed,
    required int userId,
  }) async {
    try {
      final todoModel = await remoteDataSource.addTodo(
        todo: todo,
        completed: completed,
        userId: userId,
      );
      return Right(todoModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
