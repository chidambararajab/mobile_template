import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_template/features/add_todo/presentation/bloc/add_todo_bloc.dart';
import 'package:mobile_template/features/add_todo/presentation/bloc/add_todo_event.dart';
import 'package:mobile_template/features/add_todo/presentation/bloc/add_todo_state.dart';

class AddTodoPage extends StatefulWidget {
  const AddTodoPage({super.key});

  @override
  State<AddTodoPage> createState() => _AddTodoPageState();
}

class _AddTodoPageState extends State<AddTodoPage> {
  final _formKey = GlobalKey<FormState>();
  final _todoController = TextEditingController();
  final _userIdController = TextEditingController(text: '1');
  bool _isCompleted = false;

  @override
  void dispose() {
    _todoController.dispose();
    _userIdController.dispose();
    super.dispose();
  }

  void _submitTodo() {
    if (_formKey.currentState!.validate()) {
      context.read<AddTodoBloc>().add(
            SubmitTodoEvent(
              todo: _todoController.text,
              completed: _isCompleted,
              userId: int.parse(_userIdController.text),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Todo'),
      ),
      body: BlocConsumer<AddTodoBloc, AddTodoState>(
        listener: (context, state) {
          if (state is AddTodoSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Todo added successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            _todoController.clear();
            _userIdController.text = '1';
            setState(() {
              _isCompleted = false;
            });
          } else if (state is AddTodoError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: ${state.message}'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is AddTodoLoading;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Create a new todo',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _todoController,
                    decoration: const InputDecoration(
                      labelText: 'Todo',
                      hintText: 'Enter your todo',
                      prefixIcon: Icon(Icons.task),
                    ),
                    maxLines: 3,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a todo';
                      }
                      if (value.length < 3) {
                        return 'Todo must be at least 3 characters';
                      }
                      return null;
                    },
                    enabled: !isLoading,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _userIdController,
                    decoration: const InputDecoration(
                      labelText: 'User ID',
                      hintText: 'Enter user ID',
                      prefixIcon: Icon(Icons.person),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a user ID';
                      }
                      if (int.tryParse(value) == null) {
                        return 'Please enter a valid number';
                      }
                      return null;
                    },
                    enabled: !isLoading,
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: const Text('Completed'),
                    subtitle: const Text('Mark this todo as completed'),
                    value: _isCompleted,
                    onChanged: isLoading
                        ? null
                        : (value) {
                            setState(() {
                              _isCompleted = value;
                            });
                          },
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: isLoading ? null : _submitTodo,
                    icon: isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                        : const Icon(Icons.add),
                    label: Text(isLoading ? 'Adding...' : 'Add Todo'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(16),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
