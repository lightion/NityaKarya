import 'package:nitya_karya/features/todos/domain/entities/todo.dart';

class TodoModel {
  final String id;
  final String title;
  final bool isDone;
  final DateTime createdAt;

  const TodoModel({
    required this.id,
    required this.title,
    this.isDone = false,
    required this.createdAt,
  });

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'] as String,
      title: json['title'] as String,
      isDone: json['isDone'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory TodoModel.fromEntity(Todo todo) {
    return TodoModel(
      id: todo.id,
      title: todo.title,
      isDone: todo.isDone,
      createdAt: todo.createdAt,
    );
  }

  Todo toEntity() {
    return Todo(
      id: id,
      title: title,
      isDone: isDone,
      createdAt: createdAt,
    );
  }
}
