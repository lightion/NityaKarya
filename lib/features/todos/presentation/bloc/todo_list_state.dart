import 'package:equatable/equatable.dart';
import 'package:nitya_karya/features/todos/domain/entities/todo.dart';

class TodoListState extends Equatable {
  final List<Todo> todos;
  final bool isLoading;
  final String? errorMessage;

  const TodoListState({
    required this.todos,
    required this.isLoading,
    this.errorMessage,
  });

  const TodoListState.initial()
    : todos = const [],
      isLoading = false,
      errorMessage = null;

  TodoListState copyWith({
    List<Todo>? todos,
    bool? isLoading,
    String? errorMessage,
  }) {
    return TodoListState(
      todos: todos ?? this.todos,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [todos, isLoading, errorMessage];
}
