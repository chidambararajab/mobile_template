import 'package:json_annotation/json_annotation.dart';
import 'package:mobile_template/features/todo/domain/entities/todo_entity.dart';

part 'todo_model.g.dart';

@JsonSerializable()
class TodoModel extends TodoEntity {
  const TodoModel({
    required super.id,
    required super.todo,
    required super.completed,
    required super.userId,
  });

  factory TodoModel.fromJson(Map<String, dynamic> json) =>
      _$TodoModelFromJson(json);

  Map<String, dynamic> toJson() => _$TodoModelToJson(this);

  TodoEntity toEntity() {
    return TodoEntity(
      id: id,
      todo: todo,
      completed: completed,
      userId: userId,
    );
  }
}
