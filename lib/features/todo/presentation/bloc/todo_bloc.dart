import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_template/features/todo/domain/usecases/get_todos_usecase.dart';
import 'package:mobile_template/features/todo/presentation/bloc/todo_event.dart';
import 'package:mobile_template/features/todo/presentation/bloc/todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final GetTodosUseCase getTodosUseCase;

  TodoBloc({required this.getTodosUseCase}) : super(TodoInitial()) {
    on<LoadTodosEvent>(_onLoadTodos);
  }

  Future<void> _onLoadTodos(
    LoadTodosEvent event,
    Emitter<TodoState> emit,
  ) async {
    emit(TodoLoading());

    final result = await getTodosUseCase(
      limit: event.limit,
      skip: event.skip,
    );

    result.fold(
      (failure) => emit(TodoError(failure.message)),
      (todos) => emit(TodoLoaded(todos)),
    );
  }
}
