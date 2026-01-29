import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/todo_model.dart';

abstract class TodoLocalDataSource {
  /// Returns all stored todos. Empty list if none.
  Future<List<TodoModel>> getTodos();

  /// Persists the entire list of todos.
  Future<void> saveTodos(List<TodoModel> todos);
}

class TodoLocalDataSourceImpl implements TodoLocalDataSource {
  static const _kTodosKey = 'CACHED_TODOS';

  final SharedPreferences sharedPreferences;

  TodoLocalDataSourceImpl({
    required this.sharedPreferences,
  });

  @override
  Future<List<TodoModel>> getTodos() async {
    final jsonString = sharedPreferences.getString(_kTodosKey);
    if (jsonString == null || jsonString.isEmpty) {
      return [];
    }

    try {
      final decoded = json.decode(jsonString) as List<dynamic>;
      return decoded
          .map((item) =>
          TodoModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // In a real app you may want to log this or clear corrupted data.
      return [];
    }
  }

  @override
  Future<void> saveTodos(List<TodoModel> todos) async {
    final listJson =
    todos.map((todo) => todo.toJson()).toList();
    final jsonString = json.encode(listJson);

    await sharedPreferences.setString(_kTodosKey, jsonString);
  }
}
