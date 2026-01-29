import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nitya_karya/features/todos/presentation/bloc/todo_list_bloc.dart';
import 'package:nitya_karya/features/todos/presentation/bloc/todo_list_event.dart';
import 'package:nitya_karya/features/todos/presentation/bloc/todo_list_state.dart';

import '../../domain/entities/todo.dart';

class TodoHomePage extends StatefulWidget {
  const TodoHomePage({super.key});

  @override
  State<TodoHomePage> createState() => _TodoHomePageState();
}

class _TodoHomePageState extends State<TodoHomePage> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onAddPressed(BuildContext context) {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    context.read<TodoListBloc>().add(TodoAdded(title: text));
    _controller.clear();
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("NityaKarya")),
      body: SafeArea(
        child: BlocListener<TodoListBloc, TodoListState>(
          listenWhen: (previous, current) =>
              previous.errorMessage != current.errorMessage &&
              current.errorMessage != null,
          listener: (context, state) {
            final message = state.errorMessage;
            if (message != null && message.isNotEmpty) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text(message)));
            }
          },
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        focusNode: _focusNode,
                        decoration: const InputDecoration(
                          hintText: "Add a task...",
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (_) => _onAddPressed(context),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: () => _onAddPressed(context),
                      icon: const Icon(Icons.add),
                      label: Text("Add"),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: BlocBuilder<TodoListBloc, TodoListState>(
                  builder: (context, state) {
                    if (state.isLoading && state.todos.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state.todos.isEmpty) {
                      return const Center(
                        child: Text(
                          "No Tasks Yet. \nAdd your first one!",
                          textAlign: TextAlign.center,
                        ),
                      );
                    }

                    return Stack(
                      children: [
                        _TodoListView(todos: state.todos),
                        if (state.isLoading)
                          const Align(
                            alignment: Alignment.topCenter,
                            child: LinearProgressIndicator(),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TodoListView extends StatelessWidget {
  final List<Todo> todos;

  const _TodoListView({required this.todos});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 16),
      itemBuilder: (context, index) {
        final todo = todos[index];
        return Dismissible(
          key: ValueKey(todo.id),
          background: Container(
            color: Colors.red.withAlpha(1),
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: const Icon(Icons.delete, color: Colors.red),
          ),
          secondaryBackground: Container(
            color: Colors.red.withAlpha(1),
            alignment: Alignment.centerRight,
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: const Icon(Icons.delete, color: Colors.red),
          ),
          onDismissed: (_) {
            context.read<TodoListBloc>().add(TodoDelete(id: todo.id));
          },
          child: ListTile(
            leading: Checkbox(
              value: todo.isDone,
              onChanged: (_) {
                context.read<TodoListBloc>().add(TodoToggled(id: todo.id));
              },
            ),
            title: Text(
              todo.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: todo.isDone
                  ? const TextStyle(
                      decoration: TextDecoration.lineThrough,
                      color: Colors.grey,
                    )
                  : null,
            ),
            subtitle: Text(
              _formatDate(todo.createdAt),
              style: const TextStyle(fontSize: 12),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () {
                context.read<TodoListBloc>().add(TodoDelete(id: todo.id));
              },
            ),
          ),
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: 4),
      itemCount: todos.length,
    );
  }

  String _formatDate(DateTime dt) {
    return '${dt.day.toString().padLeft(2, '0')}-'
        '${dt.month.toString().padLeft(2, '0')}-'
        '${dt.year}';
  }
}
