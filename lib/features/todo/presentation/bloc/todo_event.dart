import 'package:equatable/equatable.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object> get props => [];
}

class LoadTodosEvent extends TodoEvent {
  final int limit;
  final int skip;

  const LoadTodosEvent({
    required this.limit,
    required this.skip,
  });

  @override
  List<Object> get props => [limit, skip];
}
