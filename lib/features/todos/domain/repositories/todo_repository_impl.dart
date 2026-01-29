import 'package:nitya_karya/features/todos/domain/repositories/todo_repository.dart';

import '../../data/datasources/todo_local_data_source.dart';
import '../../data/models/todo_model.dart';
import '../entities/todo.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoLocalDataSource localDataSource;

  TodoRepositoryImpl({
    required this.localDataSource,
  });

  @override
  Future<List<Todo>> getTodos() async {
    final models = await localDataSource.getTodos();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> saveTodos(List<Todo> todos) async {
    final models =
    todos.map((t) => TodoModel.fromEntity(t)).toList();
    await localDataSource.saveTodos(models);
  }
}