import 'package:equatable/equatable.dart';
import 'package:mobile_template/features/todo/domain/entities/todo_entity.dart';

abstract class AddTodoState extends Equatable {
  const AddTodoState();

  @override
  List<Object> get props => [];
}

class AddTodoInitial extends AddTodoState {}

class AddTodoLoading extends AddTodoState {}

class AddTodoSuccess extends AddTodoState {
  final TodoEntity todo;

  const AddTodoSuccess(this.todo);

  @override
  List<Object> get props => [todo];
}

class AddTodoError extends AddTodoState {
  final String message;

  const AddTodoError(this.message);

  @override
  List<Object> get props => [message];
}
