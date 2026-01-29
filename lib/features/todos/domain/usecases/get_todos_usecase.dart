import 'package:nitya_karya/features/todos/domain/entities/todo.dart';
import 'package:nitya_karya/features/todos/domain/repositories/todo_repository.dart';

class GetTodosUsecase {
  final TodoRepository repository;
  GetTodosUsecase(this.repository);

  Future<List<Todo>> call() {
    return repository.getTodos();
  }
}