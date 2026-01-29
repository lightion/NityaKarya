import 'package:equatable/equatable.dart';

abstract class TodoListEvent extends Equatable {
  const TodoListEvent();

  @override
  List<Object?> get props => [];
}

/// Load Todos from storage when screen starts
class TodoListStarted extends TodoListEvent {
  const TodoListStarted();
}

/// Add a new to do with the given title
class TodoAdded extends TodoListEvent {
  final String title;

  const TodoAdded({required this.title});

  @override
  List<Object?> get props => [title];
}

/// Toggle completion of a to do by id
class TodoToggled extends TodoListEvent {
  final String id;

  const TodoToggled({required this.id});

  @override
  List<Object?> get props => [id];
}

/// Delete a task by id
class TodoDelete extends TodoListEvent {
  final String id;

  const TodoDelete({required this.id});

  @override
  List<Object?> get props => [id];
}
