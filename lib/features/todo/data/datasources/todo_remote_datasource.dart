import 'package:dio/dio.dart';
import 'package:mobile_template/core/constants/api_constants.dart';
import 'package:mobile_template/core/error/exceptions.dart';
import 'package:mobile_template/core/network/api_client.dart';
import 'package:mobile_template/features/todo/data/models/todo_model.dart';
import 'package:mobile_template/features/todo/data/models/todo_response_model.dart';

abstract class TodoRemoteDataSource {
  Future<List<TodoModel>> getTodos({
    required int limit,
    required int skip,
  });

  Future<TodoModel> addTodo({
    required String todo,
    required bool completed,
    required int userId,
  });
}

class TodoRemoteDataSourceImpl implements TodoRemoteDataSource {
  final ApiClient apiClient;

  TodoRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<TodoModel>> getTodos({
    required int limit,
    required int skip,
  }) async {
    try {
      final response = await apiClient.get(
        ApiConstants.getTodos,
        queryParameters: {
          'limit': limit,
          'skip': skip,
        },
      );

      if (response.statusCode == 200) {
        final todoResponse = TodoResponseModel.fromJson(response.data);
        return todoResponse.todos;
      } else {
        throw ServerException(
          'Failed to fetch todos: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw NetworkException('Connection timeout');
      } else if (e.type == DioExceptionType.connectionError) {
        throw NetworkException('No internet connection');
      } else {
        throw ServerException(e.message ?? 'Unknown error occurred');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<TodoModel> addTodo({
    required String todo,
    required bool completed,
    required int userId,
  }) async {
    try {
      final response = await apiClient.post(
        ApiConstants.addTodo,
        data: {
          'todo': todo,
          'completed': completed,
          'userId': userId,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return TodoModel.fromJson(response.data);
      } else {
        throw ServerException(
          'Failed to add todo: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw NetworkException('Connection timeout');
      } else if (e.type == DioExceptionType.connectionError) {
        throw NetworkException('No internet connection');
      } else {
        throw ServerException(e.message ?? 'Unknown error occurred');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }
}
