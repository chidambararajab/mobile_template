import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_template/core/constants/api_constants.dart';
import 'package:mobile_template/features/todo/presentation/bloc/todo_bloc.dart';
import 'package:mobile_template/features/todo/presentation/bloc/todo_event.dart';
import 'package:mobile_template/features/todo/presentation/bloc/todo_state.dart';
import 'package:mobile_template/features/todo/presentation/widgets/todo_item_widget.dart';

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  void _loadTodos() {
    context.read<TodoBloc>().add(
          const LoadTodosEvent(
            limit: ApiConstants.todosLimit,
            skip: ApiConstants.todosSkip,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadTodos,
          ),
        ],
      ),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
          if (state is TodoLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is TodoLoaded) {
            if (state.todos.isEmpty) {
              return const Center(
                child: Text('No todos found'),
              );
            }
            return RefreshIndicator(
              onRefresh: () async => _loadTodos(),
              child: ListView.builder(
                itemCount: state.todos.length,
                itemBuilder: (context, index) {
                  return TodoItemWidget(todo: state.todos[index]);
                },
              ),
            );
          } else if (state is TodoError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    color: Colors.red,
                    size: 60,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Error: ${state.message}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _loadTodos,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          return const Center(
            child: Text('Press refresh to load todos'),
          );
        },
      ),
    );
  }
}
