import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_template/core/di/injection_container.dart';
import 'package:mobile_template/core/navigation/app_router.dart';
import 'package:mobile_template/core/theme/app_theme.dart';
import 'package:mobile_template/features/add_todo/presentation/bloc/add_todo_bloc.dart';
import 'package:mobile_template/features/todo/presentation/bloc/todo_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TodoBloc>(
          create: (context) => sl<TodoBloc>(),
        ),
        BlocProvider<AddTodoBloc>(
          create: (context) => sl<AddTodoBloc>(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Todo App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
