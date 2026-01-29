import 'package:nitya_karya/features/todos/domain/entities/todo.dart';

abstract class TodoRepository {
  /// Returns all todos for today
  Future<List<Todo>> getTodos();

  /// Save the entire list
  Future<void> saveTodos(List<Todo> todos);
}