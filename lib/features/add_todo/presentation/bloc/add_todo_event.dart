import 'package:equatable/equatable.dart';

abstract class AddTodoEvent extends Equatable {
  const AddTodoEvent();

  @override
  List<Object> get props => [];
}

class SubmitTodoEvent extends AddTodoEvent {
  final String todo;
  final bool completed;
  final int userId;

  const SubmitTodoEvent({
    required this.todo,
    required this.completed,
    required this.userId,
  });

  @override
  List<Object> get props => [todo, completed, userId];
}
