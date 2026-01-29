import 'package:nitya_karya/features/todos/domain/repositories/todo_repository.dart';

import '../entities/todo.dart';

class SaveTodosUsecase {
  TodoRepository repository;

  SaveTodosUsecase(this.repository);

  Future<void> call(List<Todo> todos) {
    return repository.saveTodos(todos);
  }
}