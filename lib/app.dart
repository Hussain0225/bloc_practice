// myapp.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'todo_bloc.dart';
import 'todo_event.dart';

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final TextEditingController todoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo Bloc App',
      home: BlocProvider(
        create: (context) => TodoBloc(),
        child: Builder(
          builder: (context) {
            return Scaffold(
              appBar: AppBar(
                title: const Text("Todo App"),
              ),

              body: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: todoController,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: "Enter todo",
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {
                            final title = todoController.text.trim();

                            if (title.isNotEmpty) {
                              context.read<TodoBloc>().add(
                                    AddTodoEvent(title),
                                  );

                              todoController.clear();
                            }
                          },
                          child: const Text("Add"),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: BlocBuilder<TodoBloc, List<String>>(
                      builder: (context, todos) {
                        if (todos.isEmpty) {
                          return const Center(
                            child: Text("No todos yet"),
                          );
                        }

                        return ListView.builder(
                          itemCount: todos.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              title: Text(todos[index]),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () {
                                  context.read<TodoBloc>().add(
                                        RemoveTodoEvent(index),
                                      );
                                },
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}