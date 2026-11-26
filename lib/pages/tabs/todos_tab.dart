import 'package:flutter/material.dart';
import 'package:jsonplaceholder/model/todos.dart';
import 'package:jsonplaceholder/service/api_service.dart';
import 'package:jsonplaceholder/widget/async_data_view.dart';
import 'package:jsonplaceholder/widget/todo_widget.dart';

class TodosTab extends StatefulWidget {
  const TodosTab({super.key});

  @override
  State<TodosTab> createState() => _TodosTabState();
}

class _TodosTabState extends State<TodosTab> {
  final Map<int, bool> _completionOverrides = {};

  bool _isCompleted(Todos todo) =>
      _completionOverrides[todo.id] ?? todo.completed;

  @override
  Widget build(BuildContext context) {
    return AsyncDataView<Todos>(
      onFetch: ApiService.fetchTodos,
      searchText: (todo) =>
          '${todo.id} ${todo.userId} ${todo.title} '
          '${_isCompleted(todo) ? 'done selesai completed' : 'pending tertunda'}',
      filterOptions: const ['Semua', 'Tertunda', 'Selesai'],
      filterPredicate: (todo, filter) => switch (filter) {
        'Tertunda' => !_isCompleted(todo),
        'Selesai' => _isCompleted(todo),
        _ => true,
      },
      itemBuilder: (context, todo, index) {
        final currentTodo = Todos(
          userId: todo.userId,
          id: todo.id,
          title: todo.title,
          completed: _isCompleted(todo),
        );

        return TodoWidget(
          todos: currentTodo,
          onChanged: (completed) {
            if (completed == null) return;
            setState(() => _completionOverrides[todo.id] = completed);
          },
        );
      },
      title: 'Todos',
    );
  }
}
