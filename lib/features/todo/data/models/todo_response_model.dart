import 'package:json_annotation/json_annotation.dart';
import 'package:mobile_template/features/todo/data/models/todo_model.dart';

part 'todo_response_model.g.dart';

@JsonSerializable()
class TodoResponseModel {
  final List<TodoModel> todos;
  final int? total;
  final int? skip;
  final int? limit;

  const TodoResponseModel({
    required this.todos,
    this.total,
    this.skip,
    this.limit,
  });

  factory TodoResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TodoResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$TodoResponseModelToJson(this);
}
