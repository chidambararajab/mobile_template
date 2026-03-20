import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_template/features/add_todo/presentation/bloc/add_todo_event.dart';
import 'package:mobile_template/features/add_todo/presentation/bloc/add_todo_state.dart';
import 'package:mobile_template/features/todo/domain/usecases/add_todo_usecase.dart';

class AddTodoBloc extends Bloc<AddTodoEvent, AddTodoState> {
  final AddTodoUseCase addTodoUseCase;

  AddTodoBloc({required this.addTodoUseCase}) : super(AddTodoInitial()) {
    on<SubmitTodoEvent>(_onSubmitTodo);
  }

  Future<void> _onSubmitTodo(
    SubmitTodoEvent event,
    Emitter<AddTodoState> emit,
  ) async {
    emit(AddTodoLoading());

    final result = await addTodoUseCase(
      todo: event.todo,
      completed: event.completed,
      userId: event.userId,
    );

    result.fold(
      (failure) => emit(AddTodoError(failure.message)),
      (todo) => emit(AddTodoSuccess(todo)),
    );
  }
}
