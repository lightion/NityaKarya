import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nitya_karya/features/todos/domain/usecases/get_todos_usecase.dart';
import 'package:nitya_karya/features/todos/domain/usecases/save_todos_usecase.dart';
import 'package:nitya_karya/features/todos/presentation/bloc/todo_list_event.dart';
import 'package:nitya_karya/features/todos/presentation/bloc/todo_list_state.dart';

import '../../domain/entities/todo.dart';

class TodoListBloc extends Bloc<TodoListEvent, TodoListState> {
  final GetTodosUsecase _getTodosUsecase;
  final SaveTodosUsecase _saveTodosUsecase;

  TodoListBloc({required getTodosUsecase, required saveTodosUsecase})
    : _getTodosUsecase = getTodosUsecase,
      _saveTodosUsecase = saveTodosUsecase,
      super(const TodoListState.initial()) {
    on<TodoListStarted>(_onStarted);
    on<TodoAdded>(_onAdded);
    on<TodoToggled>(_onToggled);
    on<TodoDelete>(_onDeleted);
  }

  Future<void> _onStarted(
    TodoListStarted event,
    Emitter<TodoListState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final todos = await _getTodosUsecase();
      emit(state.copyWith(isLoading: false, todos: todos));
    } catch (_) {
      emit(
        state.copyWith(isLoading: false, errorMessage: "Failed to load todos"),
      );
    }
  }

  Future<void> _onAdded(TodoAdded event, Emitter<TodoListState> emit) async {
    if (event.title.trim().isEmpty) return;
    final newTodo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: event.title.trim(),
      createdAt: DateTime.now(),
    );

    final updated = List<Todo>.from(state.todos)..insert(0, newTodo);

    await _saveAndEmit(updated, emit);
  }

  Future<void> _onToggled(
    TodoToggled event,
    Emitter<TodoListState> emit,
  ) async {
    final updated = state.todos
        .map((t) => t.id == event.id ? t.copyWith(isDone: !t.isDone) : t)
        .toList();
    await _saveAndEmit(updated, emit);
  }

  Future<void> _onDeleted(TodoDelete event, Emitter<TodoListState> emit) async {
    final updated = state.todos.where((t) => t.id != event.id).toList();
    await _saveAndEmit(updated, emit);
  }

  Future<void> _saveAndEmit(
    List<Todo> updated,
    Emitter<TodoListState> emit,
  ) async {
    emit(state.copyWith(todos: updated, errorMessage: null));
    try {
      await _saveTodosUsecase(updated);
    } catch (_) {
      emit(
        state.copyWith(todos: updated, errorMessage: "Failed to save todos"),
      );
    }
  }
}
