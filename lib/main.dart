import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Todo {
  String text;
  bool done;
  Todo(this.text, {this.done = false});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Todo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const TodoPage(),
    );
  }
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final List<Todo> _todos = [
    Todo('Buy milk'),
    Todo('Walk the dog', done: true),
    Todo('Write todo app'),
  ];

  void _toggleDone(int index) {
    setState(() => _todos[index].done = !_todos[index].done);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App'),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      body: _todos.isEmpty
          ? const Center(child: Text('No todos yet'))
          : ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (context, index) {
                final todo = _todos[index];
                return ListTile(
                  title: Text(
                    todo.text,
                    style: TextStyle(decoration: todo.done ? TextDecoration.lineThrough : null),
                  ),
                  trailing: Checkbox(
                    value: todo.done,
                    onChanged: (_) => _toggleDone(index),
                  ),
                  onTap: () => _toggleDone(index),
                );
              },
            ),
    );
  }
}
