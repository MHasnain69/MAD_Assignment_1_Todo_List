import 'package:flutter/material.dart';
import 'todo.dart';
import 'todo_storage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: TodoPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  List<Todo> todos = [];
  final storage = TodoStorage();
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadTodos();
  }

  void addTodo(String title) async {
    setState(() {
      todos.add(Todo(title: title));
    });

    await storage.saveTodos(todos);
  }

  void loadTodos() async {
    final loaded = await storage.loadTodos();

    setState(() {
      todos = loaded;
    });
  }

  void toggleTodo(int index) async {
    setState(() {
      todos[index].isDone = !todos[index].isDone;
    });

    await storage.saveTodos(todos);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo App")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Enter Todo",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      addTodo(controller.text);
                      controller.clear();
                    }
                  },
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                return CheckboxListTile(
                  title: Text(
                    todos[index].title,
                    style: TextStyle(
                      decoration: todos[index].isDone
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  value: todos[index].isDone,
                  onChanged: (value) {
                    toggleTodo(index);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
