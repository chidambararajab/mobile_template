import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:mobile_template/core/constants/api_constants.dart';
import 'package:mobile_template/core/network/api_client.dart';
import 'package:mobile_template/features/add_todo/presentation/bloc/add_todo_bloc.dart';
import 'package:mobile_template/features/todo/data/datasources/todo_remote_datasource.dart';
import 'package:mobile_template/features/todo/data/repositories/todo_repository_impl.dart';
import 'package:mobile_template/features/todo/domain/repositories/todo_repository.dart';
import 'package:mobile_template/features/todo/domain/usecases/add_todo_usecase.dart';
import 'package:mobile_template/features/todo/domain/usecases/get_todos_usecase.dart';
import 'package:mobile_template/features/todo/presentation/bloc/todo_bloc.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // Core
  sl.registerLazySingleton<Logger>(() => Logger(
        printer: PrettyPrinter(
          methodCount: 0,
          errorMethodCount: 5,
          lineLength: 50,
          colors: true,
          printEmojis: true,
        ),
      ));

  sl.registerLazySingleton<ApiClient>(
    () => ApiClient(
      baseUrl: ApiConstants.baseUrl,
      logger: sl(),
    ),
  );

  // Data Sources
  sl.registerLazySingleton<TodoRemoteDataSource>(
    () => TodoRemoteDataSourceImpl(apiClient: sl()),
  );

  // Repositories
  sl.registerLazySingleton<TodoRepository>(
    () => TodoRepositoryImpl(remoteDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetTodosUseCase(sl()));
  sl.registerLazySingleton(() => AddTodoUseCase(sl()));

  // BLoCs
  sl.registerFactory(() => TodoBloc(getTodosUseCase: sl()));
  sl.registerFactory(() => AddTodoBloc(addTodoUseCase: sl()));
}
